"""Camada RAG (recuperação de contexto). ChromaDB com fallback in-process.

Cada agente tem sua própria coleção (`kb-<agent_id>`) para expandir seu conhecimento,
além da coleção compartilhada `kb-shared` (documentos técnicos, padrões de código,
componentes reutilizáveis, templates de arquitetura, políticas, casos anteriores).
"""

from __future__ import annotations

import threading
from typing import Any

from factory.config import get_settings
from factory.observability.logging import get_logger

log = get_logger("vector")


class _NaiveIndex:
    """Fallback: busca por sobreposição de termos, sem embeddings externos.

    Upsert por id (o mesmo `doc_id` substitui o anterior) para paridade com o Chroma
    (`col.upsert`), condição necessária para o CRUD da aba Administração no modo offline.
    """

    def __init__(self) -> None:
        self._docs: dict[str, list[tuple[str, str, dict]]] = {}

    def add(self, collection: str, doc_id: str, text: str, meta: dict) -> None:
        rows = self._docs.setdefault(collection, [])
        for i, (existing_id, _, _) in enumerate(rows):
            if existing_id == doc_id:          # upsert: substitui in-place
                rows[i] = (doc_id, text, meta)
                return
        rows.append((doc_id, text, meta))

    def query(self, collection: str, text: str, k: int) -> list[dict]:
        terms = set(text.lower().split())
        scored = []
        for doc_id, doc_text, meta in self._docs.get(collection, []):
            overlap = len(terms & set(doc_text.lower().split()))
            if overlap:
                scored.append((overlap, doc_id, doc_text, meta))
        scored.sort(reverse=True, key=lambda x: x[0])
        return [{"id": i, "text": t, "meta": m, "score": s} for s, i, t, m in scored[:k]]

    def count(self, collection: str) -> int:
        return len(self._docs.get(collection, []))

    def get(self, collection: str, doc_id: str) -> dict | None:
        for did, text, meta in self._docs.get(collection, []):
            if did == doc_id:
                return {"id": did, "text": text, "meta": meta}
        return None

    def list(self, collection: str, q: str, limit: int, offset: int) -> dict:
        rows = self._docs.get(collection, [])
        if q:
            ql = q.lower()
            rows = [r for r in rows if ql in r[1].lower()]
        total = len(rows)
        page = rows[offset:offset + limit]
        items = [{"id": did, "text": text, "meta": meta} for did, text, meta in page]
        return {"items": items, "total": total}

    def delete(self, collection: str, ids: list[str]) -> int:
        rows = self._docs.get(collection)
        if not rows:
            return 0
        idset = set(ids)
        before = len(rows)
        self._docs[collection] = [r for r in rows if r[0] not in idset]
        return before - len(self._docs[collection])


