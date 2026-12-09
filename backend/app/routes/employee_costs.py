import os
from datetime import datetime, timezone
from decimal import Decimal, InvalidOperation

from fastapi import APIRouter, HTTPException, Query
from sqlalchemy import text

from app.cost_management.database import engine

router = APIRouter(
    prefix="/api/employees",
    tags=["Employee Costs"]
)

ACCOUNT_IDS = (
    "407125827522",
    "615167489437",
    "381491913668",
    "654654524404"
)


def load_cost_limit():
    """Per-employee cost limit in USD (EMPLOYEE_COST_LIMIT_USD, default 50)."""
    try:
        limit = Decimal(os.getenv("EMPLOYEE_COST_LIMIT_USD", "50"))
        if limit.is_finite() and limit > 0:
            return limit
    except InvalidOperation:
        pass

    return Decimal("50")


COST_LIMIT_USD = load_cost_limit()


def display_employee_name(identity):
    if not identity:
        return "Unknown"

    local = identity.split("@", 1)[0]

    return (
        local.replace(".", " ")
             .replace("_", " ")
             .replace("-", " ")
             .title()
    )


@router.get("/costs")
def employee_costs(
    month: str | None = Query(
        default=None,
        pattern=r"^(all|\d{4}-(0[1-9]|1[0-2]))$"
    )
):
    now = datetime.now(timezone.utc)

    try:
        start = (
            datetime.strptime(month, "%Y-%m").date()
            if month and month != "all"
            else now.date().replace(day=1)
        )

        end = start.replace(
            year=start.year + (start.month == 12),
            month=1 if start.month == 12 else start.month + 1
        )
    except ValueError:
        raise HTTPException(422, "Invalid billing month")

    sql = text("""
        WITH matched AS (
            SELECT
                c.id,
                c.amount,
                c.usage_date,
                c.collected_at,
                LOWER(TRIM(l.created_by)) AS employee_identity,
                COUNT(*) OVER (
                    PARTITION BY c.id
                ) AS matches
            FROM cm_resource_daily_costs c
            JOIN cm_resource_lifecycles l
              ON l.account_id = c.account_id
             AND l.resource_id = c.resource_id
             AND l.service_code = c.service_code
             AND (
                 c.region = l.region
                 OR c.region IS NULL
             )
             AND c.usage_date >=
                 (l.created_at AT TIME ZONE 'UTC')::date
             AND (
                 l.deleted_at IS NULL
                 OR c.usage_date <=
                    (l.deleted_at AT TIME ZONE 'UTC')::date
             )
            JOIN cm_aws_accounts a
              ON a.account_id = c.account_id
            WHERE a.enabled = true
              AND c.account_id IN (
                  :account1, :account2,
                  :account3, :account4
              )
              AND (
                  :all_months OR (
                      c.usage_date >= :start
                      AND c.usage_date < :end
                  )
              )
              AND c.currency = 'USD'
              AND c.cost_metric = 'UnblendedCost'
              AND c.source = 'AWS_COST_EXPLORER'
              AND l.created_by IS NOT NULL
              AND TRIM(l.created_by) <> ''
        )
        SELECT
            employee_identity,
            SUM(amount) AS cost,
            COUNT(id) AS billing_records,
            MAX(usage_date) AS billing_through,
            MAX(collected_at) AS last_updated
        FROM matched
        WHERE matches = 1
        GROUP BY employee_identity
        ORDER BY SUM(amount) DESC
    """)

    params = {
        "account1": ACCOUNT_IDS[0],
        "account2": ACCOUNT_IDS[1],
        "account3": ACCOUNT_IDS[2],
        "account4": ACCOUNT_IDS[3],
        "all_months": month == "all",
        "start": start,
        "end": end
    }

    try:
        with engine.connect() as conn:
            conn.execute(text(
                "SET LOCAL statement_timeout = '5s'"
            ))
            rows = conn.execute(
                sql, params
            ).mappings().all()
    except Exception:
        raise HTTPException(
            503, "Employee billing temporarily unavailable"
        )

    employees = []

    for row in rows:
        total = Decimal(str(row["cost"] or 0))
        limit_reached = total > COST_LIMIT_USD

        employees.append({
            "employee_identity": row["employee_identity"],
            "employee_name": display_employee_name(row["employee_identity"]),
            "cost": str(row["cost"]),
            "billing_records": row["billing_records"],
            "limit_usd": str(COST_LIMIT_USD),
            "limit_reached": limit_reached,
            "limit_status": "limit_reached" if limit_reached else "within_limit"
        })

    billing_through = max(
        (r["billing_through"] for r in rows),
        default=None
    )

    last_updated = max(
        (r["last_updated"] for r in rows),
        default=None
    )

    return {
        "success": True,
        "month": "all" if month == "all" else start.strftime("%Y-%m"),
        "currency": "USD",
        "accounts": list(ACCOUNT_IDS),
        "coverage": "partial",
        "identity_status": "pending_verification",
        "status": "partial" if rows else "billing_unavailable",
        "billing_through": billing_through,
        "last_updated": last_updated,
        "cost_limit_usd": str(COST_LIMIT_USD),
        "limit_reached_count": sum(1 for e in employees if e["limit_reached"]),
        "employees": employees
    }
