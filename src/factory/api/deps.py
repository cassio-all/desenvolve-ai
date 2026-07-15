"""Dependências da camada de API Management: autenticação e throttling.

As chaves **não** são digitadas na interface. Na demonstração, o portal recebe um cookie
`factory_session` com a chave da fábrica (via `GET /api/bootstrap`), e a autenticação aceita
esse cookie **ou** o header `X-API-Key` (para consumidores externos / integrações).
"""

from __future__ import annotations

from fastapi import Cookie, Header, HTTPException, status

from factory.config import get_settings

SESSION_COOKIE = "factory_session"


async def require_api_key(
    x_api_key: str | None = Header(default=None),
    factory_session: str | None = Cookie(default=None),
) -> str:
    settings = get_settings()
    provided = x_api_key or factory_session
    if not provided or provided != settings.factory_api_key:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Sessão inválida. Recarregue o portal para iniciar a demonstração.",
        )
    return provided
