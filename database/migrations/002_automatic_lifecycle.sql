
BEGIN;

CREATE OR REPLACE FUNCTION cm_sync_resource_lifecycle()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN

    IF NEW.region IS NULL THEN
        RETURN NEW;
    END IF;

    -- Only human-created resources enter employee history.

    IF NEW.actor_type = 'human'
       AND NULLIF(TRIM(NEW.actor), '') IS NOT NULL
       AND NEW.event_name IN (
           'RunInstances',
           'CreateBucket',
           'CreateFunction20150331',
           'CreateVolume',
           'CreateVpc',
           'CreateNatGateway',
           'CreateCluster',
           'CreateRepository',
           'CreateSecret',
           'CreateDBInstance'
       )
    THEN

        INSERT INTO cm_resource_lifecycles (
            account_id,
            region,
            service_code,
            resource_id,
            creation_event_id,
            created_at,
            created_by,
            resource_status
        )
        VALUES (
            NEW.account_id,
            NEW.region,
            NEW.service_code,
            NEW.resource_id,
            NEW.event_id,
            NEW.event_time,
            NEW.actor,
            'created'
        )
        ON CONFLICT DO NOTHING;

    END IF;

    -- Match deletion events to the correct creation lifecycle.
    -- Recalculate when events arrive out of chronological order.

    WITH lifecycle_windows AS (
        SELECT
            id,
            created_at,
            LEAD(created_at) OVER (
                ORDER BY created_at, id
            ) AS next_created_at
        FROM cm_resource_lifecycles
        WHERE account_id = NEW.account_id
          AND region = NEW.region
          AND service_code = NEW.service_code
          AND resource_id = NEW.resource_id
    ),
    matched AS (
        SELECT
            l.id,
            d.event_time,
            d.event_id
        FROM lifecycle_windows l
        LEFT JOIN LATERAL (
            SELECT
                e.event_time,
                e.event_id
            FROM cm_resource_events e
            WHERE e.account_id = NEW.account_id
              AND e.region = NEW.region
              AND e.service_code = NEW.service_code
              AND e.resource_id = NEW.resource_id
              AND e.event_time >= l.created_at
              AND (
                  l.next_created_at IS NULL
                  OR e.event_time < l.next_created_at
              )
              AND e.event_name IN (
                  'TerminateInstances',
                  'DeleteBucket',
                  'DeleteFunction20150331',
                  'DeleteVolume',
                  'DeleteVpc',
                  'DeleteNatGateway',
                  'DeleteCluster',
                  'DeleteRepository',
                  'DeleteDBInstance'
              )
            ORDER BY e.event_time, e.event_id
            LIMIT 1
        ) d ON TRUE
    )
    UPDATE cm_resource_lifecycles l
    SET
        deleted_at = m.event_time,
        deletion_event_id = m.event_id,
        resource_status = CASE
            WHEN m.event_id IS NOT NULL
            THEN 'deleted'
            ELSE 'created'
        END,
        updated_at = NOW()
    FROM matched m
    WHERE l.id = m.id;

    RETURN NEW;

END;
$$;

DROP TRIGGER IF EXISTS
trg_cm_resource_lifecycle
ON cm_resource_events;

CREATE TRIGGER trg_cm_resource_lifecycle
AFTER INSERT ON cm_resource_events
FOR EACH ROW
EXECUTE FUNCTION cm_sync_resource_lifecycle();

COMMIT;

