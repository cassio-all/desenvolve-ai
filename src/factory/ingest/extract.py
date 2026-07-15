"""Extração de texto de anexos do Portal de Submissão.

Suporta business cases e especificações em `.txt/.md`, `.docx`, `.pptx`, `.pdf`.
Imagens, áudios e vídeos são classificados como referências (não extraídos aqui).
Todas as dependências são carregadas de forma preguiçosa e com fallback gracioso — se
o parser não estiver instalado, retorna uma nota em vez de falhar.
"""

from __future__ import annotations

import zipfile
from pathlib import Path

from factory.observability.logging import get_logger

log = get_logger("ingest")

_TEXT = {".txt", ".md", ".markdown", ".rst", ".csv", ".json", ".yaml", ".yml"}
# Código-fonte e formatos textuais tratados como texto extraível (ex.: anexos de contexto).
_CODE = {
    ".py", ".js", ".jsx", ".ts", ".tsx", ".mjs", ".cjs", ".java", ".kt", ".go", ".rs",
    ".rb", ".php", ".c", ".h", ".cc", ".cpp", ".hpp", ".cs", ".swift", ".scala", ".sh",
    ".bash", ".zsh", ".ps1", ".sql", ".html", ".htm", ".css", ".scss", ".sass", ".less",
    ".vue", ".svelte", ".xml", ".toml", ".ini", ".cfg", ".conf", ".env-example", ".tf",
    ".tfvars", ".dockerfile", ".gradle", ".proto", ".graphql", ".gql", ".r", ".m", ".pl",
    ".lua", ".dart", ".ipynb", ".tsv", ".log", ".text", ".properties",
}
_IMAGE = {".png", ".jpg", ".jpeg", ".gif", ".webp", ".svg", ".bmp", ".tiff"}
_AUDIO = {".mp3", ".wav", ".m4a", ".ogg", ".flac"}
_VIDEO = {".mp4", ".mov", ".avi", ".webm", ".mkv"}

# Limites de segurança para extração de .zip (path traversal / zip bomb).
ZIP_MAX_FILES = 2000
ZIP_MAX_TOTAL_BYTES = 200 * 1024 * 1024  # 200 MB descomprimidos
_ZIP_CHUNK = 1024 * 1024


class UnsafeArchiveError(Exception):
    """Arquivo .zip recusado por limite de segurança (path traversal, zip bomb ou excesso)."""


def _is_textual(ext: str) -> bool:
    return ext in _TEXT or ext in _CODE


def classify_file(filename: str) -> str:
    """Retorna 'document' | 'image' | 'audio' | 'video' | 'other'.

    Código-fonte e formatos textuais são classificados como 'document' (texto extraível).
    """
    ext = Path(filename).suffix.lower()
    if _is_textual(ext) or ext in {".docx", ".pptx", ".pdf", ".doc", ".ppt"}:
        return "document"
    if ext in _IMAGE:
        return "image"
    if ext in _AUDIO:
        return "audio"
    if ext in _VIDEO:
        return "video"
    return "other"


def extract_text(path: str | Path) -> str:
    """Extrai texto de um documento. Nunca levanta — retorna nota em caso de falha."""
    p = Path(path)
    ext = p.suffix.lower()
    try:
        if _is_textual(ext):
            return p.read_text("utf-8", errors="ignore")
        if ext == ".docx":
            return _from_docx(p)
        if ext == ".pptx":
            return _from_pptx(p)
        if ext == ".pdf":
            return _from_pdf(p)
    except Exception as exc:  # noqa: BLE001
        log.warning("extract_error", file=p.name, reason=repr(exc))
        return f"[{p.name}: não foi possível extrair texto ({exc})]"
    return f"[{p.name}: formato binário — anexado como referência]"


