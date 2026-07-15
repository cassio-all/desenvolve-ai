# Agente 07 — API Designer: conhecimento, ingestão e MCP

Aprimoramento do **API Designer** da fábrica: base de conhecimento (RAG) de design de API,
pipeline de ingestão (inclusive **PDF/RFC → ChromaDB**), servidor **MCP `api-knowledge`** e
consumo no pipeline. Reusa a mesma infraestrutura dos agentes [05](solution-architect.md) e
[06](data-architect.md).

## Fontes e política de ingestão
Catálogo em `data/knowledge/api/sources_manifest.jsonl` (gerado por
`scripts/build_api_corpus.py`):

| `ingestion` | O que acontece | Exemplos |
|---|---|---|
| `full_text` | Baixa/lê, extrai **página a página**, chunkeia e indexa | **RFC 9110** — HTTP Semantics (194p→488 chunks) e **RFC 9457** — Problem Details (16p→34 chunks). RFCs IETF de livre redistribuição. |
| `reference_only` | Indexa só um **cartão de citação** | Google AIP, Microsoft/Zalando/IBM/Heroku guidelines, OpenAPI, JSON Schema, OAuth 2.1, OWASP API Security, AsyncAPI, GraphQL, Spectral/Redocly/OpenAPI Generator, Stripe/GitHub/Twilio/Open Banking, Azure APIM. |

Total típico em `kb-07-api-designer`: **~567 chunks** (17 resumos curados + 2 RFCs full-text +
28 cartões de citação).

## MCP `api-knowledge` (`scripts/mcp_api_knowledge_server.py`)
Wrapper fino sobre o builder genérico `src/factory/ingest/knowledge_server.py` (compartilhado
com `arch-knowledge` e `data-knowledge`). Ferramentas: `api_search`, `api_sources`,
`api_stats`, `api_ingest_pdf`, `api_ingest_url`, `api_upsert`, `api_delete`. Governança:
coleções whitelisted, escrita write-gated, respostas citáveis. Wired em
`.claude/mcps/07-api-designer.json`.

## Semeadura
```bash
make seed-api          # completo: baixa e ingere os RFCs full_text
make seed-api-offline  # sem rede: corpus curado + cartões de citação
```
No `make up`, `scripts/bootstrap_knowledge.py` semeia `kb-07-api-designer` no startup (só se
vazia).

## Consumo no pipeline (agente 07)
`_api_builder` (`src/factory/orchestration/agents/registry.py`):
1. recupera de `kb-07-api-designer` (REST guidelines, RFC 9110/9457, OpenAPI, OAuth, OWASP);
2. gera um **OpenAPI 3.1** resource-oriented com erros **application/problem+json** (RFC 9457),
   paginação por cursor, `Idempotency-Key`, versão `/v1`, `securitySchemes` (Bearer/JWT + API
   key) e status codes corretos;
3. preenche `error_format`, `pagination`, `idempotency`, `versioning`, `auth`,
   `applied_frameworks`, `references` e um **ADR**;
4. materializa `app/backend/openapi.json` e `app/docs/api-design.md`.

## Contexto instalado
Skill `factory-api-designer` (+8 skills do pack como referências + 3 workflows), 3 rules de API
(`api-design-rules`, `api-naming-conventions`, `api-security-guardrails`), `specs/api-design/`
(10 specs incl. scorecard e OpenAPI contract) e `templates/api-design/` (OpenAPI/AsyncAPI/
problem-details/deprecation/resource-canvas + ruleset **Spectral** + exemplos).
