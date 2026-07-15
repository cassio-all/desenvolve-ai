"""Ingestão de **conhecimento de referência** (frameworks, well-architected, padrões)
para dentro de uma coleção do ChromaDB, consumível pelos agentes via RAG.

Fontes suportadas (campo `type` do manifesto):
  - `corpus`          : registro curado já em texto (JSONL local, offline-first).
  - `pdf`             : PDF local (`path`) ou remoto (`url`) → extração paginada → chunks.
  - `web`             : página HTML (`url`) → texto limpo → chunks.
  - `repo` / `ref`    : repositório/URL só citado como referência (sem copiar conteúdo).

Política de ingestão (campo `ingestion`):
  - `full_text`       : indexa o conteúdo em chunks (requer `path`/`url` acessível).
  - `reference_only`  : indexa apenas um cartão de citação (título, org, url, tópicos).

Governança (spec `mcp-vector-db-contract`): todo documento carrega
`source`, `url`, `owner`, `classification`, `created_at`; todo chunk preserva a referência
ao documento original (`doc_id`, `page_start`/`page_end`, `chunk_index`). O log registra
apenas identificadores e contagens — nunca o texto sensível integral.
"""

from __future__ import annotations

import re
from dataclasses import dataclass, field
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

from factory.ingest.chunk import chunk_pages, chunk_text
from factory.ingest.extract import extract_pages
from factory.memory.vector import VectorMemory
from factory.observability.logging import get_logger

log = get_logger("ingest.references")

# Coleções em que a ingestão de referência é permitida (whitelist de escrita).
ALLOWED_COLLECTIONS = {
    "kb-05-solution-architect", "kb-architecture",
    "kb-06-data-architect", "kb-data",
    "kb-07-api-designer", "kb-api",
    "kb-08-frontend-dev", "kb-frontend",
    "kb-09-backend-dev", "kb-backend",
    "kb-10-qa-tester", "kb-qa",
    "kb-11-devsecops", "kb-devsecops",
    "kb-12-reviewer", "kb-reviewer",
    "kb-shared",
}

_TAG = re.compile(r"<(script|style)[^>]*>.*?</\1>", re.I | re.S)
_HTML = re.compile(r"<[^>]+>")
_WS = re.compile(r"\n{3,}")


