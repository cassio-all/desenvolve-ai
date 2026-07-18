"""Rotas de identidade do portal: registro, login, logout, sessão (ADR-004).

Este é o ÚNICO módulo que manipula credenciais de usuário. Regras aplicadas
(`.claude/rules/backend-security.md`, `api-security-guardrails.md`):
  - senha só trafega no corpo, é validada e depois hashada (Argon2id) — nunca gravada em claro;
  - login não vaza existência de e-mail (mesma resposta para inexistente e senha errada);
  - sessão é token opaco em tabela, cookie httpOnly; logout revoga;
  - rate limit dedicado (anti brute-force); auditoria sem payload sensível.

As rotas de registro/login são **públicas** (não podem exigir sessão prévia): este router é
incluído sem `dependencies=[Depends(require_api_key)]`.
"""

from __future__ import annotations

import re
import uuid
from datetime import datetime, timedelta, timezone

from fastapi import APIRouter, Depends, HTTPException, Request, Response, status

from factory.api.deps import SESSION_COOKIE, Principal, current_user
from factory.api.ratelimit import auth_rate_limit
from factory.config import get_settings
from factory.memory.store import get_store
from factory.models.schemas import LoginRequest, RegisterRequest, UserResponse
from factory.observability.logging import get_logger
from factory.security.passwords import (
    hash_password,
    new_session_token,
    verify_password,
)

log = get_logger("auth")
router = APIRouter(prefix="/api/auth", tags=["auth"])

_EMAIL_RE = re.compile(r"^[^@\s]+@[^@\s]+\.[^@\s]+$")


def _validate_email(email: str) -> str:
    norm = (email or "").strip().lower()
    if not _EMAIL_RE.match(norm):
        raise HTTPException(status.HTTP_422_UNPROCESSABLE_ENTITY, "E-mail inválido.")
    return norm


def _validate_password(password: str) -> None:
    p = password or ""
    if len(p) < 8 or not re.search(r"[A-Za-z]", p) or not re.search(r"\d", p):
        raise HTTPException(
            status.HTTP_422_UNPROCESSABLE_ENTITY,
            "Senha fraca: use ao menos 8 caracteres, com letras e números.",
        )


def _public_user(user: dict) -> UserResponse:
    return UserResponse(
        id=user["id"],
        email=user["email"],
        display_name=user.get("display_name", ""),
        role=str(user.get("role", "user")),
        disabled=bool(user.get("disabled_at")),
    )


def _open_session(resp: Response, user_id: str) -> str:
    settings = get_settings()
    token = new_session_token()
    expires = datetime.now(timezone.utc) + timedelta(seconds=settings.factory_session_ttl_s)
    get_store().create_session(token, user_id, expires)
    resp.set_cookie(
        SESSION_COOKIE, token,
        httponly=True, samesite="lax", secure=settings.factory_cookie_secure,
        max_age=settings.factory_session_ttl_s,
    )
    return token


def _audit(event: str, status_: str, user_id: str | None) -> None:
    # NUNCA registrar e-mail/senha/token — só o id do usuário (sem PII).
    try:
        get_store().audit({"event": event, "status": status_,
                           "detail": {"user_id": user_id} if user_id else {}})
    except Exception as exc:  # noqa: BLE001 — auditoria nunca derruba a requisição
        log.warning("audit_failed", event=event, reason=repr(exc))


@router.post("/register", response_model=UserResponse, status_code=status.HTTP_201_CREATED,
             dependencies=[Depends(auth_rate_limit)])
async def register(body: RegisterRequest, response: Response) -> UserResponse:
    """Registro self-service. Cria papel `user` e já abre sessão (auto-login)."""
    email = _validate_email(body.email)
    _validate_password(body.password)
    user = {
        "id": f"usr-{uuid.uuid4().hex[:12]}",
        "email": email,
        "password_hash": hash_password(body.password),
        "display_name": (body.display_name or "").strip(),
        "role": "user",
    }
    try:
        get_store().create_user(user)
    except ValueError:
        # Não confirmar/negar de forma que permita enumeração fina, mas 409 é o correto p/ criação.
        _audit("auth.register", "error", None)
        raise HTTPException(status.HTTP_409_CONFLICT, "E-mail já cadastrado.") from None
    _open_session(response, user["id"])
    _audit("auth.register", "ok", user["id"])
    return _public_user(user)


@router.post("/login", response_model=UserResponse,
             dependencies=[Depends(auth_rate_limit)])
async def login(body: LoginRequest, response: Response) -> UserResponse:
    """Login por e-mail/senha. Resposta genérica em falha (não vaza existência de e-mail)."""
    email = (body.email or "").strip().lower()
    user = get_store().get_user_by_email(email)
    invalid = HTTPException(status.HTTP_401_UNAUTHORIZED, "Credenciais inválidas.")
    if not user or user.get("disabled_at"):
        _audit("auth.login", "error", user["id"] if user else None)
        raise invalid
    if not verify_password(body.password, user["password_hash"]):
        _audit("auth.login", "error", user["id"])
        raise invalid
    _open_session(response, user["id"])
    _audit("auth.login", "ok", user["id"])
    return _public_user(user)


@router.post("/logout", status_code=status.HTTP_204_NO_CONTENT)
async def logout(request: Request, response: Response) -> Response:
    """Revoga a sessão atual (idempotente)."""
    token = request.cookies.get(SESSION_COOKIE)
    if token:
        get_store().delete_session(token)
    response.delete_cookie(SESSION_COOKIE)
    response.status_code = status.HTTP_204_NO_CONTENT
    return response


def seed_bootstrap_admin() -> None:
    """Semeia o admin inicial se `FACTORY_BOOTSTRAP_ADMIN_PASSWORD` estiver definido e não
    houver usuários (ADR-004). No modo memória (offline) é efêmero — some no restart."""
    settings = get_settings()
    pw = settings.factory_bootstrap_admin_password
    if not pw:
        return
    store = get_store()
    try:
        if store.count_users() > 0:
            return
        email = _validate_email(settings.factory_bootstrap_admin_email)
        store.create_user({
            "id": f"usr-{uuid.uuid4().hex[:12]}",
            "email": email,
            "password_hash": hash_password(pw),
            "display_name": "Administrador",
            "role": "admin",
        })
        # Não loga o e-mail completo (PII) — só o domínio.
        log.info("bootstrap_admin_seeded", email_domain=email.rsplit("@", 1)[-1])
    except Exception as exc:  # noqa: BLE001 — seed nunca derruba o boot
        log.warning("bootstrap_admin_seed_failed", reason=repr(exc))


@router.get("/me", response_model=UserResponse)
async def me(principal: Principal | None = Depends(current_user)) -> UserResponse:
    """Usuário da sessão atual. 401 se não autenticado."""
    if principal is None or principal.user is None:
        raise HTTPException(status.HTTP_401_UNAUTHORIZED, "Não autenticado.")
    return _public_user(principal.user)
