from datetime import date
from fastapi import APIRouter, Depends, Query, HTTPException
from sqlalchemy import text
from sqlalchemy.orm import Session

from app.cost_management.database import get_db

router = APIRouter(
    prefix="/api/resource-tracking",
    tags=["Resource Tracking"]
)


@router.get("/resources")
def get_resources(
    account_id: str | None = None,
    month: str | None = Query(None, pattern=r"^\d{4}-(0[1-9]|1[0-2])$"),
    limit: int = Query(100, ge=1, le=500),
    offset: int = Query(0, ge=0),
    db: Session = Depends(get_db)
):
    month_start = None
    month_end = None

    if month:
        try:
            year, number = map(int, month.split("-"))
            month_start = date(year, number, 1)
            month_end = date(
                year + (number == 12),
                1 if number == 12 else number + 1,
                1
            )
        except ValueError:
            raise HTTPException(
                status_code=422,
                detail="Invalid creation month"
            )

    rows = db.execute(
        text("""
            SELECT *
            FROM cm_resource_cost_summary
            WHERE (
                CAST(:account_id AS VARCHAR) IS NULL
                OR account_id = :account_id
            )
            AND (
                CAST(:month_start AS DATE) IS NULL
                OR (
                    created_at >= (
                        CAST(:month_start AS TIMESTAMP)
                        AT TIME ZONE 'Asia/Kolkata'
                    )
                    AND created_at < (
                        CAST(:month_end AS TIMESTAMP)
                        AT TIME ZONE 'Asia/Kolkata'
                    )
                )
            )
            ORDER BY created_at DESC NULLS LAST, id DESC
            LIMIT :limit OFFSET :offset
        """),
        {
            "account_id": account_id,
            "month_start": month_start,
            "month_end": month_end,
            "limit": limit,
            "offset": offset
        }
    ).mappings().all()

    resources = []

    for row in rows:
        resource = dict(row)

        amount = resource.get("collected_cost_usd")

        resource["collected_cost_usd"] = (
            str(amount) if amount is not None else None
        )

        resource["currency"] = "USD"

        resources.append(resource)

    return {
        "success": True,
        "resources": resources
    }


@router.get("/events")
def get_events(
    account_id: str | None = None,
    limit: int = Query(100, ge=1, le=500),
    db: Session = Depends(get_db),
):
    rows = db.execute(
        text("""
            SELECT
                account_id,
                resource_id,
                service_code,
                region,
                event_name,
                event_time,
                actor,
                actor_type
            FROM cm_resource_events
            WHERE (CAST(:account_id AS VARCHAR) IS NULL OR account_id = :account_id)
            ORDER BY event_time DESC
            LIMIT :limit
        """),
        {"account_id": account_id, "limit": limit},
    ).mappings().all()

    return {
        "success": True,
        "events": [dict(row) for row in rows],
    }


@router.get("/monthly-costs")
def get_monthly_costs(
    account_id: str | None = None,
    db: Session = Depends(get_db),
):
    rows = db.execute(
        text("""
            SELECT
                account_id,
                resource_id,
                billing_month,
                cost_type,
                amount,
                currency,
                source
            FROM cm_resource_monthly_costs
            WHERE (CAST(:account_id AS VARCHAR) IS NULL OR account_id = :account_id)
            ORDER BY billing_month DESC, resource_id
            LIMIT 500
        """),
        {"account_id": account_id},
    ).mappings().all()

    return {
        "success": True,
        "monthly_costs": [dict(row) for row in rows],
    }
