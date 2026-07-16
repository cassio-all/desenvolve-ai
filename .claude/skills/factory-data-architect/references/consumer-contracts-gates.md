# Contratos, gates, memória e MCP

## Contratos para agentes consumidores

| Destino | Artefato / conteúdo |
|---|---|
| Data Engineering | `data-engineering-handoff` |
| Data Science | `data-science-handoff` |
| ML Engineering | `ml-engineering-handoff` |
| GenAI/RAG | `rag-engineering-handoff` |
| Agentic AI | `agent-engineering-handoff` |
| Front-end | `frontend-data-view-model` — campos, tipos, semântica, classificação, freshness, filtros, agregações, previsões, explicações, estados |
| Back-end | `backend-persistence-contract` — agregados, entidades, constraints, transações, repositórios, consistência, auditoria, cache, migrações, eventos |
| API Designer | `data-api-requirements` — entidades, tipos, IDs, enums, paginação, filtros, temporalidade, compatibilidade, eventos, erros, segurança |
| Solution Architect | `solution-data-architecture-handoff` — componentes, capacidade, persistência, topologia, segurança, custos, riscos, decisões |
| QA | regras de qualidade; datasets de teste; reconciliação; testes de migração, lineage, modelos e RAG |
| DevSecOps | módulos; recursos; configs; secrets; políticas; ambientes; observabilidade; backup; DR; custos |

## Quality gates

### Gate 1 — Data Input Ready
Casos de uso; consumidores; fontes; owners; requisitos; classificação; volumes.

### Gate 2 — Data Modeling Ready
Domínios; conceitos; entidades; granularidade; temporalidade; regras.

### Gate 3 — Persistence Ready
Workloads; modelos; padrões de acesso; alternativas; decisão; ADR.

### Gate 4 — Pipeline Ready
Source-to-target; pipelines; qualidade; reprocessamento; lineage; SLAs.

### Gate 5 — Governance Ready
Ownership; catálogo; classificação; acesso; retenção; auditoria.

### Gate 6 — AI Data Ready (quando aplicável)
Datasets; features; labels; training; inference; avaliação; monitoramento; feedback.

### Gate 7 — Engineering Handoff Ready
Contratos; DDL; pipelines; custos; IaC; riscos; critérios de aceite.

## Saídas obrigatórias

`data-architecture-executive-summary`; `data-source-inventory`; `data-consumer-inventory`;
`data-domain-map`; `data-product-catalog`; `conceptual-data-model`; `logical-data-model`;
`physical-data-model`; `persistence-architecture`; `data-ingestion-architecture`;
`data-pipeline-specifications`; `source-to-target-mappings`; `unstructured-data-architecture`;
`dimensional-model`; `semantic-layer-spec`; `metrics-catalog`; `data-quality-spec`;
`metadata-lineage-architecture`; `data-security-architecture`; `data-contracts`;
`ml-data-architecture`; `deep-learning-data-architecture` (quando aplicável);
`rag-data-architecture` (quando aplicável); `agentic-data-architecture` (quando aplicável);
`data-migration-plan`; `data-observability-architecture`; `data-iac-blueprint`;
`data-platform-cost-model`; `schema.sql`; ADRs; contratos de handoff.

## Memória

### Long-term — Postgres
Namespace `06-data-architect`: inventários, modelos, pipelines, contratos, ADRs, custos,
handoffs, versões.

### Short-term — Redis
Hipóteses, mapeamentos STTM, cenários de persistência, validações pendentes.

### RAG — ChromaDB
`kb-06-data-architect` e coleções especializadas; `kb-shared`. Semeadura: `make seed-data`.

## MCP recomendado

`filesystem`; `git`; `factory-memory`; `data-knowledge`; `arch-knowledge`; `data-catalog`;
`schema-registry`; `database-introspection`; `data-profiler`; `sql-validator`;
`dbt-metadata`; `lineage-catalog`; `data-quality`; `model-registry-readonly`;
`feature-store-registry`; `vector-store-registry`; `cloud-pricing`; `iac-registry`;
`diagram-renderer`.
