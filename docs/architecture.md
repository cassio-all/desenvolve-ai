# Arquitetura

Implementação local/open-source da arquitetura de referência Azure do diagrama.

## Camadas e mapeamento Azure ⇄ local

| # | Camada (diagrama) | Azure | Local (este repo) |
|---|---|---|---|
| 1 | Portal de Submissão | ServiceNow | `frontend/` (aba Submissão) + `POST /api/submissions` |
| 2 | Portal de Consumo | App Service | `frontend/` (aba Consumo) + `/apps/<id>/`, `/api/.../source`, `/docs` |
| 3 | Segurança & Identidade | EntraID / Key Vault | Auth local: usuários + sessão por token (`api/auth.py`, `api/deps.py`), hash de senha (`security/passwords.py`); `X-API-Key` p/ máquina — ver ADR-004 |
| 4 | API Management | Azure APIM | FastAPI + slowapi (`api/main.py`) |
| 5 | Orquestrador de Agentes | Container Apps / AKS | LangGraph (`orchestration/graph.py`) |
| 6 | Fila de Eventos | Service Bus | `BackgroundTasks` (sync) **ou Redis Streams** (`orchestration/messaging/`, MSG-ORCH-001) |
| 7 | Camada de Ferramentas (MCP) | — | `.claude/mcps/` + `scripts/mcp_memory_server.py` |
| 8 | Memória Long/Short | PostgreSQL / Redis | `memory/postgres.py`, `memory/redis_store.py` |
| 9 | RAG / Vector DB | Azure AI Search | ChromaDB (`memory/vector.py`) |
| 10 | Ingestão / ETL | Data Factory | `scripts/seed_knowledge.py` + agente 06 |
| 11 | Roteamento & Fallback | Gateway de Modelos | `orchestration/router.py` + `governance/policies.py` |
| 12 | Observabilidade | App Insights / Monitor | `observability/` (structlog + tracing) |
| 13 | FinOps | Cost Management | `governance/finops.py` |
| 14 | Logs & Auditoria | Log Analytics | `governance/audit.py` + tabela `audit_log` |
| 15 | CI/CD | GitHub Actions | `.github/workflows/` + agente 11 |
| 16 | Infra | Kubernetes/Front Door | `infra/docker-compose.yml` + `Dockerfile.api` |

## Fluxo de execução

```
Submissão ──▶ create_project() ──▶ run_project() [LangGraph]
   │                                     │
   │  cada nó de agente:                 ▼
   │   builder() → router.route() → grava artefatos → memória → auditoria
   │                     │
   │                     └── governança: policies + finops + fallback
   ▼
Portal de Consumo ◀── status delivered + app_url/source_url/docs_url
```

## Grafo dos agentes

```
01 Intake ─(aprovado)─▶ 02 PM ▶ 03 UX ▶ 04 BA ▶ 05 Solução ▶ 06 Dados
   └(bloqueado)▶ END        ▶ 07 API ▶ 08 Front ▶ 09 Back ▶ 10 QA
                            ▶ 11 DevSecOps ▶ 12 Reviewer ─(go-live)▶ END
```

Ver [`agents.md`](agents.md) para os contratos de cada agente.
