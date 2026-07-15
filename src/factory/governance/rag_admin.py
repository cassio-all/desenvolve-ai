"""Administração das bases RAG dos agentes (CRUD via portal, sem rodar seeds na mão).

Camada fina sobre `VectorMemory` (ChromaDB) que expõe CRUD de documentos das coleções `kb-*`
da fábrica, com:
  - **whitelist** de coleções administráveis (não permite nomes fora do sandbox);
  - **chunking** de textos grandes reutilizando `factory.ingest.chunk.chunk_text`;
  - **preservação dos metadados de citação** (source, author, página/locator, agent);
  - **ingestão de arquivo** (`.md/.txt/.pdf/...`) reutilizando `factory.ingest.extract`;
  - **auditoria** append-only de toda operação de escrita (`governance/audit.py`).

Usa o **singleton** `get_vector()` — a mesma instância dos agentes — para que qualquer
alteração apareça de imediato na busca RAG (inclusive no modo offline in-process).
"""

from __future__ import annotations

import re
import tempfile
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

from factory.governance.audit import AuditTrail
from factory.ingest.chunk import DEFAULT_MAX_CHARS, chunk_text
from factory.ingest.extract import classify_file, extract_text
from factory.ingest.references import clean_meta
from factory.memory.vector import get_vector


# --------------------------------------------------------------------------- #
# Whitelist de coleções administráveis (name -> {agent_id, label})
# --------------------------------------------------------------------------- #
ADMIN_COLLECTIONS: dict[str, dict[str, str]] = {
    "kb-01-intake-business-case": {"agent_id": "01-intake", "label": "01 · Intake — Business Case"},
    "kb-01-intake-ux": {"agent_id": "01-intake", "label": "01 · Intake — UX/Navegação"},
    "kb-05-solution-architect": {"agent_id": "05-solution-architect", "label": "05 · Solution Architect"},
    "kb-06-data-architect": {"agent_id": "06-data-architect", "label": "06 · Data Architect"},
    "kb-07-api-designer": {"agent_id": "07-api-designer", "label": "07 · API Designer"},
    "kb-08-frontend-dev": {"agent_id": "08-frontend-dev", "label": "08 · Front-end Dev"},
    "kb-09-backend-dev": {"agent_id": "09-backend-dev", "label": "09 · Back-end Dev"},
    "kb-10-qa-tester": {"agent_id": "10-qa-tester", "label": "10 · QA/Tester"},
    "kb-11-devsecops": {"agent_id": "11-devsecops", "label": "11 · DevSecOps"},
    "kb-12-reviewer": {"agent_id": "12-reviewer", "label": "12 · Reviewer"},
    "kb-shared": {"agent_id": "", "label": "Compartilhada (kb-shared)"},
    # Aliases de domínio usados por alguns seeds/MCP (escrita permitida, mesma governança).
    "kb-architecture": {"agent_id": "05-solution-architect", "label": "Arquitetura (alias)"},
    "kb-data": {"agent_id": "06-data-architect", "label": "Dados (alias)"},
    "kb-api": {"agent_id": "07-api-designer", "label": "API (alias)"},
    "kb-frontend": {"agent_id": "08-frontend-dev", "label": "Front-end (alias)"},
    "kb-backend": {"agent_id": "09-backend-dev", "label": "Back-end (alias)"},
    "kb-qa": {"agent_id": "10-qa-tester", "label": "QA (alias)"},
    "kb-devsecops": {"agent_id": "11-devsecops", "label": "DevSecOps (alias)"},
    "kb-reviewer": {"agent_id": "12-reviewer", "label": "Reviewer (alias)"},
}

# Extensões de ingestão aceitas (o extractor precisa classificá-las como 'document').
INGESTABLE_HINT = ".md, .txt, .pdf, .docx, .pptx, código-fonte e formatos textuais"


class RagAdminError(Exception):
    """Erro de negócio da administração RAG (traduzido para HTTP nas rotas)."""

    def __init__(self, message: str, status_code: int = 400) -> None:
        super().__init__(message)
        self.status_code = status_code


