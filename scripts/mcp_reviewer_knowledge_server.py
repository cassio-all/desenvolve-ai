#!/usr/bin/env python3
"""Servidor MCP `reviewer-knowledge` — base de conhecimento de **revisão/avaliação de agentes**
(agente 12).

Wrapper fino sobre `factory.ingest.knowledge_server.build_knowledge_server`. Expõe as
ferramentas `reviewer_search / reviewer_sources / reviewer_stats / reviewer_ingest_pdf /
reviewer_ingest_url / reviewer_upsert / reviewer_delete` sobre a coleção `kb-12-reviewer`.

**Acesso cruzado total (READABLE):** o Reviewer revisa TODOS os agentes — lê as bases 05, 06,
07, 08, 09, 10 e 11 além da sua, para avaliar o trabalho de cada um com base na fonte.

Cobre: LLM-as-a-judge e rubricas (G-Eval, Prometheus), survey de avaliação de agentes,
eval-driven development, avaliação de RAG (Ragas), NIST AI RMF (100-1/600-1) e SSDF for GenAI
(800-218A), OWASP Top 10 para LLM/Agentic, red-teaming agêntico (PyRIT, garak, AgentDojo),
benchmarks de agentes (AgentBench, tau-bench, SWE-bench, WebArena/WorkArena, android_world),
padrões de agentes (Anthropic), observabilidade (Phoenix/LangSmith/TruLens) e MITRE ATLAS.

Contrato e governança: `specs/reviewer/mcp-vector-db-contract.spec.md`.
Requer o pacote `mcp`. Sem ele, o servidor explica como instalá-lo.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

DEFAULT_COLLECTION = "kb-12-reviewer"
KNOWLEDGE_DIR = ROOT / "data" / "knowledge" / "reviewer"
# Leitura cruzada TOTAL: o Reviewer lê a base de todos os agentes que ele revisa.
READABLE = ("kb-12-reviewer", "kb-05-solution-architect", "kb-06-data-architect",
            "kb-07-api-designer", "kb-08-frontend-dev", "kb-09-backend-dev",
            "kb-10-qa-tester", "kb-11-devsecops", "kb-shared")
WRITABLE = ("kb-12-reviewer", "kb-reviewer")


def build_server(collection: str = DEFAULT_COLLECTION):
    from factory.ingest.knowledge_server import build_knowledge_server

    return build_knowledge_server(
        name="reviewer-knowledge", collection=collection, knowledge_dir=KNOWLEDGE_DIR,
        tool_prefix="reviewer", readable=READABLE, writable=WRITABLE)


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
