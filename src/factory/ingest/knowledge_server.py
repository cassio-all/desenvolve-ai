"""Construtor **genérico** de servidor MCP de base de conhecimento (RAG/ChromaDB).

Fábrica reutilizável usada pelos servidores de conhecimento por domínio — arquitetura
(agente 05) e dados/IA (agente 06) — expondo o contrato mínimo de vector DB
(search / upsert / delete) da spec `mcp-vector-db-contract`, com governança:

  - coleções **whitelisted** (leitura e escrita);
  - escrita (ingestão/upsert/delete) exige `allow_write=True`;
  - respostas de busca **citáveis** (fonte, org, framework, página);
  - logs registram coleção/filtros/top_k — nunca o texto sensível integral.

As ferramentas são registradas com um **prefixo** por domínio (ex.: `arch_search`,
`data_search`), para ficarem distinguíveis no Claude Code.
"""

from __future__ import annotations

import json
from pathlib import Path


def citation(hit: dict) -> dict:
    """Normaliza um resultado de busca num formato citável (contrato de saída)."""
    m = hit.get("meta") or {}
    return {
        "id": hit.get("id", ""),
        "text": (hit.get("text") or "")[:800],
        "score": hit.get("score"),
        "source": m.get("source") or m.get("source_title") or "(fonte)",
        "owner": m.get("owner") or m.get("author_or_org", ""),
        "framework": m.get("framework", ""),
        "domain": m.get("domain", ""),
        "url": m.get("url", ""),
        "locator": m.get("locator") or m.get("section_hint", ""),
        "classification": m.get("classification", "public"),
    }


def read_jsonl(path: Path) -> list[dict]:
    if not path.exists():
        return []
    return [json.loads(x) for x in path.read_text("utf-8").splitlines() if x.strip()]


