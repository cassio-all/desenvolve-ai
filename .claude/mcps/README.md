# MCP por agente

Cada um dos 12 agentes tem um **arquivo de configuração MCP individual**
(`<agent-id>.json`), que declara os servidores MCP aos quais aquele agente tem acesso.

| Servidor | Papel |
|---|---|
| `filesystem` | Ler/escrever artefatos do projeto em `data/`. |
| `git` | Versionamento local (arquitetura, contratos, código). |
| `github` | Repositórios remotos (agentes de engenharia e entrega). |
| `postgres` | Inspeção de schema/dados (arquiteto de dados e back-end). |
| `factory-memory` | **Servidor local** que expõe a memória do agente (Postgres/Redis) e a base de conhecimento **ChromaDB** (RAG) para expansão de conteúdo. |
| `arch-knowledge` | **Servidor local** que expõe a base de conhecimento de **arquitetura** (coleção `kb-05-solution-architect`): busca semântica **citável** (`arch_search`), catálogo de fontes (`arch_sources`) e ingestão write-gated de PDFs/URLs (`arch_ingest_pdf`/`arch_ingest_url`) — Well-Architected, TOGAF, C4, arc42, SRE, MLOps, NIST, clouds, mobile, segurança. Usado pelos agentes **05** (solução), **06** (dados) e **12** (reviewer/ARB). Implementação: [`scripts/mcp_arch_knowledge_server.py`](../../scripts/mcp_arch_knowledge_server.py). |
| `data-knowledge` | **Servidor local** que expõe a base de conhecimento de **dados/IA** (coleção `kb-06-data-architect`): busca citável (`data_search`), catálogo (`data_sources`) e ingestão write-gated (`data_ingest_pdf`/`data_ingest_url`) — DDIA, DAMA DMBOK, Data Mesh, Lakehouse, table formats, qualidade/linhagem, RAG, vector DBs, MLOps, NIST AI RMF. Usado pelo agente **06**. Implementação: [`scripts/mcp_data_knowledge_server.py`](../../scripts/mcp_data_knowledge_server.py). |
| `api-knowledge` | **Servidor local** que expõe a base de conhecimento de **design de API** (coleção `kb-07-api-designer`): busca citável (`api_search`), catálogo (`api_sources`) e ingestão write-gated (`api_ingest_pdf`/`api_ingest_url`) — REST guidelines (Google AIP/Microsoft/Zalando), RFC 9110 (HTTP), RFC 9457 (problem+json), OpenAPI, OAuth 2.1, OWASP API Security, AsyncAPI, tooling e APIs de referência. Usado pelo agente **07**. Implementação: [`scripts/mcp_api_knowledge_server.py`](../../scripts/mcp_api_knowledge_server.py). |
| `frontend-knowledge` | **Servidor local** que expõe a base de conhecimento de **front-end** (coleção `kb-08-frontend-dev`): busca citável (`frontend_search`), catálogo (`frontend_sources`) e ingestão write-gated (`frontend_ingest_pdf`/`frontend_ingest_url`) — JS/TS (Eloquent JS, YDKJS), padrões de UI (patterns.dev), design systems (shadcn/Radix/Tailwind/Carbon/GOV.UK), Atomic Design, UX/a11y (Laws of UX, MDN/WCAG), performance (Core Web Vitals), animação (Motion/GSAP), 3D (Three.js/R3F) e testing. Usado pelo agente **08**. Implementação: [`scripts/mcp_frontend_knowledge_server.py`](../../scripts/mcp_frontend_knowledge_server.py). |
| `backend-knowledge` | **Servidor local** que expõe a base de conhecimento de **back-end** (coleção `kb-09-backend-dev`): busca citável (`backend_search`) com **leitura cruzada das bases 05/06/07/08**, catálogo (`backend_sources`) e ingestão write-gated (`backend_ingest_pdf`/`backend_ingest_url`) — Clean Architecture, DDD, DDIA, sistemas distribuídos (Raft/outbox/saga), resiliência, persistência, 12-Factor. Usado pelo agente **09**, que também recebe os MCPs `arch-knowledge`/`data-knowledge`/`api-knowledge`/`frontend-knowledge` para consultar diretamente as bases dos agentes 05/06/07/08. Implementação: [`scripts/mcp_backend_knowledge_server.py`](../../scripts/mcp_backend_knowledge_server.py). |
| `qa-knowledge` | **Servidor local** que expõe a base de conhecimento de **QA/testes** (coleção `kb-10-qa-tester`): busca citável (`qa_search`) com **leitura cruzada das bases 07/08/09** (o que o QA testa), catálogo (`qa_sources`) e ingestão write-gated (`qa_ingest_pdf`/`qa_ingest_url`) — ISTQB (CTFL/CTAL-TAE/CT-GenAI/STE), técnicas de teste, automação (pirâmide/gTAA), contrato de API, E2E, acessibilidade, performance, mobile e teste de IA/LLM (promptfoo). Usado pelo agente **10**. Implementação: [`scripts/mcp_qa_knowledge_server.py`](../../scripts/mcp_qa_knowledge_server.py). |
| `devsecops-knowledge` | **Servidor local** que expõe a base de conhecimento de **DevSecOps** (coleção `kb-11-devsecops`): busca citável (`devsecops_search`) com **leitura cruzada das bases 05/09**, catálogo (`devsecops_sources`) e ingestão write-gated (`devsecops_ingest_pdf`/`devsecops_ingest_url`) — NIST SSDF, DoD/NSA DevSecOps (CI/CD, K8s, cloud, IaC, zero trust, cATO), OWASP (Developer Guide/ASVS/WSTG/MAS), CycloneDX SBOM/CBOM/MBOM e tooling IaC/policy (checkov/tfsec/OPA/conftest). Usado pelo agente **11**. Implementação: [`scripts/mcp_devsecops_knowledge_server.py`](../../scripts/mcp_devsecops_knowledge_server.py). |
| `reviewer-knowledge` | **Servidor local** que expõe a base de conhecimento de **revisão/avaliação de agentes** (coleção `kb-12-reviewer`): busca citável (`reviewer_search`) com **leitura cruzada de TODAS as bases 05..11**, catálogo (`reviewer_sources`) e ingestão write-gated (`reviewer_ingest_pdf`/`reviewer_ingest_url`) — LLM-as-a-Judge (G-Eval/Prometheus), avaliação de agentes, eval-driven dev, NIST AI RMF (100-1/600-1), OWASP LLM/Agentic, benchmarks (AgentBench/SWE-bench/tau-bench), red-teaming (PyRIT/garak/AgentDojo) e observabilidade. Usado pelo agente **12**. Implementação: [`scripts/mcp_reviewer_knowledge_server.py`](../../scripts/mcp_reviewer_knowledge_server.py). Os oito usam o builder genérico [`src/factory/ingest/knowledge_server.py`](../../src/factory/ingest/knowledge_server.py). Contrato: [`specs/architecture/mcp-vector-db-contract.spec.md`](../../specs/architecture/mcp-vector-db-contract.spec.md). |

O servidor `factory-memory` é implementado em
[`scripts/mcp_memory_server.py`](../../scripts/mcp_memory_server.py) e recebe `--agent <id>`,
de modo que cada agente opera sobre seu **próprio namespace de memória e sua própria coleção
Chroma** (`kb-<agent-id>`), além da coleção compartilhada `kb-shared`.

## Regenerar

```bash
python scripts/gen_mcps.py
```

## Usar no Claude Code

Aponte o Claude Code para o arquivo do agente desejado, por exemplo:

```bash
claude --mcp-config .claude/mcps/09-backend-dev.json
```

As variáveis `${GITHUB_TOKEN}` e `${POSTGRES_DSN}` são resolvidas a partir do `.env`.
