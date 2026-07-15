#!/usr/bin/env python3
"""Servidor MCP `qa-knowledge` — base de conhecimento de **QA/testes** (agente 10).

Wrapper fino sobre `factory.ingest.knowledge_server.build_knowledge_server`. Expõe as
ferramentas `qa_search / qa_sources / qa_stats / qa_ingest_pdf / qa_ingest_url / qa_upsert /
qa_delete` sobre a coleção `kb-10-qa-tester`.

**Acesso cruzado (READABLE):** o QA testa a aplicação inteira, então lê as bases dos agentes
**07 (API)**, **08 (front-end)** e **09 (back-end)** — `qa_search` consulta o que vai testar.

Cobre: fundamentos ISTQB (CTFL), níveis e tipos de teste, técnicas de design de teste, teste
baseado em risco, arquitetura de automação (pirâmide), teste de contrato de API, E2E,
acessibilidade, performance/carga, mobile, teste de IA/LLM (CT-AI/GenAI), teste exploratório,
gestão de defeitos e release quality gate.

Contrato e governança: `specs/qa/mcp-vector-db-contract.spec.md`.
Requer o pacote `mcp`. Sem ele, o servidor explica como instalá-lo.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

DEFAULT_COLLECTION = "kb-10-qa-tester"
KNOWLEDGE_DIR = ROOT / "data" / "knowledge" / "qa"
# Leitura cruzada: QA (própria) + o que ela testa (API, front-end, back-end) + compartilhada.
READABLE = ("kb-10-qa-tester", "kb-07-api-designer", "kb-08-frontend-dev",
            "kb-09-backend-dev", "kb-shared")
WRITABLE = ("kb-10-qa-tester", "kb-qa")


def build_server(collection: str = DEFAULT_COLLECTION):
    from factory.ingest.knowledge_server import build_knowledge_server

    return build_knowledge_server(
        name="qa-knowledge", collection=collection, knowledge_dir=KNOWLEDGE_DIR,
        tool_prefix="qa", readable=READABLE, writable=WRITABLE)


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