class VectorMemory:
    def __init__(self) -> None:
        self._client = None
        self._naive = _NaiveIndex()
        s = get_settings()
        try:
            import chromadb  # noqa: PLC0415

            self._client = chromadb.HttpClient(host=s.chroma_host, port=s.chroma_port)
            self._client.heartbeat()
            log.info("vector_backend", backend="chroma")
        except Exception as exc:  # noqa: BLE001
            log.warning("vector_fallback", reason=repr(exc))
            self._client = None

    @staticmethod
    def collection_for(agent_id: str | None) -> str:
        return f"kb-{agent_id}" if agent_id else "kb-shared"

    def index(self, collection: str, doc_id: str, text: str,
              meta: dict[str, Any] | None = None) -> None:
        meta = meta or {}
        if self._client is None:
            self._naive.add(collection, doc_id, text, meta)
            return
        col = self._client.get_or_create_collection(collection)
        col.upsert(ids=[doc_id], documents=[text], metadatas=[meta])

    def search(self, collection: str, query: str, k: int = 4) -> list[dict[str, Any]]:
        if self._client is None:
            return self._naive.query(collection, query, k)
        try:
            col = self._client.get_or_create_collection(collection)
            res = col.query(query_texts=[query], n_results=k)
            ids = res.get("ids", [[]])[0]
            docs = res.get("documents", [[]])[0]
            metas = res.get("metadatas", [[]])[0]
            dists = (res.get("distances") or [[None] * len(docs)])[0]
            return [{"id": i, "text": d, "meta": m or {}, "score": s}
                    for i, d, m, s in zip(ids, docs, metas, dists)]
        except Exception as exc:  # noqa: BLE001
            log.warning("vector_query_error", reason=repr(exc))
            return []

    def count(self, collection: str) -> int:
        """Nº de documentos numa coleção (para diagnósticos/seed)."""
        if self._client is None:
            return self._naive.count(collection)
        try:
            return self._client.get_or_create_collection(collection).count()
        except Exception:  # noqa: BLE001
            return 0

    # ---- CRUD administrativo (aba Administração) ----
    def list_documents(self, collection: str, q: str = "",
                       limit: int = 50, offset: int = 0) -> dict[str, Any]:
        """Lista documentos de uma coleção (paginado, filtro `q` por substring no texto)."""
        if self._client is None:
            return self._naive.list(collection, q, limit, offset)
        try:
            col = self._client.get_or_create_collection(collection)
            where_doc = {"$contains": q} if q else None
            # Total com o mesmo filtro (só ids — barato o suficiente para uma KB local).
            total = len(col.get(where_document=where_doc, include=[])["ids"]) if q \
                else col.count()
            res = col.get(where_document=where_doc, limit=limit, offset=offset,
                          include=["documents", "metadatas"])
            ids = res.get("ids", [])
            docs = res.get("documents") or [""] * len(ids)
            metas = res.get("metadatas") or [{}] * len(ids)
            items = [{"id": i, "text": d, "meta": m or {}}
                     for i, d, m in zip(ids, docs, metas)]
            return {"items": items, "total": total}
        except Exception as exc:  # noqa: BLE001
            log.warning("vector_list_error", collection=collection, reason=repr(exc))
            return {"items": [], "total": 0}

    def get_document(self, collection: str, doc_id: str) -> dict[str, Any] | None:
        """Detalhe de um documento por id (None se não existir)."""
        if self._client is None:
            return self._naive.get(collection, doc_id)
        try:
            col = self._client.get_or_create_collection(collection)
            res = col.get(ids=[doc_id], include=["documents", "metadatas"])
            ids = res.get("ids", [])
            if not ids:
                return None
            docs = res.get("documents") or [""]
            metas = res.get("metadatas") or [{}]
            return {"id": ids[0], "text": docs[0], "meta": metas[0] or {}}
        except Exception as exc:  # noqa: BLE001
            log.warning("vector_get_error", collection=collection, reason=repr(exc))
            return None

    def delete(self, collection: str, ids: list[str]) -> int:
        """Remove documentos por id. Retorna a quantidade solicitada removida (best-effort)."""
        if not ids:
            return 0
        if self._client is None:
            return self._naive.delete(collection, ids)
        try:
            self._client.get_or_create_collection(collection).delete(ids=ids)
            return len(ids)
        except Exception as exc:  # noqa: BLE001
            log.warning("vector_delete_error", collection=collection, reason=repr(exc))
            return 0

    def close(self) -> None:
        """Fecha o cliente ChromaDB de forma silenciosa, se houver o que fechar (shutdown)."""
        if self._client is None:
            return
        close = getattr(self._client, "close", None)
        if callable(close):
            try:
                close()
            except Exception as exc:  # noqa: BLE001
                log.warning("vector_close_error", reason=repr(exc))


_vector: VectorMemory | None = None
_vector_lock = threading.Lock()


def get_vector() -> VectorMemory:
    """Instância compartilhada de `VectorMemory` (uma por processo).

    Com Chroma, qualquer instância fala com o mesmo servidor. No fallback in-process
    (`_NaiveIndex`), o índice vive por instância — então agentes e a aba Administração
    precisam da **mesma** instância para que uma edição no RAG seja imediatamente visível
    na busca dos agentes (e nos testes offline).
    """
    global _vector
    if _vector is not None:
        return _vector
    with _vector_lock:
        if _vector is None:
            _vector = VectorMemory()
        return _vector


def reset_vector() -> None:
    """Usado em testes para forçar um índice limpo."""
    global _vector
    _vector = None
