# Agente 09 — Back-end Dev: conhecimento, ingestão e MCP

Aprimoramento do **Back-end Dev expert** da fábrica: base de conhecimento (RAG) de back-end,
**acesso cruzado** às bases dos agentes 05/06/07/08, pipeline de ingestão (PDF → ChromaDB) e
consumo no pipeline. Reusa a infraestrutura dos agentes anteriores.

## Fontes e política de ingestão (governança de licença)
Catálogo em `data/knowledge/backend/sources_manifest.jsonl` (gerado por
`scripts/build_backend_corpus.py`):

| `ingestion` | O que acontece | Exemplos |
|---|---|---|
| `full_text` | Baixa/lê, extrai **página a página**, chunkeia e indexa | **Raft paper** (PDF aberto, 18p→97 chunks) e **The Twelve-Factor App** (web→4 chunks) |
| `reference_only` | Indexa só um **cartão de citação** | **Clean Code, Clean Architecture, Pragmatic Programmer, Code Complete, Refactoring, Working Effectively with Legacy Code, DDIA, DDD, Designing Distributed Systems** — livros com **copyright**, não copiamos o texto |

> **Decisão de copyright:** as URLs fornecidas são cópias de livros protegidos em repositórios
> de terceiros. Ingerir o texto integral seria reproduzir obra com copyright — por isso entram
> como cartão de citação, e o conhecimento vem dos **resumos autorais** do corpus. O texto
> integral só é ingerido de fontes de distribuição livre (Raft, 12-Factor).

Total típico em `kb-09-backend-dev`: **~130 chunks** (19 resumos curados + Raft/12-Factor +
10 cartões de citação). O `ReferenceIngestor` agora **cai para citação** quando um PDF é
ilegível/inválido (em vez de indexar uma nota de erro).

## Acesso cruzado (requisito do usuário)
O agente 09 tem acesso ao conhecimento dos agentes **05 (solução)**, **06 (dados)**,
**07 (API)** e **08 (front-end)** de duas formas:
1. **MCP:** recebe os servidores `arch-knowledge`, `data-knowledge`, `api-knowledge` e
   `frontend-knowledge` (além do seu `backend-knowledge`), podendo chamar `arch_search`,
   `data_search`, `api_search`, `frontend_search`.
2. **Leitura cruzada:** o `backend-knowledge` tem `READABLE` incluindo `kb-05/06/07/08`, e o
   `_backend_builder` faz `kb_search` em `kb-05` e `kb-06` no pipeline, citando essas fontes.

## MCP `backend-knowledge` (`scripts/mcp_backend_knowledge_server.py`)
Wrapper fino sobre o builder genérico compartilhado. Ferramentas `backend_*` (busca citável,
filtro por framework, ingestão write-gated). Wired em `.claude/mcps/09-backend-dev.json`.

## Semeadura
```bash
make seed-backend          # completo: ingere Raft (PDF) + 12-Factor (web); livros = citação
make seed-backend-offline  # sem rede: corpus curado + cartões de citação
```
No `make up`, `scripts/bootstrap_knowledge.py` semeia `kb-09-backend-dev` no startup (só se vazia).

## Consumo no pipeline (agente 09)
`_backend_builder` (`src/factory/orchestration/agents/registry.py`): recupera de `kb-09`, faz
**leitura cruzada** de `kb-05`/`kb-06`, preenche `layers`, `persistence`, `error_handling`,
`resilience`, `security`, `applied_frameworks` e `references`, registra um **ADR** e materializa
`app/backend/main.py` (FastAPI com handler **problem+json**) + `app/docs/backend-design.md`.

## Contexto instalado
Skill `factory-backend-dev` (+10 skills do pack como referências), 5 rules de back-end
(engineering, python, security, testing, collaboration), `specs/backend/` (templates de ADR/API/
evento/data-change/runbook/spec + HANDOFF_CONTRACT + QUALITY_GATES).