def _now() -> str:
    return datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def _slug(text: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", (text or "").lower()).strip("-")[:48] or "doc"


def _require_collection(name: str) -> dict[str, str]:
    info = ADMIN_COLLECTIONS.get(name)
    if info is None:
        raise RagAdminError(
            f"coleção '{name}' não é administrável (fora da whitelist)", status_code=404)
    return info


def _base_meta(name: str, metadata: dict[str, Any] | None) -> dict[str, Any]:
    """Monta os metadados preservando os campos de citação usados pelo RAG dos agentes."""
    md = dict(metadata or {})
    info = ADMIN_COLLECTIONS[name]
    page = md.get("page") or md.get("locator")
    meta = {
        "source": md.get("source") or md.get("title") or "documento administrativo",
        "title": md.get("title", ""),
        "author_or_org": md.get("author") or md.get("author_or_org", ""),
        "owner": md.get("author") or md.get("owner", ""),
        "url": md.get("url", ""),
        "framework": md.get("framework", ""),
        "domain": md.get("domain", ""),
        "locator": (f"p. {page}" if page and str(page).isdigit() else (page or "")),
        "classification": md.get("classification", "internal"),
        "agent": md.get("agent_id") or info["agent_id"],
        "collection": name,
        "origin": "admin",
        "updated_at": _now(),
    }
    # Preserva quaisquer campos extras enviados (sem sobrescrever os canônicos acima).
    for k, v in md.items():
        meta.setdefault(k, v)
    return clean_meta(meta)


# --------------------------------------------------------------------------- #
# Leitura
# --------------------------------------------------------------------------- #
def list_collections() -> list[dict[str, Any]]:
    """Lista as coleções administráveis com rótulo, agente e contagem de documentos."""
    vec = get_vector()
    out = []
    for name, info in ADMIN_COLLECTIONS.items():
        out.append({"name": name, "label": info["label"],
                    "agent_id": info["agent_id"], "count": vec.count(name)})
    return out


def list_documents(name: str, q: str = "", limit: int = 50, offset: int = 0) -> dict[str, Any]:
    _require_collection(name)
    limit = max(1, min(int(limit or 50), 200))
    offset = max(0, int(offset or 0))
    res = get_vector().list_documents(name, q=q, limit=limit, offset=offset)
    return {"collection": name, "q": q, "limit": limit, "offset": offset,
            "total": res.get("total", 0), "items": res.get("items", [])}


def get_document(name: str, doc_id: str) -> dict[str, Any]:
    _require_collection(name)
    doc = get_vector().get_document(name, doc_id)
    if doc is None:
        raise RagAdminError(f"documento '{doc_id}' não encontrado em '{name}'", status_code=404)
    return {"collection": name, **doc}


# --------------------------------------------------------------------------- #
# Escrita (auditada)
# --------------------------------------------------------------------------- #
def create_document(name: str, text: str, metadata: dict[str, Any] | None = None,
                    doc_id: str | None = None, chunk: bool = True) -> dict[str, Any]:
    """Cria documento(s). Texto longo é fatiado em chunks (rastreáveis) se `chunk=True`."""
    info = _require_collection(name)
    text = (text or "").strip()
    if not text:
        raise RagAdminError("texto do documento é obrigatório")
    base = _base_meta(name, metadata)
    base_id = doc_id or f"admin::{_slug(base.get('source', 'doc'))}::{_now()}"
    vec = get_vector()

    if chunk and len(text) > DEFAULT_MAX_CHARS:
        pieces = chunk_text(text)
        ids = []
        for i, piece in enumerate(pieces):
            cid = f"{base_id}::c{i:03d}"
            meta = dict(base, doc_id=base_id, chunk_index=i, chunk_total=len(pieces))
            vec.index(name, cid, piece, clean_meta(meta))
            ids.append(cid)
    else:
        vec.index(name, base_id, text, clean_meta(dict(base, doc_id=base_id)))
        ids = [base_id]

    AuditTrail().log_event("rag_admin_create", agent_id=info["agent_id"], status="ok",
                           detail={"collection": name, "ids": ids, "chunks": len(ids)})
    return {"collection": name, "ids": ids, "chunks": len(ids)}


def update_document(name: str, doc_id: str, text: str,
                    metadata: dict[str, Any] | None = None) -> dict[str, Any]:
    """Atualiza (upsert) um documento existente pelo mesmo id, preservando citação."""
    info = _require_collection(name)
    text = (text or "").strip()
    if not text:
        raise RagAdminError("texto do documento é obrigatório")
    vec = get_vector()
    if vec.get_document(name, doc_id) is None:
        raise RagAdminError(f"documento '{doc_id}' não encontrado em '{name}'", status_code=404)
    meta = _base_meta(name, metadata)
    meta["doc_id"] = meta.get("doc_id", doc_id)
    vec.index(name, doc_id, text, clean_meta(meta))
    AuditTrail().log_event("rag_admin_update", agent_id=info["agent_id"], status="ok",
                           detail={"collection": name, "id": doc_id})
    return {"collection": name, "id": doc_id, "updated": True}


def delete_document(name: str, doc_id: str) -> dict[str, Any]:
    """Remove um documento por id (confirmação exigida na UI)."""
    info = _require_collection(name)
    vec = get_vector()
    if vec.get_document(name, doc_id) is None:
        raise RagAdminError(f"documento '{doc_id}' não encontrado em '{name}'", status_code=404)
    deleted = vec.delete(name, [doc_id])
    AuditTrail().log_event("rag_admin_delete", agent_id=info["agent_id"], status="ok",
                           detail={"collection": name, "id": doc_id, "deleted": deleted})
    return {"collection": name, "id": doc_id, "deleted": deleted}


def ingest_file(name: str, filename: str, raw: bytes,
                metadata: dict[str, Any] | None = None) -> dict[str, Any]:
    """Ingere um arquivo: extrai texto, fatia em chunks e indexa com metadados de citação."""
    info = _require_collection(name)
    if classify_file(filename) != "document":
        raise RagAdminError(
            f"tipo de arquivo não suportado para ingestão ({INGESTABLE_HINT})")
    suffix = Path(filename).suffix or ".txt"
    with tempfile.NamedTemporaryFile(suffix=suffix, delete=False) as tmp:
        tmp.write(raw)
        tmp_path = Path(tmp.name)
    try:
        text = extract_text(tmp_path)
    finally:
        tmp_path.unlink(missing_ok=True)
    if not text or text.startswith("["):  # nota "[binário]"/"[erro]" não é conteúdo útil
        raise RagAdminError(f"não foi possível extrair texto de '{filename}'")

    meta = dict(metadata or {})
    meta.setdefault("source", filename)
    meta.setdefault("title", filename)
    res = create_document(name, text, meta, chunk=True)
    AuditTrail().log_event("rag_admin_ingest", agent_id=info["agent_id"], status="ok",
                           detail={"collection": name, "file": filename,
                                   "chunks": res["chunks"]})
    return {"collection": name, "file": filename, **res}
