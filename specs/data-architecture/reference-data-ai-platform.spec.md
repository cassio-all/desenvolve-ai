# Spec: Reference Data and AI Platform Architecture

## 1. Logical layers

```text
Sources
  -> Ingestion Layer
  -> Raw/Bronze Zone
  -> Standardized/Silver Zone
  -> Curated/Gold Zone
  -> Semantic / Feature / Vector Layer
  -> Serving / Consumption Layer
  -> Observability / Governance / Security Planes
```

## 2. Core components

| Layer | Components |
|---|---|
| Sources | ERP, CRM, APIs, files, events, databases, SaaS, IoT, documents |
| Ingestion | CDC, batch ingestion, event streaming, file landing, API collectors |
| Storage | Object storage, warehouse, lakehouse tables, vector store, metadata store |
| Processing | Spark/Flink/dbt/Python/SQL/stream processors |
| Governance | Catalog, glossary, lineage, quality, policies, access requests |
| ML | Feature store, experiment tracking, training, registry, serving, monitoring |
| GenAI | Parsing, chunking, embeddings, vector DB, prompts, RAG, evals, tracing |
| Agentic | Agents, tools, memory, MCP servers, approval workflow, audit |
| Serving | BI, APIs, reverse ETL, apps, notebooks, model endpoints, chat/agent UI |
| Operations | CI/CD, IaC, observability, incident management, FinOps |

## 3. Non-functional requirements

- Security by design.
- Privacy by design.
- Observability by default.
- Data contracts and schema evolution.
- Versioning of code, data, models, prompts and agents.
- Environment separation.
- Automated tests and quality gates.
- Cost visibility and quotas.
