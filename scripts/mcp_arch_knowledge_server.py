#!/usr/bin/env python3
"""Servidor MCP `arch-knowledge` — base de conhecimento de **arquitetura** (agente 05).

Wrapper fino sobre `factory.ingest.knowledge_server.build_knowledge_server`. Expõe as
ferramentas `arch_search / arch_sources / arch_stats / arch_ingest_pdf / arch_ingest_url /
arch_upsert / arch_delete` sobre a coleção `kb-05-solution-architect` (+ `kb-shared`).

Contrato e governança: `specs/architecture/mcp-vector-db-contract.spec.md`.
Requer o pacote `mcp`. Sem ele, o servidor explica como instalá-lo.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

DEFAULT_COLLECTION = "kb-05-solution-architect"
KNOWLEDGE_DIR = ROOT / "data" / "knowledge" / "architecture"
READABLE = ("kb-05-solution-architect", "kb-shared")
WRITABLE = ("kb-05-solution-architect", "kb-architecture")


def build_server(collection: str = DEFAULT_COLLECTION):
    from factory.ingest.knowledge_server import build_knowledge_server

    return build_knowledge_server(
        name="arch-knowledge", collection=collection, knowledge_dir=KNOWLEDGE_DIR,
        tool_prefix="arch", readable=READABLE, writable=WRITABLE)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--collection", default=DEFAULT_COLLECTION)
    args = ap.parse_args()
    try:
        server = build_server(args.collection)
    except ModuleNotFoundError:
        print("Pacote 'mcp' não instalado. Rode: pip install mcp", file=sys.stderr)
        raise SystemExit(1)
    server.run()


if __name__ == "__main__":
    main()
