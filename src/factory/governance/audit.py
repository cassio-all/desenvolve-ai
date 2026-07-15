"""Trilha de auditoria (Logs & Auditoria do diagrama).

Registra, de forma append-only: inputs, documentos usados, respostas, modelo utilizado,
tokens (in/out), custo, latência e status. Alimenta o painel de auditoria do portal.
"""

from __future__ import annotations

from typing import Any

from factory.memory.store import Store, get_store
from factory.observability.logging import get_logger

log = get_logger("audit")


class AuditTrail:
    def __init__(self, store: Store | None = None) -> None:
        self._store = store or get_store()

    def log_event(
        self,
        event: str,
        *,
        project_id: str | None = None,
        agent_id: str | None = None,
        model: str | None = None,
        provider: str | None = None,
        tokens_in: int = 0,
        tokens_out: int = 0,
        cost_usd: float = 0.0,
        latency_ms: int | None = None,
        status: str | None = None,
        detail: dict[str, Any] | None = None,
    ) -> None:
        entry = {
            "event": event,
            "project_id": project_id,
            "agent_id": agent_id,
            "model": model,
            "provider": provider,
            "tokens_in": tokens_in,
            "tokens_out": tokens_out,
            "cost_usd": cost_usd,
            "latency_ms": latency_ms,
            "status": status,
            "detail": detail or {},
        }
        self._store.audit(entry)
        # 'event' é a chave reservada da mensagem no structlog — renomeia p/ evitar colisão.
        safe = {k: v for k, v in entry.items() if k not in ("detail", "event")}
        log.info("audit", audit_event=entry["event"], **safe)

    def history(self, project_id: str) -> list[dict[str, Any]]:
        return self._store.list_audit(project_id)
