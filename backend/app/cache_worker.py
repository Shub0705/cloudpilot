import logging
import time

from concurrent.futures import ThreadPoolExecutor

from app.main import (
    get_accounts,
    get_service_costs,
    get_inventory_service,
    get_recent_activity
)

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s %(levelname)s %(message)s"
)

logger = logging.getLogger("cache-worker")

from app.accounts import ACCOUNT_IDS as ACCOUNTS

RESOURCES = [
    "vpcs",
    "rds",
    "volumes",
    "eks",
    "ec2"
]


def run_refresh(func, *args, **kwargs):
    try:
        func.refresh_cache(*args, **kwargs)
    except Exception:
        logger.exception("Cache refresh task failed")


def main():

    logger.info("CloudPilot cache worker started")

    with ThreadPoolExecutor(max_workers=2) as executor:

        while True:

            started = time.monotonic()

            futures = [
                executor.submit(run_refresh, get_accounts)
            ]

            for account in ACCOUNTS:

                futures.append(
                    executor.submit(
                        run_refresh,
                        get_service_costs,
                        account
                    )
                )

                futures.append(
                    executor.submit(
                        run_refresh,
                        get_recent_activity,
                        account,
                        hours=24
                    )
                )

                for resource in RESOURCES:

                    futures.append(
                        executor.submit(
                            run_refresh,
                            get_inventory_service,
                            account,
                            resource
                        )
                    )

            for future in futures:
                future.result()

            elapsed = time.monotonic() - started

            time.sleep(max(1, 10 - elapsed))


if __name__ == "__main__":
    main()
