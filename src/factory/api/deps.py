"""Dependências da camada de API Management: autenticação e autorização (ADR-004).

Dois canais de credencial, resolvidos para um `Principal`:
  - **Máquina**: header `X-API-Key` == `factory_api_key` (integrações/testes). Confiança total.
  - **Usuário**: cookie `factory_session` com um token de sessão válido (login no portal).

`require_api_key` exige um dos dois (deny-by-default). `require_role(...)` autoriza por papel.
As chaves de modelo nunca aparecem na interface; a sessão de usuário é um token opaco em tabela.
"""

from __future__ import annotations

from dataclasses import dataclass
from typing import Any

from fastapi import Cookie, Depends, Header, HTTPException, status

from factory.config import get_settings
from factory.memory.store import get_store

SESSION_COOKIE = "factory_session"


@dataclass
class Principal:
    """Quem está fazendo a requisição, já autenticado."""

    kind: str                        # "machine" | "user"
    role: str                        # "admin" | "user"
    user: dict[str, Any] | None = None

    @property
    def user_id(self) -> str | None:
        return self.user["id"] if self.user else None


def _resolve_principal(x_api_key: str | None, session_token: str | None) -> Principal | None:
    settings = get_settings()
    # Canal de máquina: chave global (não é um usuário). Confiança total (admin).
    if x_api_key and x_api_key == settings.factory_api_key:
        return Principal(kind="machine", role="admin")
    # Canal de usuário: token de sessão -> usuário ativo.
    if session_token:
        user = get_store().get_session_user(session_token)
        if user:
            return Principal(kind="user", role=str(user.get("role", "user")), user=user)
    return None


async def require_api_key(
    x_api_key: str | None = Header(default=None),
    factory_session: str | None = Cookie(default=None),
) -> Principal:
    """Exige autenticação (máquina ou usuário). 401 se ausente/ inválida."""
    principal = _resolve_principal(x_api_key, factory_session)
    if principal is None:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Autenticação necessária. Faça login no portal.",
        )
    return principal


async def current_user(
    x_api_key: str | None = Header(default=None),
    factory_session: str | None = Cookie(default=None),
) -> Principal | None:
    """Principal se autenticado, senão None (para ownership/rotas mistas)."""
    return _resolve_principal(x_api_key, factory_session)


def require_role(*roles: str):
    """Dependência de autorização por papel. Máquina (X-API-Key) tem acesso total."""

    async def _dep(principal: Principal = Depends(require_api_key)) -> Principal:
        if principal.kind == "machine":
            return principal
        if principal.role not in roles:
            raise HTTPException(
                status_code=status.HTTP_403_FORBIDDEN,
                detail="Permissão insuficiente para esta ação.",
            )
        return principal

    return _dep


async def require_project_owner(
    project_id: str, principal: Principal = Depends(require_api_key)
) -> Principal:
    """Autoriza acesso a um projeto: dono, admin ou máquina. 404 (não vaza existência) caso
    contrário. Aplicada às rotas `/projects/{project_id}/...` (ADR-004)."""
    if principal.kind == "machine" or principal.role == "admin":
        return principal
    project = get_store().get_project(project_id)
    not_found = HTTPException(status.HTTP_404_NOT_FOUND, "projeto não encontrado")
    if not project:
        raise not_found
    if project.get("owner_id") != principal.user_id:
        raise not_found
    return principal
