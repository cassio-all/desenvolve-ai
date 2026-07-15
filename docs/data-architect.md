# Agente 06 — Data Architect: conhecimento, ingestão e MCP

Aprimoramento do **arquiteto de dados/IA** da fábrica: base de conhecimento (RAG) de dados,
pipeline de ingestão (inclusive **PDF → ChromaDB**), servidor **MCP `data-knowledge`** e
consumo no pipeline. Espelha o do [Solution Architect](solution-architect.md) e reusa a mesma
infraestrutura de ingestão.

## Fontes e política de ingestão
Catálogo em `data/knowledge/data/sources_manifest.jsonl` (gerado por
`scripts/build_data_corpus.py`). Cada fonte declara `type` e `ingestion`:

| `ingestion` | O que acontece | Exemplos |
|---|---|---|
| `full_text` | Baixa/lê, extrai **página a página**, chunkeia e indexa | **NIST AI 100-1** (48p→112 chunks) e **survey de RAG** arXiv:2309.15217 (8p→32 chunks) |
| `reference_only` | Indexa só um **cartão de citação** | DDIA, DAMA DMBOK, data mesh, lakehouse, Spark/dbt/Airflow, Iceberg/Delta/Hudi, DataHub/OpenMetadata/OpenLineage, Chroma/Qdrant/Milvus, ISLR/ESL/MML/CS229, ... |

Total típico em `kb-06-data-architect`: **~197 chunks** (17 resumos curados + 2 PDFs full-text
+ 35 cartões de citação). Governança de licença: conteúdo proprietário nunca é copiado.

## Pipeline (reuso do agente 05)
`src/factory/ingest/`: `extract.py` (PDF paginado) → `chunk.py` (chunk + citação de página) →
`references.py` (`ReferenceIngestor`, coleções em whitelist — `kb-06-data-architect` incluída).

## Semeadura
```bash
make seed-data          # completo: baixa e ingere os PDFs full_text
make seed-data-offline  # sem rede: corpus curado + cartões de citação
```
No `make up`, `scripts/bootstrap_knowledge.py` semeia `kb-06-data-architect` no startup (só se
vazia).

## MCP `data-knowledge` (`scripts/mcp_data_knowledge_server.py`)
Wrapper fino sobre o builder genérico `src/factory/ingest/knowledge_server.py` (compartilhado
com `arch-knowledge`). Ferramentas: `data_search`, `data_sources`, `data_stats`,
`data_ingest_pdf`, `data_ingest_url`, `data_upsert`, `data_delete`. Governança: coleções
whitelisted, escrita write-gated (`allow_write=True`), respostas citáveis, logs sem texto
sensível. Wired em `.claude/mcps/06-data-architect.json` (junto de `arch-knowledge`).

## Consumo no pipeline (agente 06)
`_dataarch_builder` (`src/factory/orchestration/agents/registry.py`):
1. deriva consultas do business case + estilo da solução (05) + KPIs; adiciona consultas de
   RAG/MLOps quando o caso é de IA;
2. recupera de `kb-06-data-architect` (+ `kb-shared`) e cita;
3. preenche `governance`, `ml_ai_lifecycle`, `data_contracts`, `applied_frameworks` e
   `references`; registra um **ADR**;
4. materializa `app/backend/schema.sql` (DDL) e `app/docs/data-architecture.md` (contrato
   DAMA/data-mesh).

## Contexto instalado
Skill `factory-data-architect` (+9 referências do pack: blueprint, modeling, governance,
platform-review, rag, mlops, vector-db-ingestion, cloud-hybrid-edge, adr), 2 rules de dados/IA,
`specs/data-architecture/` e `templates/data-architecture/`.
