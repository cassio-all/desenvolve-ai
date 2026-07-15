#!/usr/bin/env python3
"""Servidor MCP `api-knowledge` — base de conhecimento de **design de API** (agente 07).

Wrapper fino sobre `factory.ingest.knowledge_server.build_knowledge_server`. Expõe as
ferramentas `api_search / api_sources / api_stats / api_ingest_pdf / api_ingest_url /
api_upsert / api_delete` sobre a coleção `kb-07-api-designer` (+ `kb-shared`).

Cobre: guidelines de REST (Google AIP, Microsoft, Zalando, IBM, Heroku), semântica HTTP
(RFC 9110), Problem Details (RFC 9457), OpenAPI 3.x, JSON Schema, OAuth 2.1, AsyncAPI,
GraphQL, paginação/idempotência/versionamento, segurança (OWASP API Security), tooling
(Spectral, Redocly, OpenAPI Generator) e APIs de referência (Stripe, GitHub, Twilio,
Open Banking, Azure APIM).

Contrato e governança: `specs/api-design/mcp-vector-db-contract.spec.md`.
Requer o pacote `mcp`. Sem ele, o servidor explica como instalá-lo.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

DEFAULT_COLLECTION = "kb-07-api-designer"
KNOWLEDGE_DIR = ROOT / "data" / "knowledge" / "api"
READABLE = ("kb-07-api-designer", "kb-05-solution-architect", "kb-shared")
WRITABLE = ("kb-07-api-designer", "kb-api")


def build_server(collection: str = DEFAULT_COLLECTION):
    from factory.ingest.knowledge_server import build_knowledge_server

    return build_knowledge_server(
        name="api-knowledge", collection=collection, knowledge_dir=KNOWLEDGE_DIR,
        tool_prefix="api", readable=READABLE, writable=WRITABLE)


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
