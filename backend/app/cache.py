import os
import json
import hashlib
import inspect
import logging

from datetime import datetime, timezone
from functools import wraps

import redis
from fastapi.encoders import jsonable_encoder

logger = logging.getLogger("uvicorn.error")

CACHE_ENABLED = (
    os.getenv("CACHE_ENABLED", "false").lower() == "true"
)

redis_client = redis.Redis.from_url(
    os.getenv("REDIS_URL", "redis://redis:6379/0"),
    decode_responses=True,
    socket_connect_timeout=0.5,
    socket_timeout=0.5,
    retry_on_timeout=False,
)


def cached(namespace, ttl, cache_if=None):

    def decorator(func):

        signature = inspect.signature(func)

        @wraps(func)
        def wrapper(*args, **kwargs):

            if not CACHE_ENABLED:
                return func(*args, **kwargs)

            bound = signature.bind(*args, **kwargs)
            bound.apply_defaults()

            parameters = dict(bound.arguments)

            account_id = parameters.get(
                "account_id", "global"
            )

            encoded = json.dumps(
                parameters,
                sort_keys=True,
                default=str
            )

            digest = hashlib.sha256(
                encoded.encode()
            ).hexdigest()

            region = os.getenv("AWS_REGION", "us-east-1")

            period = (
                datetime.now(timezone.utc).date().isoformat()
                if namespace == "service-costs"
                else "current"
            )

            key = (
                f"cloudpilot:v1:{namespace}:"
                f"{account_id}:{region}:{period}:{digest}"
            )

            try:
                cached_data = redis_client.get(key)

                if cached_data is not None:
                    logger.info("CACHE HIT: %s", key)
                    return json.loads(cached_data)

            except (redis.RedisError, ValueError):
                logger.warning(
                    "Redis unavailable; using original data source"
                )

            logger.info("CACHE MISS: %s", key)

            result = func(*args, **kwargs)

            if cache_if and not cache_if(result):
                return result

            try:
                redis_client.setex(
                    key,
                    ttl,
                    json.dumps(jsonable_encoder(result))
                )

            except (redis.RedisError, ValueError, TypeError):
                logger.warning("Unable to write Redis cache")

            return result


        def refresh_cache(*args, **kwargs):

            if not CACHE_ENABLED:
                return False

            bound = signature.bind(*args, **kwargs)
            bound.apply_defaults()

            parameters = dict(bound.arguments)

            account_id = parameters.get(
                "account_id", "global"
            )

            encoded = json.dumps(
                parameters,
                sort_keys=True,
                default=str
            )

            digest = hashlib.sha256(
                encoded.encode()
            ).hexdigest()

            region = os.getenv("AWS_REGION", "us-east-1")

            period = (
                datetime.now(timezone.utc).date().isoformat()
                if namespace == "service-costs"
                else "current"
            )

            key = (
                f"cloudpilot:v1:{namespace}:"
                f"{account_id}:{region}:{period}:{digest}"
            )

            lock = redis_client.lock(
                key + ":refresh-lock",
                timeout=600,
                blocking=False
            )

            try:

                if not lock.acquire():
                    return False

                try:

                    remaining = redis_client.ttl(key)

                    if remaining > max(15, ttl // 4):
                        return False

                    result = func(*args, **kwargs)

                    if cache_if and not cache_if(result):
                        logger.warning(
                            "REFRESH REJECTED: %s", key
                        )
                        return False

                    if not lock.owned():
                        return False

                    redis_client.setex(
                        key,
                        ttl,
                        json.dumps(jsonable_encoder(result))
                    )

                    logger.info("REFRESH SUCCESS: %s", key)

                    return True

                finally:
                    try:
                        lock.release()
                    except redis.RedisError:
                        logger.warning("Refresh lock expired")

            except Exception:
                logger.exception("REFRESH FAILED: %s", key)
                return False

        wrapper.refresh_cache = refresh_cache

        return wrapper

    return decorator

