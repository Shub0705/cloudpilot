import logging
import os
import time

from datetime import datetime, timezone, timedelta
from decimal import Decimal

from sqlalchemy import text
from botocore.config import Config

from app.main import get_session
from app.cost_management.database import engine


logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s %(levelname)s %(message)s"
)

log = logging.getLogger("resource-cost-collector")


from app.accounts import ACCOUNT_IDS as ACCOUNTS

SERVICES = {
    "EC2": "Amazon Elastic Compute Cloud - Compute",
    "S3": "Amazon Simple Storage Service",
    "LAMBDA": "AWS Lambda",
    "RDS": "Amazon Relational Database Service",
    "EBS": "EC2 - Other",
    "NAT_GATEWAY": "EC2 - Other",
    "VPC": "Amazon Virtual Private Cloud",
    "EKS": "Amazon Elastic Container Service for Kubernetes",
    "ECR": "Amazon EC2 Container Registry (ECR)",
    "SECRETS_MANAGER": "AWS Secrets Manager",
}

SYNC_INTERVAL = 43200
LOOKBACK_DAYS = 14

SOURCE = "AWS_COST_EXPLORER"

METRIC = "UnblendedCost"


def normalize_resource_id(service, resource_id):

    resource_id = str(resource_id or "").strip()

    if service == "S3":
        if resource_id.startswith("arn:aws:s3:::"):
            return resource_id.split(":::", 1)[1]

    if service == "RDS":
        if ":db:" in resource_id:
            return resource_id.split(":db:", 1)[1]

    prefixes = {
        "EC2": ":instance/",
        "EBS": ":volume/",
        "VPC": ":vpc/",
        "NAT_GATEWAY": ":natgateway/",
    }

    prefix = prefixes.get(service)

    if prefix and resource_id.startswith("arn:"):
        if prefix in resource_id:
            return resource_id.split(prefix, 1)[1]

    return resource_id


def load_resources(account, service):

    with engine.connect() as conn:

        rows = conn.execute(
            text("""
                SELECT resource_id, region, created_at
                FROM cm_aws_resources
                WHERE account_id = :account
                  AND service_code = :service
                  AND created_by_type = 'human'
            """),
            {
                "account": account,
                "service": service
            }
        ).mappings().all()

    resources = {}

    for row in rows:

        normalized = normalize_resource_id(
            service,
            row["resource_id"]
        )

        resources.setdefault(normalized, []).append(
            dict(row)
        )

    return resources


def start_sync(account, service, start, end):

    with engine.begin() as conn:

        return conn.execute(
            text("""
                INSERT INTO cm_resource_cost_sync (
                    account_id,
                    service_code,
                    window_start,
                    window_end,
                    status
                )
                VALUES (
                    :account,
                    :service,
                    :start,
                    :end,
                    'running'
                )
                RETURNING id
            """),
            {
                "account": account,
                "service": service,
                "start": start,
                "end": end
            }
        ).scalar_one()


def mark_failed(sync_id, error):

    with engine.begin() as conn:

        conn.execute(
            text("""
                UPDATE cm_resource_cost_sync
                SET status = 'failed',
                    completed_at = NOW(),
                    error_message = :error
                WHERE id = :id
            """),
            {
                "id": sync_id,
                "error": str(error)[:2000]
            }
        )


