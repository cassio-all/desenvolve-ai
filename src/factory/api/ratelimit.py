"""Rate limiting do portal.

Dois mecanismos:
  - `limiter` (slowapi): limite global por IP aplicado a todas as rotas via SlowAPIMiddleware.
  - `auth_rate_limit` (dependência): limite DEDICADO e mais estrito para os endpoints de
    autenticação (anti brute-force), exigido por `.claude/rules/api-security-guardrails.md`.

O limitador de auth é uma janela deslizante em memória (processo único do portal). Usado como
`Depends(...)` em vez de decorator para não interferir na introspecção do corpo pelo FastAPI.
"""

from __future__ import annotations

import threading
import time
from collections import defaultdict, deque

from fastapi import HTTPException, Request, status
from slowapi import Limiter
from slowapi.util import get_remote_address

from factory.config import get_settings

# Limite global por IP (todas as rotas) — mantém o comportamento anterior do portal.
limiter = Limiter(
    key_func=get_remote_address,
    default_limits=[get_settings().factory_rate_limit],
)

_UNIT_SECONDS = {"second": 1, "minute": 60, "hour": 3600, "day": 86400}


def parse_rate(spec: str) -> tuple[int, int]:
    """'10/minute' -> (10, 60). Aceita unidades no plural ('minutes')."""
    count, _, unit = spec.strip().partition("/")
    unit = unit.strip().rstrip("s") or "minute"
    return int(count), _UNIT_SECONDS.get(unit, 60)


class _WindowLimiter:
    """Janela deslizante por chave (IP). Contagem de hits dentro da janela."""

    def __init__(self) -> None:
        self._hits: dict[str, deque[float]] = defaultdict(deque)
        self._lock = threading.Lock()

    def allow(self, key: str, limit: int, window_s: int) -> bool:
        now = time.monotonic()
        with self._lock:
            dq = self._hits[key]
            cutoff = now - window_s
            while dq and dq[0] <= cutoff:
                dq.popleft()
            if len(dq) >= limit:
                return False
            dq.append(now)
            return True


_auth_limiter = _WindowLimiter()


async def auth_rate_limit(request: Request) -> None:
    """Limite dedicado dos endpoints de auth (login/registro). 429 quando excedido."""
    settings = get_settings()
    limit, window = parse_rate(settings.factory_auth_rate_limit)
    ip = request.client.host if request.client else "unknown"
    if not _auth_limiter.allow(f"auth:{ip}", limit, window):
        raise HTTPException(
            status_code=status.HTTP_429_TOO_MANY_REQUESTS,
            detail="Muitas tentativas. Aguarde um momento e tente novamente.",
        )
