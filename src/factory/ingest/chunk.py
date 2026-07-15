"""Chunking de documentos para ingestão no ChromaDB.

Converte texto longo (ou texto paginado vindo de um PDF) em *chunks* de tamanho
adequado para embeddings, respeitando limites de parágrafo/sentença e mantendo
sobreposição (overlap) para não cortar contexto no meio de uma ideia.

Regra de governança (spec `mcp-vector-db-contract`): **todo chunk preserva a referência
ao documento original** — aqui, através de `page_start`/`page_end` e do índice do chunk.
"""

from __future__ import annotations

import re
from dataclasses import dataclass, field

# Alvos default: ~1200 caracteres por chunk (~300 tokens) com 150 de sobreposição.
DEFAULT_MAX_CHARS = 1200
DEFAULT_OVERLAP = 150
_MIN_CHUNK_CHARS = 60  # descarta fragmentos triviais (cabeçalhos soltos, números de página)

_PARA_SPLIT = re.compile(r"\n\s*\n")
_SENT_SPLIT = re.compile(r"(?<=[.!?…])\s+")
_WS = re.compile(r"[ \t ]+")


@dataclass
class Chunk:
    """Um pedaço indexável, com rastreabilidade até a página de origem."""

    text: str
    index: int                      # posição do chunk no documento (0-indexado)
    page_start: int = 1
    page_end: int = 1
    meta: dict = field(default_factory=dict)


def _normalize(text: str) -> str:
    """Colapsa espaços e remove hifenização de quebra de linha comum em PDFs."""
    text = text.replace("\r\n", "\n").replace("\r", "\n")
    text = re.sub(r"(\w)-\n(\w)", r"\1\2", text)   # "arqui-\ntetura" -> "arquitetura"
    text = re.sub(r"[ \t]*\n[ \t]*", "\n", text)
    return _WS.sub(" ", text).strip()


def _split_units(text: str) -> list[str]:
    """Quebra em unidades atômicas: parágrafos e, se longos demais, sentenças."""
    units: list[str] = []
    for para in _PARA_SPLIT.split(text):
        para = para.strip()
        if not para:
            continue
        if len(para) <= DEFAULT_MAX_CHARS:
            units.append(para)
        else:
            units.extend(s.strip() for s in _SENT_SPLIT.split(para) if s.strip())
    return units


def chunk_text(text: str, *, max_chars: int = DEFAULT_MAX_CHARS,
               overlap: int = DEFAULT_OVERLAP) -> list[str]:
    """Divide um texto em chunks coesos, com sobreposição controlada."""
    text = _normalize(text)
    if not text:
        return []
    if len(text) <= max_chars:
        return [text]

    chunks: list[str] = []
    buf = ""
    for unit in _split_units(text):
        if len(unit) > max_chars:
            # Unidade gigante (sem pontuação): fatia por janela deslizante.
            if buf:
                chunks.append(buf)
                buf = ""
            for i in range(0, len(unit), max_chars - overlap):
                chunks.append(unit[i:i + max_chars])
            continue
        if not buf:
            buf = unit
        elif len(buf) + 1 + len(unit) <= max_chars:
            buf = f"{buf} {unit}"
        else:
            chunks.append(buf)
            tail = buf[-overlap:] if overlap else ""
            buf = f"{tail} {unit}".strip() if tail else unit
    if buf:
        chunks.append(buf)
    return [c.strip() for c in chunks if len(c.strip()) >= _MIN_CHUNK_CHARS]


def chunk_pages(pages: list[tuple[int, str]], *, max_chars: int = DEFAULT_MAX_CHARS,
                overlap: int = DEFAULT_OVERLAP) -> list[Chunk]:
    """Chunk de texto paginado (ex.: PDF), preservando a página de origem de cada chunk.

    Concatena as páginas mantendo um mapa de offset→página, chunkeia o texto contínuo e,
    para cada chunk, calcula `page_start`/`page_end` a partir de onde ele começa e termina.
    """
    joined = ""
    offsets: list[tuple[int, int]] = []  # (offset_inicial_no_texto, numero_pagina)
    for page_no, raw in pages:
        norm = _normalize(raw)
        if not norm:
            continue
        offsets.append((len(joined), page_no))
        joined += norm + "\n\n"

    if not joined.strip():
        return []

    def page_at(offset: int) -> int:
        page = offsets[0][1] if offsets else 1
        for start, no in offsets:
            if start <= offset:
                page = no
            else:
                break
        return page

    result: list[Chunk] = []
    cursor = 0
    for i, piece in enumerate(chunk_text(joined, max_chars=max_chars, overlap=overlap)):
        # Localiza o chunk no texto contínuo para mapear a página (busca à frente do cursor).
        loc = joined.find(piece[:40], cursor)
        if loc < 0:
            loc = joined.find(piece[:40])
        if loc < 0:
            loc = cursor
        start_page = page_at(loc)
        end_page = page_at(loc + len(piece))
        cursor = max(cursor, loc + 1)
        result.append(Chunk(text=piece, index=i,
                            page_start=start_page, page_end=max(start_page, end_page)))
    return result
