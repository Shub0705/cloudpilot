BEGIN;

SET LOCAL lock_timeout = '3s';
SET LOCAL statement_timeout = '30s';

CREATE VIEW cm_resource_cost_summary AS

SELECT
    r.id,
    r.account_id,
    a.account_name,
    r.resource_id,
    r.resource_name,
    r.service_code,
    r.region,
    r.created_at,
    r.created_by,
    r.created_by_type,
    r.resource_status,
    r.last_event_at,

    CASE
        WHEN COUNT(c.id) > 0
        THEN SUM(c.amount)

        WHEN r.service_code IN (
            'VPC',
            'SUBNET',
            'SECURITY_GROUP'
        )
        THEN 0

        ELSE NULL

    END AS collected_cost_usd,

    MIN(c.usage_date) AS billing_from,

    MAX(c.usage_date) AS billing_to,

    COUNT(DISTINCT c.usage_date) AS billing_days,

    BOOL_OR(c.is_estimated) AS provisional_billing,

    MAX(c.collected_at) AS last_cost_sync,

    CASE

        WHEN COUNT(c.id) = 0
        AND r.service_code IN (
            'VPC',
            'SUBNET',
            'SECURITY_GROUP'
        )
        THEN 'NO_DIRECT_CHARGE'

        WHEN COUNT(c.id) = 0
        THEN 'BILLING_UNAVAILABLE'

        WHEN MIN(c.usage_date) >
            (r.created_at AT TIME ZONE 'UTC')::date
        THEN 'POSSIBLE_PARTIAL_HISTORY'

        WHEN COUNT(DISTINCT c.usage_date) <
            MAX(c.usage_date) -
            (r.created_at AT TIME ZONE 'UTC')::date + 1
        THEN 'POSSIBLE_BILLING_GAPS'

        WHEN BOOL_OR(c.is_estimated)
        THEN 'PROVISIONAL'

        ELSE 'AVAILABLE'

    END AS cost_status

FROM cm_aws_resources r

LEFT JOIN cm_aws_accounts a
    ON a.account_id = r.account_id

LEFT JOIN cm_resource_daily_costs c
    ON c.account_id = r.account_id
    AND c.resource_id = r.resource_id
    AND c.service_code = r.service_code
    AND c.usage_date >=
        (r.created_at AT TIME ZONE 'UTC')::date
    AND c.currency = 'USD'
    AND c.source = 'AWS_COST_EXPLORER'
    AND c.cost_metric = 'UnblendedCost'

WHERE r.created_by_type = 'human'

GROUP BY r.id, a.account_name;

COMMIT;