def safe_extract_zip(zip_path: str | Path, dest_dir: str | Path, *,
                     max_files: int = ZIP_MAX_FILES,
                     max_total_bytes: int = ZIP_MAX_TOTAL_BYTES) -> list[Path]:
    """Extrai um `.zip` de forma segura e devolve a lista de arquivos extraídos.

    Protege contra **path traversal** (entradas fora de `dest_dir`, incluindo caminhos
    absolutos e `../`) e contra **zip bomb** (limite de quantidade de arquivos e de bytes
    descomprimidos, este contado durante a escrita — robusto a cabeçalhos mentirosos).
    Levanta `UnsafeArchiveError` quando algum limite é violado.
    """
    dest = Path(dest_dir)
    dest.mkdir(parents=True, exist_ok=True)
    root = dest.resolve()
    extracted: list[Path] = []
    written = 0
    with zipfile.ZipFile(zip_path) as zf:
        members = [i for i in zf.infolist() if not i.is_dir()]
        if len(members) > max_files:
            raise UnsafeArchiveError(
                f"zip com {len(members)} arquivos excede o limite de {max_files}")
        for info in members:
            target = (dest / info.filename).resolve()
            if target != root and root not in target.parents:
                raise UnsafeArchiveError(f"caminho inseguro no zip: {info.filename!r}")
            target.parent.mkdir(parents=True, exist_ok=True)
            with zf.open(info) as src, open(target, "wb") as out:
                while True:
                    chunk = src.read(_ZIP_CHUNK)
                    if not chunk:
                        break
                    written += len(chunk)
                    if written > max_total_bytes:
                        raise UnsafeArchiveError(
                            "zip excede o tamanho máximo descomprimido (possível zip bomb)")
                    out.write(chunk)
            extracted.append(target)
    return extracted


def extract_pages(path: str | Path) -> list[tuple[int, str]]:
    """Extrai texto **preservando a paginação** — ideal para chunking com citação de página.

    Retorna uma lista de `(numero_da_pagina, texto)` (1-indexado). Para formatos sem
    paginação (`.txt/.md/.docx/...`), devolve uma única "página" (`(1, texto)`). Nunca
    levanta — em caso de falha retorna `[(1, nota)]` — para não quebrar a ingestão em lote.
    """
    p = Path(path)
    ext = p.suffix.lower()
    try:
        if ext == ".pdf":
            return _pages_from_pdf(p)
        # Demais formatos: uma única página com o texto completo.
        return [(1, extract_text(p))]
    except Exception as exc:  # noqa: BLE001
        log.warning("extract_pages_error", file=p.name, reason=repr(exc))
        return [(1, f"[{p.name}: não foi possível extrair texto ({exc})]")]


def _pages_from_pdf(p: Path) -> list[tuple[int, str]]:
    from pypdf import PdfReader  # noqa: PLC0415

    reader = PdfReader(str(p))
    pages: list[tuple[int, str]] = []
    for i, page in enumerate(reader.pages, start=1):
        text = (page.extract_text() or "").strip()
        if text:
            pages.append((i, text))
    return pages or [(1, f"[{p.name}: PDF sem texto extraível — provável digitalização/imagem]")]


def _from_docx(p: Path) -> str:
    from docx import Document  # noqa: PLC0415

    doc = Document(str(p))
    return "\n".join(par.text for par in doc.paragraphs if par.text.strip())


def _from_pptx(p: Path) -> str:
    from pptx import Presentation  # noqa: PLC0415

    prs = Presentation(str(p))
    chunks: list[str] = []
    for slide in prs.slides:
        for shape in slide.shapes:
            if shape.has_text_frame:
                for para in shape.text_frame.paragraphs:
                    text = "".join(run.text for run in para.runs).strip()
                    if text:
                        chunks.append(text)
    return "\n".join(chunks)


def _from_pdf(p: Path) -> str:
    from pypdf import PdfReader  # noqa: PLC0415

    reader = PdfReader(str(p))
    return "\n".join((page.extract_text() or "") for page in reader.pages)
