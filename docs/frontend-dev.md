# Agente 08 — Front-end Dev: conhecimento, ingestão e MCP

Aprimoramento do **Front-end Dev** da fábrica: base de conhecimento (RAG) de front-end,
pipeline de ingestão (inclusive **PDF → ChromaDB**), servidor **MCP `frontend-knowledge`** e
consumo no pipeline. Reusa a infraestrutura dos agentes 05/06/07.

## Fontes e política de ingestão
Catálogo em `data/knowledge/frontend/sources_manifest.jsonl` (gerado por
`scripts/build_frontend_corpus.py`):

| `ingestion` | O que acontece | Exemplos |
|---|---|---|
| `full_text` | Baixa/lê, extrai **página a página**, chunkeia e indexa | **Eloquent JavaScript** (CC BY-NC, 434p→810 chunks) e **Learning Patterns / patterns.dev** (release livre, 433p→393 chunks) |
| `reference_only` | Indexa só um **cartão de citação** | Clean Code, You Don't Know JS, Refactoring UI, Don't Make Me Think, Atomic Design, Laws of UX, GoodUI, MDN, shadcn/Radix/Tailwind/Carbon/GOV.UK, Motion/GSAP, Three.js/R3F, Playwright/Testing Library, Tauri |

Total típico em `kb-08-frontend-dev`: **~1247 chunks** (17 resumos curados + 2 PDFs full-text +
26 cartões de citação). Governança de licença: Clean Code e proprietários entram só citados.

## MCP `frontend-knowledge` (`scripts/mcp_frontend_knowledge_server.py`)
Wrapper fino sobre o builder genérico `src/factory/ingest/knowledge_server.py` (compartilhado
com arch/data/api). Ferramentas `frontend_*` (busca citável, filtro por framework, ingestão
write-gated). Wired em `.claude/mcps/08-frontend-dev.json` (junto do `github` de design refs).

## Semeadura
```bash
make seed-frontend          # completo: baixa e ingere os PDFs full_text
make seed-frontend-offline  # sem rede: corpus curado + cartões de citação
```
No `make up`, `scripts/bootstrap_knowledge.py` semeia `kb-08-frontend-dev` no startup (só se
vazia).

## Consumo no pipeline (agente 08)
`_frontend_builder` (`src/factory/orchestration/agents/registry.py`): recupera de
`kb-08-frontend-dev`, preenche `component_taxonomy`, `accessibility`, `performance`, `motion`,
`api_integration`, `applied_frameworks` e `references`, registra um **ADR** e materializa
`app/frontend/index.html` (SPA premium self-contained) + `app/docs/frontend-design.md`.

## Contexto instalado
Skill `factory-frontend-dev` (+10 skills do pack + 4 workflows como referências), 6 rules de
front-end (accessibility, design-system, quality, performance, react-next-typescript,
security-privacy), `specs/frontend/` (arquitetura, design system, DoD, scorecard, templates de
componente/página, plano de testes, ux-review) e `templates/frontend/examples/`.
