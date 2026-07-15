#!/usr/bin/env python3
"""Servidor MCP `backend-knowledge` — base de conhecimento de **back-end** (agente 09).

Wrapper fino sobre `factory.ingest.knowledge_server.build_knowledge_server`. Expõe as
ferramentas `backend_search / backend_sources / backend_stats / backend_ingest_pdf /
backend_ingest_url / backend_upsert / backend_delete` sobre a coleção `kb-09-backend-dev`.

**Acesso cruzado (READABLE):** além da sua própria base, o back-end lê as bases dos agentes
**05 (arquitetura de solução)**, **06 (dados)**, **07 (API)** e **08 (front-end)** — ou seja,
`backend_search` consulta todas elas, para que a implementação respeite as decisões a montante.

Cobre: clean code/clean architecture, pragmatic programmer, code complete, refactoring, legacy
code, DDD, dados intensivos (DDIA), sistemas distribuídos, concorrência, transações/consistência,
mensageria/eventos (outbox, saga, idempotência), performance e observabilidade.

Contrato e governança: `specs/backend/mcp-vector-db-contract.spec.md`.
Requer o pacote `mcp`. Sem ele, o servidor explica como instalá-lo.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

DEFAULT_COLLECTION = "kb-09-backend-dev"
KNOWLEDGE_DIR = ROOT / "data" / "knowledge" / "backend"
# Leitura cruzada: back-end (própria) + solução + dados + API + front-end + compartilhada.
READABLE = ("kb-09-backend-dev", "kb-05-solution-architect", "kb-06-data-architect",
            "kb-07-api-designer", "kb-08-frontend-dev", "kb-shared")
WRITABLE = ("kb-09-backend-dev", "kb-backend")


def build_server(collection: str = DEFAULT_COLLECTION):
    from factory.ingest.knowledge_server import build_knowledge_server

    return build_knowledge_server(
        name="backend-knowledge", collection=collection, knowledge_dir=KNOWLEDGE_DIR,
        tool_prefix="backend", readable=READABLE, writable=WRITABLE)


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
