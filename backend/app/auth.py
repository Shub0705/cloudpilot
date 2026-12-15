import hashlib
import json
import os
import secrets

from argon2 import PasswordHasher
from argon2.exceptions import VerificationError
from fastapi import APIRouter, Request, HTTPException
from fastapi.responses import JSONResponse
from pydantic import BaseModel, Field
from sqlalchemy import text
from starlette.middleware.base import BaseHTTPMiddleware
from redis import Redis

from app.cost_management.database import SessionLocal

router = APIRouter(prefix="/api/auth", tags=["Authentication"])

password_hasher = PasswordHasher()

redis_client = Redis.from_url(
    os.getenv("REDIS_URL", "redis://redis:6379/1"),
    decode_responses=True,
    socket_timeout=5,
    socket_connect_timeout=5,
)

COOKIE_NAME = "cloudpilot_session"
SESSION_TTL = 28800
COOKIE_SECURE = os.getenv(
    "AUTH_COOKIE_SECURE", "false"
).lower() == "true"

DUMMY_HASH = password_hasher.hash(secrets.token_hex(32))


class LoginRequest(BaseModel):
    username: str = Field(min_length=1, max_length=100)
    password: str = Field(min_length=1, max_length=256)


def session_key(token):
    digest = hashlib.sha256(token.encode()).hexdigest()
    return f"cloudpilot:auth:session:{digest}"


def get_current_user(request):
    token = request.cookies.get(COOKIE_NAME)

    if not token:
        return None

    data = redis_client.get(session_key(token))

    if not data:
        return None

    session = json.loads(data)

    with SessionLocal() as db:
        user = db.execute(
            text("""
                SELECT id, username, role
                FROM cp_auth_users
                WHERE id = :id AND is_active = TRUE
            """),
            {"id": session["id"]},
        ).mappings().first()

    return dict(user) if user else None


@router.post("/login")
def login(payload: LoginRequest, request: Request):
    username = payload.username.strip().lower()

    client = request.client.host if request.client else "unknown"

    rate_key = "cloudpilot:auth:rate:" + hashlib.sha256(
        client.encode()
    ).hexdigest()

    with redis_client.pipeline(transaction=True) as pipe:
        pipe.incr(rate_key)
        pipe.expire(rate_key, 300, nx=True)
        attempts, _ = pipe.execute()

    if attempts > 20:
        raise HTTPException(
            status_code=429,
            detail="Too many login attempts. Try again later."
        )

    with SessionLocal() as db:
        user = db.execute(
            text("""
                SELECT id, username, password_hash, role
                FROM cp_auth_users
                WHERE username = :username
                  AND is_active = TRUE
            """),
            {"username": username},
        ).mappings().first()

    try:
        valid = password_hasher.verify(
            user["password_hash"] if user else DUMMY_HASH,
            payload.password,
        )
    except VerificationError:
        valid = False

    if not user or not valid:
        raise HTTPException(
            status_code=401,
            detail="Invalid username or password"
        )

    old_token = request.cookies.get(COOKIE_NAME)

    if old_token:
        redis_client.delete(session_key(old_token))

    token = secrets.token_urlsafe(48)

    redis_client.setex(
        session_key(token),
        SESSION_TTL,
        json.dumps({"id": user["id"]}),
    )

    response = JSONResponse({
        "username": user["username"],
        "role": user["role"],
    })

    response.set_cookie(
        key=COOKIE_NAME,
        value=token,
        max_age=SESSION_TTL,
        httponly=True,
        secure=COOKIE_SECURE,
        samesite="strict",
        path="/",
    )

    return response


@router.get("/me")
def me(request: Request):
    user = get_current_user(request)

    if not user:
        raise HTTPException(
            status_code=401,
            detail="Authentication required"
        )

    return {
        "username": user["username"],
        "role": user["role"],
    }


@router.post("/logout")
def logout(request: Request):
    token = request.cookies.get(COOKIE_NAME)

    if token:
        redis_client.delete(session_key(token))

    response = JSONResponse({"status": "logged_out"})
    response.delete_cookie(
        COOKIE_NAME,
        path="/",
        secure=COOKIE_SECURE,
        httponly=True,
        samesite="strict",
    )

    return response


class AuthMiddleware(BaseHTTPMiddleware):

    async def dispatch(self, request, call_next):
        from starlette.concurrency import run_in_threadpool

        path = request.url.path
        method = request.method

        if method not in ("GET", "HEAD", "OPTIONS"):
            origin = request.headers.get("origin")
            allowed = os.getenv(
                "AUTH_ALLOWED_ORIGINS",
                "http://localhost:8080,http://127.0.0.1:8080"
            ).split(",")

            if origin not in allowed:
                return JSONResponse(
                    {"detail": "Invalid request origin"},
                    status_code=403,
                )

        public_routes = {
            ("GET", "/api/health"),
            ("POST", "/api/auth/login"),
        }

        if (method, path) in public_routes:
            response = await call_next(request)
            response.headers["Cache-Control"] = "no-store"
            return response

        try:
            user = await run_in_threadpool(
                get_current_user, request
            )
        except Exception:
            return JSONResponse(
                {"detail": "Authentication service unavailable"},
                status_code=503,
            )

        if not user:
            return JSONResponse(
                {"detail": "Authentication required"},
                status_code=401,
            )

        if user["role"] != "admin":
            allowed_get = {
                "/api/auth/me",
                "/api/accounts",
                "/api/employees/costs",
                "/api/employees/costs/details",
            }

            overview_prefixes = (
                "/api/costs/services/",
                "/api/inventory/",
                "/api/activity/recent/",
            )

            permitted = (
                method == "GET"
                and (
                    path in allowed_get
                    or path.startswith(overview_prefixes)
                )
            ) or (
                method == "POST"
                and path == "/api/auth/logout"
            )

            if not permitted:
                return JSONResponse(
                    {"detail": "Administrator access required"},
                    status_code=403,
                )

        response = await call_next(request)
        response.headers["Cache-Control"] = "no-store"

        return response
