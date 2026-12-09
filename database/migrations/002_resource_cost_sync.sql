BEGIN;

SET LOCAL lock_timeout = '3s';
SET LOCAL statement_timeout = '30s';

CREATE TABLE IF NOT EXISTS cm_resource_cost_sync (
    id BIGSERIAL PRIMARY KEY,

    account_id VARCHAR(12) NOT NULL,
    service_code VARCHAR(100) NOT NULL,

    window_start DATE NOT NULL,
    window_end DATE NOT NULL,

    status VARCHAR(30) NOT NULL
        DEFAULT 'running',

    records_received INTEGER NOT NULL DEFAULT 0,
    records_matched INTEGER NOT NULL DEFAULT 0,
    records_unmatched INTEGER NOT NULL DEFAULT 0,

    started_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    completed_at TIMESTAMPTZ,

    error_message TEXT,

    CHECK (
        status IN ('running', 'success', 'failed')
    ),

    CHECK (window_end > window_start)
);

CREATE INDEX IF NOT EXISTS idx_resource_cost_sync
ON cm_resource_cost_sync (
    account_id,
    service_code,
    started_at DESC
);

COMMIT;