def _now() -> str:
    return datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def _slug(text: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", (text or "").lower()).strip("-")[:60] or "src"


def _extraction_failed(text: str) -> bool:
    """Heurística: o texto extraído é uma nota de erro do extrator ou é curto demais."""
    t = (text or "").strip()
    if len(t) < 200:
        return True
    if t.startswith("[") and ("não foi possível extrair" in t or "sem texto extraível" in t):
        return True
    return False


def clean_meta(meta: dict[str, Any]) -> dict[str, Any]:
    """ChromaDB só aceita metadados escalares — achata listas e remove nulos."""
    out: dict[str, Any] = {}
    for k, v in meta.items():
        if v is None or v == "":
            continue
        if isinstance(v, (str, int, float, bool)):
            out[k] = v
        elif isinstance(v, (list, tuple)):
            out[k] = ", ".join(str(x) for x in v)
        else:
            out[k] = str(v)
    return out


def html_to_text(html: str) -> str:
    """Extração de texto de HTML sem dependências externas (best-effort)."""
    html = _TAG.sub(" ", html)
    html = re.sub(r"<(br|/p|/div|/li|/h[1-6])\s*/?>", "\n", html, flags=re.I)
    text = _HTML.sub(" ", html)
    text = (text.replace("&nbsp;", " ").replace("&amp;", "&")
            .replace("&lt;", "<").replace("&gt;", ">").replace("&#39;", "'"))
    return _WS.sub("\n\n", text).strip()


def fetch(url: str, timeout: float = 30.0) -> tuple[bytes, str]:
    """Baixa uma URL. Retorna `(bytes, content_type)`. Levanta em erro de rede."""
    import httpx  # noqa: PLC0415

    headers = {"User-Agent": "agente-cv-factory/1.0 (+solution-architect knowledge ingest)"}
    with httpx.Client(follow_redirects=True, timeout=timeout, headers=headers) as client:
        resp = client.get(url)
        resp.raise_for_status()
        return resp.content, resp.headers.get("content-type", "")


@dataclass
class SourceReport:
    id: str
    source: str
    mode: str            # "full_text" | "reference_only" | "skipped"
    chunks: int = 0
    note: str = ""


@dataclass
class IngestResult:
    collection: str
    documents: int = 0
    chunks: int = 0
    reports: list[SourceReport] = field(default_factory=list)

    def summary(self) -> str:
        return (f"coleção '{self.collection}': {self.documents} fontes, "
                f"{self.chunks} chunks (total agora: n/d)")


class ReferenceIngestor:
    """Orquestra a ingestão de conhecimento de referência numa coleção do ChromaDB."""

    def __init__(self, collection: str, vec: VectorMemory | None = None,
                 pdf_dir: str | Path | None = None) -> None:
        if collection not in ALLOWED_COLLECTIONS:
            raise ValueError(
                f"coleção '{collection}' não está na whitelist {sorted(ALLOWED_COLLECTIONS)}")
        self.collection = collection
        self.vec = vec or VectorMemory()
        self.pdf_dir = Path(pdf_dir) if pdf_dir else Path("data/knowledge/architecture/pdfs")

    # ---- primitivas de indexação -------------------------------------------------- #
    def _base_meta(self, src: dict[str, Any]) -> dict[str, Any]:
        """Metadados de governança comuns a todo documento de uma fonte."""
        return {
            "source": src.get("source_title") or src.get("title") or src.get("id", "fonte"),
            "author_or_org": src.get("owner") or src.get("author_or_org", ""),
            "owner": src.get("owner") or src.get("author_or_org", ""),
            "url": src.get("url", ""),
            "framework": src.get("framework", ""),
            "domain": src.get("domain", ""),
            "classification": src.get("classification", "public"),
            "license": src.get("license", ""),
            "source_type": src.get("type", ""),
            "created_at": _now(),
            "collection": self.collection,
        }

    def _index_chunks(self, doc_id: str, chunks: list, base: dict[str, Any]) -> int:
        n = 0
        total = len(chunks)
        for ch in chunks:
            meta = dict(base)
            meta.update({
                "doc_id": doc_id,
                "chunk_index": ch.index,
                "chunk_total": total,
                "page_start": ch.page_start,
                "page_end": ch.page_end,
                "locator": (f"p. {ch.page_start}"
                            + (f"–{ch.page_end}" if ch.page_end != ch.page_start else "")),
            })
            self.vec.index(self.collection, f"{doc_id}::c{ch.index:03d}", ch.text,
                           clean_meta(meta))
            n += 1
        return n

    # ---- modos de ingestão -------------------------------------------------------- #
    def ingest_corpus_record(self, rec: dict[str, Any]) -> SourceReport:
        """Registro curado (offline): texto já pronto, chunkeado se for longo."""
        doc_id = rec.get("id") or f"corpus::{_slug(rec.get('source_title', ''))}"
        text = (rec.get("text") or rec.get("document") or "").strip()
        base = self._base_meta(rec)
        base.update(clean_meta(rec.get("metadata", {})))
        if not text:
            return SourceReport(doc_id, base["source"], "skipped", note="sem texto")
        pieces = chunk_text(text)
        from factory.ingest.chunk import Chunk  # noqa: PLC0415
        chunks = [Chunk(text=t, index=i) for i, t in enumerate(pieces)]
        n = self._index_chunks(doc_id, chunks, base)
        return SourceReport(doc_id, base["source"], "full_text", chunks=n)

    def ingest_reference_card(self, src: dict[str, Any]) -> SourceReport:
        """Indexa apenas um cartão de citação (não copia conteúdo protegido)."""
        doc_id = src.get("id") or f"ref::{_slug(src.get('source_title', ''))}"
        base = self._base_meta(src)
        topics = src.get("topics") or src.get("recommended_tags") or []
        card = (f"{base['source']} — {base['owner']}. "
                f"Referência de arquitetura ({base['framework'] or base['source_type']}). "
                f"Tópicos: {', '.join(topics) if topics else 'arquitetura de soluções'}. "
                f"{src.get('note', '')} Fonte: {base['url']}").strip()
        base["section_hint"] = "Fonte recomendada (referência)"
        self.vec.index(self.collection, doc_id, card, clean_meta(base))
        return SourceReport(doc_id, base["source"], "reference_only", chunks=1)

    def ingest_pdf(self, src: dict[str, Any], *, download: bool = True) -> SourceReport:
        """PDF local (`path`) ou remoto (`url`) → extração paginada → chunks."""
        doc_id = src.get("id") or f"pdf::{_slug(src.get('source_title', ''))}"
        base = self._base_meta(src)
        path = self._resolve_pdf_path(src, download=download)
        if not path or not path.exists():
            log.info("pdf_unavailable_reference_only", doc_id=doc_id, url=base["url"])
            return self.ingest_reference_card({**src, "note": src.get("note", "")
                                               + " (PDF indisponível — só citação)"})
        pages = extract_pages(path)
        # Extração falhou (não é PDF, PDF corrompido ou digitalizado) → cai para citação,
        # em vez de indexar uma nota de erro como se fosse conhecimento.
        joined = " ".join(t for _, t in pages).strip()
        if _extraction_failed(joined):
            log.info("pdf_extract_failed_reference_only", doc_id=doc_id, url=base["url"])
            return self.ingest_reference_card({**src, "note": src.get("note", "")
                                               + " (PDF ilegível — só citação)"})
        chunks = chunk_pages(pages)
        base["pages"] = len(pages)
        n = self._index_chunks(doc_id, chunks, base)
        log.info("pdf_ingested", doc_id=doc_id, pages=len(pages), chunks=n)
        return SourceReport(doc_id, base["source"], "full_text", chunks=n,
                            note=f"{len(pages)} páginas")

    def ingest_web(self, src: dict[str, Any]) -> SourceReport:
        """Página HTML (`url`) → texto limpo → chunks. Só quando online."""
        doc_id = src.get("id") or f"web::{_slug(src.get('source_title', ''))}"
        base = self._base_meta(src)
        try:
            raw, ctype = fetch(base["url"])
        except Exception as exc:  # noqa: BLE001
            log.info("web_unavailable_reference_only", doc_id=doc_id, reason=repr(exc))
            return self.ingest_reference_card(src)
        text = (raw.decode("utf-8", "ignore") if "html" in ctype or "text" in ctype
                else "")
        text = html_to_text(text) if text else ""
        if not text.strip():
            return self.ingest_reference_card(src)
        from factory.ingest.chunk import Chunk  # noqa: PLC0415
        chunks = [Chunk(text=t, index=i) for i, t in enumerate(chunk_text(text))]
        n = self._index_chunks(doc_id, chunks, base)
        return SourceReport(doc_id, base["source"], "full_text", chunks=n)

    # ---- despacho ----------------------------------------------------------------- #
    def ingest_source(self, src: dict[str, Any], *, allow_network: bool = True) -> SourceReport:
        stype = (src.get("type") or "ref").lower()
        policy = (src.get("ingestion") or "reference_only").lower()
        if stype == "corpus":
            return self.ingest_corpus_record(src)
        if policy != "full_text":
            return self.ingest_reference_card(src)
        if stype == "pdf":
            return self.ingest_pdf(src, download=allow_network)
        if stype == "web" and allow_network:
            return self.ingest_web(src)
        return self.ingest_reference_card(src)

    def ingest_manifest(self, sources: list[dict[str, Any]], *,
                        allow_network: bool = True) -> IngestResult:
        res = IngestResult(collection=self.collection)
        for src in sources:
            rep = self.ingest_source(src, allow_network=allow_network)
            res.reports.append(rep)
            res.documents += 1
            res.chunks += rep.chunks
        log.info("manifest_ingested", collection=self.collection,
                 documents=res.documents, chunks=res.chunks)
        return res

    # ---- utilidades --------------------------------------------------------------- #
    def _resolve_pdf_path(self, src: dict[str, Any], *, download: bool) -> Path | None:
        if src.get("path"):
            p = Path(src["path"])
            if not p.is_absolute():
                p = Path("data/knowledge/architecture") / p
            if p.exists():
                return p
        url = src.get("url", "")
        if not url.lower().endswith(".pdf") and "pdf" not in url.lower():
            return None
        cached = self.pdf_dir / f"{src.get('id') or _slug(src.get('source_title',''))}.pdf"
        if cached.exists():
            return cached
        if not download:
            return None
        try:
            data, _ = fetch(url)
            self.pdf_dir.mkdir(parents=True, exist_ok=True)
            cached.write_bytes(data)
            log.info("pdf_downloaded", url=url, bytes=len(data), path=str(cached))
            return cached
        except Exception as exc:  # noqa: BLE001
            log.info("pdf_download_failed", url=url, reason=repr(exc))
            return None
