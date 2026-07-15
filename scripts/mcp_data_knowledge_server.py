#!/usr/bin/env python3
"""Servidor MCP `data-knowledge` — base de conhecimento de **dados/IA** (agente 06).

Wrapper fino sobre `factory.ingest.knowledge_server.build_knowledge_server`. Expõe as
ferramentas `data_search / data_sources / data_stats / data_ingest_pdf / data_ingest_url /
data_upsert / data_delete` sobre a coleção `kb-06-data-architect` (+ `kb-shared`).

Cobre: data engineering (Spark, Airflow, dbt, Argo), lakehouse e table formats (Iceberg,
Delta, Hudi, lakeFS), qualidade e governança (Great Expectations, DataHub, OpenMetadata,
OpenLineage, DAMA DMBOK, data mesh), fundamentos de dados intensivos (Kleppmann),
modelagem (Kimball/Inmon), ML (ISLR/ESL/MML/cs229), RAG e vector DBs (Chroma, Qdrant,
Milvus, LlamaIndex, Haystack) e IA responsável (NIST AI RMF/100-1, MS RAI).

Contrato e governança: `specs/data-architecture/mcp-vector-db-contract.spec.md`.
Requer o pacote `mcp`. Sem ele, o servidor explica como instalá-lo.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

DEFAULT_COLLECTION = "kb-06-data-architect"
KNOWLEDGE_DIR = ROOT / "data" / "knowledge" / "data"
READABLE = ("kb-06-data-architect", "kb-05-solution-architect", "kb-shared")
WRITABLE = ("kb-06-data-architect", "kb-data")


def build_server(collection: str = DEFAULT_COLLECTION):
    from factory.ingest.knowledge_server import build_knowledge_server

    return build_knowledge_server(
        name="data-knowledge", collection=collection, knowledge_dir=KNOWLEDGE_DIR,
        tool_prefix="data", readable=READABLE, writable=WRITABLE)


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
