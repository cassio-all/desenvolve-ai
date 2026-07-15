#!/usr/bin/env python3
"""Semeia a base de conhecimento compartilhada (RAG / kb-shared).

Equivalente local ao Pipeline de Ingestão + Fontes de Dados do diagrama: indexa
documentos técnicos, templates de arquitetura, padrões de código e políticas (a partir de
`specs/` e `docs/`) na coleção `kb-shared` do ChromaDB, disponível a todos os agentes.
"""

from __future__ import annotations

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))

from factory.memory.vector import VectorMemory  # noqa: E402

ROOT = Path(__file__).resolve().parents[1]
SOURCES = ["specs", "docs"]


def main() -> None:
    vec = VectorMemory()
    shared = VectorMemory.collection_for(None)
    n = 0
    for src in SOURCES:
        for path in (ROOT / src).rglob("*.md"):
            text = path.read_text("utf-8", errors="ignore")
            if not text.strip():
                continue
            vec.index(shared, doc_id=str(path.relative_to(ROOT)), text=text,
                      meta={"source": src, "path": str(path.relative_to(ROOT))})
            n += 1
    print(f"Indexados {n} documentos em '{shared}'.")


if __name__ == "__main__":
    main()
