#!/usr/bin/env python3
"""Servidor MCP `frontend-knowledge` — base de conhecimento de **front-end** (agente 08).

Wrapper fino sobre `factory.ingest.knowledge_server.build_knowledge_server`. Expõe as
ferramentas `frontend_search / frontend_sources / frontend_stats / frontend_ingest_pdf /
frontend_ingest_url / frontend_upsert / frontend_delete` sobre a coleção `kb-08-frontend-dev`
(+ `kb-shared`).

Cobre: fundamentos JS/TS (Eloquent JS, You Don't Know JS), Clean Code, padrões de UI
(Learning Patterns/patterns.dev), design systems (shadcn, Radix, Tailwind, Carbon, GOV.UK),
Atomic Design, UX/usabilidade (Laws of UX, Don't Make Me Think, Refactoring UI, GoodUI),
acessibilidade (MDN/WCAG), performance (Core Web Vitals), animação (Motion, GSAP), 3D web
(Three.js, React Three Fiber), testing (Testing Library, Playwright) e desktop (Tauri).

Contrato e governança: `specs/frontend/mcp-vector-db-contract.spec.md`.
Requer o pacote `mcp`. Sem ele, o servidor explica como instalá-lo.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

DEFAULT_COLLECTION = "kb-08-frontend-dev"
KNOWLEDGE_DIR = ROOT / "data" / "knowledge" / "frontend"
READABLE = ("kb-08-frontend-dev", "kb-07-api-designer", "kb-shared")
WRITABLE = ("kb-08-frontend-dev", "kb-frontend")


def build_server(collection: str = DEFAULT_COLLECTION):
    from factory.ingest.knowledge_server import build_knowledge_server

    return build_knowledge_server(
        name="frontend-knowledge", collection=collection, knowledge_dir=KNOWLEDGE_DIR,
        tool_prefix="frontend", readable=READABLE, writable=WRITABLE)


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