def build_knowledge_server(*, name: str, collection: str, knowledge_dir: str | Path,
                           tool_prefix: str, readable: tuple[str, ...],
                           writable: tuple[str, ...]):
    """Monta um FastMCP com as ferramentas `<prefix>_search/sources/stats/ingest_*/upsert/delete`."""
    from mcp.server.fastmcp import FastMCP  # type: ignore

    from factory.ingest.references import ALLOWED_COLLECTIONS, ReferenceIngestor, clean_meta
    from factory.memory.vector import VectorMemory
    from factory.observability.logging import get_logger

    log = get_logger(f"mcp.{name}")
    vec = VectorMemory()
    mcp = FastMCP(name)
    know = Path(knowledge_dir)

    def _guard_read(col: str) -> str:
        if col not in readable:
            raise ValueError(f"coleção '{col}' fora da whitelist de leitura {readable}")
        return col

    def _guard_write(col: str, allow_write: bool) -> str:
        if not allow_write:
            raise PermissionError(
                "escrita negada: passe allow_write=True para ingerir/alterar a base")
        if col not in writable and col not in ALLOWED_COLLECTIONS:
            raise ValueError(f"coleção '{col}' fora da whitelist de escrita {writable}")
        return col

    # ---- leitura ---------------------------------------------------------------- #
    def search(query: str, k: int = 5, framework: str = "",
               collection: str = collection) -> list[dict]:
        """Busca semântica **citável** na base de conhecimento (texto + fonte + página).
        Opcionalmente filtra por `framework`. Complementa com a coleção compartilhada."""
        col = _guard_read(collection)
        log.info("kb_search", collection=col, k=k, framework=framework or "*")
        hits = vec.search(col, query, k=max(k * 3, k) if framework else k)
        cites = [citation(h) for h in hits]
        if framework:
            fl = framework.lower()
            cites = [c for c in cites if fl in (c["framework"] or "").lower()][:k]
        if len(cites) < k:
            for h in vec.search("kb-shared", query, k=k - len(cites)):
                cites.append(citation(h))
        return cites[:k]

    def sources(domain: str = "") -> list[dict]:
        """Lista o catálogo de fontes de referência (manifesto), opcionalmente por domínio."""
        rows = read_jsonl(know / "sources_manifest.jsonl")
        if domain:
            rows = [r for r in rows if r.get("domain") == domain]
        return [{"id": r["id"], "source": r.get("source_title"), "owner": r.get("owner"),
                 "framework": r.get("framework"), "domain": r.get("domain"),
                 "url": r.get("url"), "ingestion": r.get("ingestion"),
                 "type": r.get("type")} for r in rows]

    def stats() -> dict:
        """Contagem de chunks por coleção legível (diagnóstico)."""
        return {c: vec.count(c) for c in readable}

    # ---- escrita (gated) -------------------------------------------------------- #
    def ingest_pdf(path_or_url: str, source_title: str, framework: str = "",
                   owner: str = "", classification: str = "public",
                   collection: str = collection, allow_write: bool = False) -> dict:
        """Ingere um PDF (caminho local ou URL): extrai página a página, chunkeia e indexa
        com metadados de citação. Requer allow_write=True."""
        col = _guard_write(collection, allow_write)
        ing = ReferenceIngestor(col, vec=vec)
        src = {"source_title": source_title, "owner": owner, "framework": framework,
               "classification": classification, "type": "pdf", "ingestion": "full_text"}
        if path_or_url.lower().startswith(("http://", "https://")):
            src["url"] = path_or_url
        else:
            src["path"] = path_or_url
        rep = ing.ingest_pdf(src, download=True)
        log.info("kb_ingest_pdf", collection=col, source=source_title, chunks=rep.chunks)
        return {"mode": rep.mode, "chunks": rep.chunks, "doc_id": rep.id, "note": rep.note}

    def ingest_url(url: str, source_title: str, framework: str = "", owner: str = "",
                   classification: str = "public", collection: str = collection,
                   allow_write: bool = False) -> dict:
        """Ingere uma página web (HTML → texto → chunks). Requer allow_write=True."""
        col = _guard_write(collection, allow_write)
        ing = ReferenceIngestor(col, vec=vec)
        src = {"source_title": source_title, "owner": owner, "framework": framework,
               "classification": classification, "type": "web", "ingestion": "full_text",
               "url": url}
        rep = ing.ingest_web(src)
        log.info("kb_ingest_url", collection=col, source=source_title, chunks=rep.chunks)
        return {"mode": rep.mode, "chunks": rep.chunks, "doc_id": rep.id}

    def upsert(documents: list[dict], collection: str = collection,
               allow_write: bool = False) -> dict:
        """Upsert direto (contrato). `documents`: [{id, text, metadata}]. Requer allow_write."""
        col = _guard_write(collection, allow_write)
        n = 0
        for d in documents:
            meta = clean_meta({"classification": "public", **(d.get("metadata") or {})})
            vec.index(col, d["id"], d.get("text", ""), meta)
            n += 1
        log.info("kb_upsert", collection=col, documents=n)
        return {"upserted": n, "collection": col}

    def delete(ids: list[str], collection: str = collection,
               allow_write: bool = False) -> dict:
        """Remove documentos por id (contrato). Requer allow_write=True."""
        col = _guard_write(collection, allow_write)
        deleted = 0
        if vec._client is not None:  # noqa: SLF001
            try:
                vec._client.get_or_create_collection(col).delete(ids=ids)  # noqa: SLF001
                deleted = len(ids)
            except Exception as exc:  # noqa: BLE001
                log.warning("kb_delete_error", reason=repr(exc))
        log.info("kb_delete", collection=col, ids=len(ids))
        return {"deleted": deleted, "collection": col}

    # ---- registro com prefixo por domínio --------------------------------------- #
    p = tool_prefix
    mcp.tool(name=f"{p}_search")(search)
    mcp.tool(name=f"{p}_sources")(sources)
    mcp.tool(name=f"{p}_stats")(stats)
    mcp.tool(name=f"{p}_ingest_pdf")(ingest_pdf)
    mcp.tool(name=f"{p}_ingest_url")(ingest_url)
    mcp.tool(name=f"{p}_upsert")(upsert)
    mcp.tool(name=f"{p}_delete")(delete)
    return mcp