def collect_service(account, service, aws_service):

    resources = load_resources(account, service)

    if not resources:
        log.info(
            "Skipping %s %s: no tracked resources",
            account,
            service
        )
        return True

    end = datetime.now(timezone.utc).date()

    start = end - timedelta(days=LOOKBACK_DAYS)

    sync_id = start_sync(
        account, service, start, end
    )

    received = 0
    matched = 0
    unmatched = 0

    records = {}
    returned_dates = set()

    try:

        session = get_session(account)

        identity = session.client(
            "sts",
            region_name="us-east-1"
        ).get_caller_identity()

        if identity["Account"] != account:
            raise RuntimeError("AWS account mismatch")

        ce = session.client(
            "ce",
            region_name="us-east-1",
            config=Config(
                connect_timeout=5,
                read_timeout=60,
                retries={
                    "total_max_attempts": 3,
                    "mode": "standard"
                }
            )
        )

        params = {
            "TimePeriod": {
                "Start": start.isoformat(),
                "End": end.isoformat()
            },
            "Granularity": "DAILY",
            "Metrics": [METRIC],
            "Filter": {
                "And": [
                    {
                        "Dimensions": {
                            "Key": "SERVICE",
                            "Values": [aws_service]
                        }
                    },
                    {
                        "Dimensions": {
                            "Key": "LINKED_ACCOUNT",
                            "Values": [account]
                        }
                    }
                ]
            },
            "GroupBy": [
                {
                    "Type": "DIMENSION",
                    "Key": "RESOURCE_ID"
                }
            ]
        }

        while True:

            response = ce.get_cost_and_usage_with_resources(
                **params
            )

            for day in response.get("ResultsByTime", []):

                usage_date = datetime.fromisoformat(
                    day["TimePeriod"]["Start"].replace(
                        "Z", "+00:00"
                    )
                ).date()

                returned_dates.add(usage_date)

                estimated = day.get("Estimated", True)

                for group in day.get("Groups", []):

                    received += 1

                    billing_id = group["Keys"][0]

                    if not billing_id or billing_id == "NoResourceId":
                        unmatched += 1
                        continue

                    normalized = normalize_resource_id(
                        service,
                        billing_id
                    )

                    candidates = resources.get(
                        normalized, []
                    )

                    if len(candidates) != 1:
                        unmatched += 1
                        continue

                    resource = candidates[0]

                    if billing_id.startswith("arn:"):

                        arn_parts = billing_id.split(":", 5)

                        if len(arn_parts) == 6:

                            arn_region = arn_parts[3]
                            arn_account = arn_parts[4]

                            if arn_account and arn_account != account:
                                unmatched += 1
                                continue

                            if (
                                arn_region
                                and resource["region"]
                                and arn_region != resource["region"]
                            ):
                                unmatched += 1
                                continue

                    created_at = resource["created_at"]

                    if created_at is None:
                        unmatched += 1
                        continue

                    created_date = created_at.astimezone(
                        timezone.utc
                    ).date()

                    if usage_date < created_date:
                        unmatched += 1
                        continue

                    metric = group["Metrics"][METRIC]

                    amount = Decimal(metric["Amount"])

                    currency = metric["Unit"]

                    key = (
                        billing_id,
                        usage_date,
                        currency
                    )

                    if key in records:
                        raise RuntimeError(
                            "Duplicate billing key returned"
                        )

                    records[key] = {
                        "account_id": account,
                        "service_code": service,
                        "resource_id": resource["resource_id"],
                        "billing_resource_id": billing_id,
                        "region": resource["region"],
                        "usage_date": usage_date,
                        "amount": amount,
                        "currency": currency,
                        "is_estimated": estimated,
                        "cost_metric": METRIC,
                        "source": SOURCE
                    }

                    matched += 1

            token = response.get("NextPageToken")

            if not token:
                break

            params["NextPageToken"] = token

        if os.getenv("DRY_RUN", "true").lower() == "true":

            log.info(
                "DRY RUN account=%s service=%s "
                "received=%s matched=%s unmatched=%s",
                account,
                service,
                received,
                matched,
                unmatched
            )

            with engine.begin() as conn:

                conn.execute(
                    text("""
                        DELETE FROM cm_resource_cost_sync
                        WHERE id = :id
                    """),
                    {"id": sync_id}
                )

            return True

        expected_dates = {
            start + timedelta(days=i)
            for i in range((end - start).days)
        }

        if returned_dates != expected_dates:
            raise RuntimeError(
                "Incomplete billing date window; "
                "retaining existing costs"
            )

        if matched == 0:
            raise RuntimeError(
                "No matched billing records; "
                "retaining existing costs"
            )

        if received == 0:
            raise RuntimeError(
                "Empty billing response; retaining existing costs"
            )

        with engine.begin() as conn:

            conn.execute(
                text("SET LOCAL lock_timeout = '3s'")
            )

            conn.execute(
                text("SET LOCAL statement_timeout = '30s'")
            )

            existing_keys = set(
                conn.execute(
                    text("""
                        SELECT
                            billing_resource_id,
                            usage_date,
                            currency
                        FROM cm_resource_daily_costs
                        WHERE account_id = :account
                          AND service_code = :service
                          AND usage_date >= :start
                          AND usage_date < :end
                          AND source = :source
                          AND cost_metric = :metric
                    """),
                    {
                        "account": account,
                        "service": service,
                        "start": start,
                        "end": end,
                        "source": SOURCE,
                        "metric": METRIC
                    }
                ).tuples().all()
            )

            missing_keys = existing_keys - set(records.keys())

            if missing_keys:
                raise RuntimeError(
                    f"{len(missing_keys)} previously stored billing "
                    "keys are missing from AWS response; "
                    "retaining existing costs"
                )

            # Replace only the successfully fetched billing window.
            # Older historical costs remain untouched.

            conn.execute(
                text("""
                    DELETE FROM cm_resource_daily_costs
                    WHERE account_id = :account
                      AND service_code = :service
                      AND usage_date >= :start
                      AND usage_date < :end
                      AND source = :source
                      AND cost_metric = :metric
                """),
                {
                    "account": account,
                    "service": service,
                    "start": start,
                    "end": end,
                    "source": SOURCE,
                    "metric": METRIC
                }
            )

            if records:

                conn.execute(
                    text("""
                        INSERT INTO cm_resource_daily_costs (
                            account_id,
                            service_code,
                            resource_id,
                            billing_resource_id,
                            region,
                            usage_date,
                            amount,
                            currency,
                            is_estimated,
                            cost_metric,
                            source
                        )
                        VALUES (
                            :account_id,
                            :service_code,
                            :resource_id,
                            :billing_resource_id,
                            :region,
                            :usage_date,
                            :amount,
                            :currency,
                            :is_estimated,
                            :cost_metric,
                            :source
                        )
                    """),
                    list(records.values())
                )

            conn.execute(
                text("""
                    UPDATE cm_resource_cost_sync
                    SET status = 'success',
                        records_received = :received,
                        records_matched = :matched,
                        records_unmatched = :unmatched,
                        completed_at = NOW()
                    WHERE id = :id
                """),
                {
                    "id": sync_id,
                    "received": received,
                    "matched": matched,
                    "unmatched": unmatched
                }
            )

        log.info(
            "SUCCESS account=%s service=%s "
            "received=%s matched=%s unmatched=%s",
            account,
            service,
            received,
            matched,
            unmatched
        )

        return True

    except Exception as error:

        mark_failed(sync_id, error)

        log.error(
            "FAILED account=%s service=%s error=%s",
            account,
            service,
            error
        )

        return False


def run_sync():

    log.info("Starting resource cost synchronization")

    successful = True

    for account in ACCOUNTS:

        for service, aws_service in SERVICES.items():

            result = collect_service(
                account,
                service,
                aws_service
            )

            successful = successful and result

            time.sleep(2)

    log.info("Resource cost synchronization completed")

    return successful


if __name__ == "__main__":

    run_once = os.getenv(
        "RUN_ONCE", "true"
    ).lower() == "true"

    while True:

        try:
            successful = run_sync()

        except Exception:
            log.exception("Synchronization failed")
            successful = False

        if run_once:
            raise SystemExit(0 if successful else 1)

        log.info(
            "Next synchronization in %s seconds",
            SYNC_INTERVAL
        )

        time.sleep(SYNC_INTERVAL)
