"""Memória short-term por agente (cache de contexto). Redis com fallback in-process."""

from __future__ import annotations

import json
import time
from typing import Any

from factory.config import get_settings
from factory.observability.logging import get_logger

log = get_logger("redis")


class _DictTTL:
    """Fallback: dicionário com TTL, quando o Redis não está disponível."""

    def __init__(self) -> None:
        self._data: dict[str, tuple[float | None, str]] = {}

    def set(self, key: str, value: str, ttl: int | None = None) -> None:
        exp = time.time() + ttl if ttl else None
        self._data[key] = (exp, value)

    def get(self, key: str) -> str | None:
        item = self._data.get(key)
        if not item:
            return None
        exp, value = item
        if exp and exp < time.time():
            self._data.pop(key, None)
            return None
        return value


class ShortTermMemory:
    """Cache curto namespaced por agente+projeto."""

    def __init__(self) -> None:
        self._client = None
        try:
            import redis  # noqa: PLC0415

            self._client = redis.Redis.from_url(
                get_settings().redis_url, socket_connect_timeout=2, decode_responses=True
            )
            self._client.ping()
            log.info("shortterm_backend", backend="redis")
        except Exception as exc:  # noqa: BLE001
            log.warning("shortterm_fallback", reason=repr(exc))
            self._client = _DictTTL()

    @staticmethod
    def _key(agent_id: str, project_id: str, key: str) -> str:
        return f"stm:{agent_id}:{project_id}:{key}"

    def remember(self, agent_id: str, project_id: str, key: str, value: Any,
                 ttl: int = 3600) -> None:
        self._client.set(self._key(agent_id, project_id, key), json.dumps(value), ttl)  # type: ignore[call-arg]

    def recall(self, agent_id: str, project_id: str, key: str) -> Any | None:
        raw = self._client.get(self._key(agent_id, project_id, key))
        return json.loads(raw) if raw else None

    def close(self) -> None:
        """Fecha a conexão Redis de forma silenciosa (fallback in-process não tem o quê fechar)."""
        close = getattr(self._client, "close", None)
        if callable(close):
            try:
                close()
            except Exception as exc:  # noqa: BLE001
                log.warning("shortterm_close_error", reason=repr(exc))
