# Monitoramento (observabilidade de agentes)

A aba **Monitoramento** substitui a antiga **FinOps** e amplia o painel: além de orçamento e
custo, agrega **tokens**, **consumo por agente** e um **dashboard de observabilidade** com
escopo **Global** ou **por solução** (`project_id`) e janela temporal.

> `#finops` continua funcionando como **alias** de deep-link para `#monitoring`.

## Princípio: nada de número mágico

Cada métrica declara seu estado de coleta (badge na UI):

| Estado | Significado |
|---|---|
| `live` | calculada de dados reais já existentes (usage, audit, status de projetos) |
| `instrumented` | depende de telemetria adicionada nesta entrega (ver *Instrumentação*) |
| `planned` | ainda sem telemetria/labels — valor `null` + explicação, **nunca fake** |

## API

Todas as rotas exigem sessão (cookie `factory_session`) ou header `X-API-Key`.

| Rota | Descrição |
|---|---|
| `GET /api/monitoring/summary?scope=global\|project&project_id=&period=` | consumo + dashboard |
| `GET /api/monitoring/agents?scope=&project_id=&period=` | quebra por agente |
| `GET /api/monitoring/metrics?scope=&project_id=&period=&group=` | métricas do dashboard (filtra por grupo 1–10) |
| `GET /api/monitoring/catalog` | taxonomia completa (grupos 1–10) com status |
| `GET /api/finops` | **compat**: resumo FinOps clássico (custo hoje/mês + orçamento) |

- `scope=project` exige `project_id` (senão `400`).
- `period` ∈ `today \| 7d \| 30d \| all`. Filtra consumo e eventos por janela.
- Métricas de **status de projeto** (Task Success etc.) refletem a fotografia atual dos projetos
  no escopo; métricas de **custo/latência/evento** são filtradas pela janela.

## Definições operacionais (proxies documentados)

| # | Métrica | Fórmula / proxy | Status |
|---|---|---|---|
| 1 | Task Success Rate | `delivered ÷ (delivered + failed)` (delivered ⇒ `go_live=true`) | live |
| 2 | First-Pass Success Rate | entregues sem fallback de modelo, sem `model_error` e sem `project_resubmitted` ÷ entregues | live |
| 3 | Output Quality Score | média de `rubric_weighted_pct` do artefato `review-report` (agente 12) nos entregues — proxy até haver LLM-judge | instrumented |
| 4 | Groundedness / Hallucination | requer judge de factualidade/citações | **planned** |
| 5 | Tool Call Success Rate | proxy: recuperações RAG ok ÷ recuperações (`rag_retrieval`) | instrumented |
| 6 | Argument Accuracy | requer labels de argumentos de ferramenta | **planned** |
| 7 | Loop Rate | projetos com reentrada do mesmo agente em `stage_completed` ÷ projetos c/ estágios | instrumented |
| 8 | Retry / Fallback Rate | `model_call.status=fallback ÷ model_call` | live |
| 9 | End-to-End Latency p95 | p95 da soma de `latency_ms` por projeto (proxy ponta-a-ponta) | live |
| 10 | Error Rate | `(model_error + projetos failed) ÷ (model_call + model_error)` | live |
| 11 | Cost per Successful Task | custo total no escopo ÷ nº de entregues | live |
| 12 | Human Escalation Rate | projetos `awaiting_decision` ∪ com `complement_saved`/`user_decision` ÷ projetos | live |
| 13 | Policy Violation Rate | `budget_block ÷ (model_call + budget_block)` | live |
| 14 | User Acceptance Rate | `delivered ÷ total de projetos submetidos` no escopo | live |
| 15 | Regression Eval Pass Rate | sem suíte `specs/**/evals` | **planned** |
| + | Routing Accuracy | projetos cuja ordem de estágios é subsequência da sequência canônica ÷ projetos | instrumented |
| + | Handoff Success Rate | estágios `ok` ÷ estágios (proxy de handoff) | instrumented |
| + | Reviewer Precision / Recall | requer ground-truth de defeitos | **planned** |
| + | Coordination Overhead | tokens do agente 02 ÷ tokens totais (proxy) | instrumented |
| + | Duplicate Work Rate | execuções de estágio repetidas ÷ estágios | instrumented |

O **catálogo completo** (`GET /api/monitoring/catalog`) expõe a taxonomia dos 10 grupos do
produto; as métricas ainda sem coleta aparecem como `planned` — a estrutura nasce completa e a
telemetria evolui.

## Instrumentação adicionada nesta entrega (append-only)

Reaproveita a trilha de auditoria existente (`governance/audit.py`) — **sem infra nova**:

- **`stage_completed`** — em `orchestration/agents/base.py` (`make_node`): latência wall do nó,
  `status` (`ok`/`blocked`) e modelo. Habilita latência por agente, Loop, Handoff, trajetória.
- **`rag_retrieval`** — em `memory/agent_memory.py` (`retrieve`/`kb_search`): `collection`, `k`,
  `hits`, `empty`, `latency_ms`. Habilita o grupo 7 (retrieval) e o proxy de Tool Call.

## Fontes de dados

- `token_usage` (tokens/custo por projeto e agente) via `Store.usage_rows(project_id, since)`.
- `audit_log` (eventos `model_call`/`model_error`/`budget_block`/`stage_completed`/`rag_retrieval`
  /`complement_saved`/`user_decision`/`project_resubmitted`) via `Store.audit_rows(...)`.
- `projects` (status) e `artifacts` (rubrica do reviewer).

## Limitações honestas

- `planned` = **sem número** (não estimamos): Groundedness/Hallucination, Argument Accuracy,
  Reviewer Precision/Recall e Regression Eval dependem de judge/labels/evals ainda inexistentes.
- Vários indicadores `live`/`instrumented` são **proxies** operacionais (documentados acima), não
  medições diretas — adequados para decisão, evoluíveis com telemetria dedicada.
- A latência ponta-a-ponta usa a soma de `latency_ms` de `model_call` por projeto (não inclui
  filas/IO externos).
