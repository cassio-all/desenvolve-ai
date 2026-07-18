# Fábrica de Software com Agentes (agente_cv)

Plataforma de **fábrica de software autônoma**: recebe um _business case_, esboços de
interface, especificações de navegação, restrições e informações de dados, e conduz o
desenvolvimento ponta-a-ponta através de **12 agentes especialistas** orquestrados por
**LangGraph**, com governança de custo/tokens, roteamento com _fallback_ entre modelos,
memória persistente por agente e entrega automatizada (URL da aplicação + código-fonte +
documentação).

Esta é a implementação **local/open-source** da arquitetura de referência Azure do diagrama.
O mapeamento Azure ⇄ local está em [`docs/architecture.md`](docs/architecture.md).

## Mapa da arquitetura

| Camada (diagrama) | Serviço Azure | Implementação local |
|---|---|---|
| Portal de Submissão / Consumo | ServiceNow / App Service | `frontend/` (HTML/JS servido pela API) |
| API Management | Azure API Management | FastAPI + middleware (`src/factory/api/`) |
| Orquestrador de Agentes | Container Apps / AKS | LangGraph (`src/factory/orchestration/`) |
| Fila de Eventos | Azure Service Bus | Fila assíncrona in-process / Redis Streams |
| Roteamento & Fallback | Gateway de Modelos | `src/factory/orchestration/router.py` |
| Memória Long/Short | PostgreSQL / Azure Redis | Postgres + Redis (`infra/docker-compose.yml`) |
| RAG / Vector DB | Azure AI Search | ChromaDB (`src/factory/memory/vector.py`) |
| FinOps / Custo por Token | Cost Management | `src/factory/governance/finops.py` |
| Observabilidade | App Insights / Monitor | `src/factory/observability/` |
| Logs & Auditoria | Log Analytics | `governance/audit.py` (trilha imutável) |
| CI/CD | GitHub Actions | `.github/workflows/` |
| Segurança & Identidade | EntraID / Key Vault | Auth local (usuários + sessão, `api/auth.py`) + `X-API-Key` p/ máquina — ADR-004 |

## Estrutura do repositório

```
.claude/
  agents/      12 definições de agentes (01..12)
  skills/      skills reutilizáveis invocáveis pelos agentes
  mcps/        configuração de servidores MCP por agente
  commands/    slash-commands da fábrica
  hooks/       hooks de governança
src/factory/
  api/           FastAPI: submissões, acompanhamento, consumo (API Management)
  orchestration/ LangGraph: grafo, estado, 12 nós de agente, router, políticas
  governance/    FinOps (tokens/orçamento), auditoria, políticas de roteamento
  memory/        Postgres (long-term), Redis (short-term), Chroma (RAG)
  observability/ logging estruturado + tracing + métricas
  models/        schemas Pydantic (contratos internos)
frontend/        portal de submissão + consumo
infra/           docker-compose (postgres, redis, chroma), Dockerfiles, init SQL
specs/           templates de especificação (business case, navegação, dados, API)
docs/            arquitetura, roteamento/fallback, governança, runbook
scripts/         bootstrap, run, seed
tests/           testes unitários e de integração
data/            uploads e artefatos gerados por projeto
```

## Os 12 agentes

| # | Agente | Papel | Conversa com |
|---|--------|-------|--------------|
| 01 | Intake | Valida valor do business case e clareza de navegação/UX | 02 |
| 02 | Project Manager | Gerencia/cria skills necessárias; coordena o pipeline | 01, todos |
| 03 | UX/UI | Jornada do usuário, interações de interface | 01, 02 |
| 04 | Business Analyst | Jornada, JTBD, pain points, regras de negócio | 01, 02 |
| 05 | Solution Architect | Arquitetura corporativa (processos, dados, apps, stack) | 02, 03, 04 |
| 06 | Data Architect | Arquitetura de dados, ETL, modelagem, disponibilização | 02, 03, 04, 05 |
| 07 | API Designer | Contratos de API front⇄back | 03, 05, 06 |
| 08 | Front-end Dev | Constrói o front-end da aplicação | 03, 05, 06 |
| 09 | Back-end Dev | Constrói o back-end da aplicação | 02, 05, 06 |
| 10 | QA/Tester | Testa toda a aplicação | 03, 05, 06, 09 (todos) |
| 11 | DevSecOps | CI/CD e deploy; publica link local | todos |
| 12 | Reviewer | Revisa tudo e decide o Go-Live | todos |

Cada agente tem **memória própria** (namespace Postgres + cache Redis + coleção Chroma)
e **MCP individual** — ver [`.claude/mcps/`](.claude/mcps/).

## Comandos rápidos

```bash
make up        # sobe TUDO (infra + frontend/backend); popula o RAG em background no 1º boot
make up-infra  # sobe só a infra (postgres + redis + chroma) — API roda local via 'make api'
make install   # instala dependências Python no .venv
make api       # sobe a API FastAPI + portal em http://localhost:8000 (exige 'make up-infra')
make demo      # roda um projeto de exemplo pelo pipeline dos 12 agentes
make test      # roda os testes
make down      # derruba infra + backend (docker compose down)
```

## Convenções

- **Python 3.11**, tipado (Pydantic v2), assíncrono onde faz sentido.
- Todo agente **nunca chama um provedor de modelo diretamente** — sempre via
  `orchestration/router.py`, que aplica política de roteamento + fallback + contabiliza tokens.
- Toda ação de agente gera um evento de **auditoria** (`governance/audit.py`).
- Nenhum segredo no código — usar `.env` (ver `.env.example`).
- Artefatos de cada projeto ficam em `data/projects/<project_id>/`.
