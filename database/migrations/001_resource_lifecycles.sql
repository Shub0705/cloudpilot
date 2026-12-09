BEGIN;

CREATE TABLE IF NOT EXISTS cm_resource_lifecycles (
    id BIGSERIAL PRIMARY KEY,
    account_id VARCHAR(12) NOT NULL,
    region VARCHAR(100) NOT NULL,
    service_code VARCHAR(100) NOT NULL,
    resource_id VARCHAR(1024) NOT NULL,
    creation_event_id TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL,
    created_by TEXT,
    deleted_at TIMESTAMPTZ,
    deletion_event_id TEXT,
    resource_status VARCHAR(32) NOT NULL DEFAULT 'created',
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    UNIQUE (
        account_id,
        region,
        service_code,
        resource_id,
        creation_event_id
    ),

    CHECK (
        deleted_at IS NULL
        OR deleted_at >= created_at
    )
);

CREATE INDEX IF NOT EXISTS idx_resource_lifecycle_lookup
ON cm_resource_lifecycles (
    account_id,
    service_code,
    region,
    resource_id,
    created_at
);

COMMIT;
