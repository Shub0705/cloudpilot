BEGIN;

SET LOCAL lock_timeout = '3s';
SET LOCAL statement_timeout = '30s';

CREATE TABLE IF NOT EXISTS cm_resource_daily_costs (
    id BIGSERIAL PRIMARY KEY,

    account_id VARCHAR(12) NOT NULL,
    service_code VARCHAR(100) NOT NULL,

    resource_id VARCHAR(1024) NOT NULL,
    billing_resource_id VARCHAR(1024) NOT NULL,

    region VARCHAR(100),

    usage_date DATE NOT NULL,

    amount NUMERIC(30,15) NOT NULL,

    currency VARCHAR(8) NOT NULL DEFAULT 'USD',

    is_estimated BOOLEAN NOT NULL DEFAULT TRUE,

    cost_metric VARCHAR(50) NOT NULL
        DEFAULT 'UnblendedCost',

    source VARCHAR(50) NOT NULL
        DEFAULT 'AWS_COST_EXPLORER',

    collected_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_resource_daily_billing
        UNIQUE (
            account_id,
            service_code,
            billing_resource_id,
            usage_date,
            currency,
            cost_metric,
            source
        )
);

CREATE INDEX IF NOT EXISTS idx_daily_cost_resource
ON cm_resource_daily_costs (
    account_id,
    service_code,
    resource_id,
    usage_date
);

CREATE INDEX IF NOT EXISTS idx_daily_cost_date
ON cm_resource_daily_costs (usage_date);

COMMIT;
