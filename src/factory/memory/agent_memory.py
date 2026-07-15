"""Fachada de memória por agente.

Cada agente recebe uma instância de `AgentMemory` isolada pelo seu `agent_id`, expondo:
  - long-term  (Postgres, namespaced por agente/projeto)
  - short-term (Redis, cache de contexto com TTL)
  - RAG        (Chroma, coleção própria + coleção compartilhada)

Esta é a estrutura de memória de persistência individual exigida por cada agente.
"""

from __future__ import annotations

import time
from typing import Any

from factory.memory.redis_store import ShortTermMemory
from factory.memory.store import get_store
from factory.memory.vector import VectorMemory, get_vector

# Backend de contexto curto (Redis) compartilhado entre agentes.
_short = ShortTermMemory()

# O vetor (RAG) é sempre o **singleton de processo** `get_vector()` — a mesma instância
# usada pela aba Administração —, resolvido preguiçosamente a cada uso para que uma edição
# no RAG apareça de imediato na busca dos agentes (e para não fixar uma instância obsoleta).


def close_memory() -> None:
    """Fecha as conexões compartilhadas (Redis/Chroma) no shutdown, sem levantar."""
    _short.close()
    get_vector().close()


class AgentMemory:
    def __init__(self, agent_id: str, project_id: str) -> None:
        self.agent_id = agent_id
        self.project_id = project_id
        self._store = get_store()

    # ---- long-term ----
    def save(self, key: str, value: Any) -> None:
        self._store.memory_put(self.agent_id, self.project_id, key, value)

    def load(self, key: str) -> Any | None:
        return self._store.memory_get(self.agent_id, self.project_id, key)

    # ---- short-term ----
    def cache(self, key: str, value: Any, ttl: int = 3600) -> None:
        _short.remember(self.agent_id, self.project_id, key, value, ttl)

    def cached(self, key: str) -> Any | None:
        return _short.recall(self.agent_id, self.project_id, key)

    # ---- RAG ----
    def learn(self, doc_id: str, text: str, meta: dict[str, Any] | None = None) -> None:
        """Expande a base de conhecimento própria do agente."""
        get_vector().index(VectorMemory.collection_for(self.agent_id), doc_id, text, meta)

    def retrieve(self, query: str, k: int = 4, shared: bool = True) -> list[dict[str, Any]]:
        """Recupera contexto da coleção do agente + (opcional) coleção compartilhada."""
        results = self._search_logged(VectorMemory.collection_for(self.agent_id), query, k)
        if shared:
            results += self._search_logged(VectorMemory.collection_for(None), query, k)
        return results

    def kb_search(self, collection: str, query: str, k: int = 3) -> list[dict[str, Any]]:
        """Consulta uma base de conhecimento nomeada (ex.: as coleções do Intake)."""
        return self._search_logged(collection, query, k)

    def _search_logged(self, collection: str, query: str, k: int) -> list[dict[str, Any]]:
        """Busca no RAG emitindo telemetria de retrieval (append-only na auditoria).

        Alimenta o Monitoramento (grupo 7): Retrieval Hit/Empty Rate e Retrieval Latency,
        e serve de proxy para Tool Call Success. Nunca deixa a auditoria quebrar a busca.
        """
        from factory.governance.audit import AuditTrail  # noqa: PLC0415  (evita ciclo no import)

        t0 = time.perf_counter()
        hits = get_vector().search(collection, query, k)
        latency = int((time.perf_counter() - t0) * 1000)
        try:
            AuditTrail().log_event(
                "rag_retrieval", project_id=self.project_id, agent_id=self.agent_id,
                latency_ms=latency, status="empty" if not hits else "ok",
                detail={"collection": collection, "k": k, "hits": len(hits),
                        "empty": not hits})
        except Exception:  # noqa: BLE001  - telemetria nunca quebra a recuperação
            pass
        return hits
