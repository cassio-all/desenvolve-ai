# Governança, FinOps e Auditoria

## FinOps (Custo por Token)

`governance/finops.py` implementa o controle de custo do diagrama (FINOPS):

- **Orçamentos**: diário, mensal e por projeto (`.env`: `FINOPS_*_BUDGET_USD`).
- **Guarda pré-chamada**: `can_spend(project_id, estimativa)` — o router só usa um modelo
  se a estimativa couber em **todos** os limites; caso contrário, cai para o próximo.
- **Registro pós-chamada**: `record()` grava tokens in/out e custo em `token_usage`.
- **Alertas**: ao atingir `FINOPS_ALERT_THRESHOLD` (padrão 80%) do orçamento diário.
- **Dashboards**: `GET /api/finops` e a aba FinOps do portal (custo hoje/mês, % do orçamento).

Preços por modelo ficam em `MODEL_CATALOG` (USD por 1K tokens). Ajuste conforme contrato.

## Logs & Auditoria

`governance/audit.py` grava, de forma **append-only** (tabela `audit_log`), cada evento:

| Campo | Exemplo |
|---|---|
| `event` | `model_call`, `budget_block`, `model_unavailable`, `project_submitted` |
| `agent_id` / `project_id` | `05-solution-architect` / `prj-abc123` |
| `model` / `provider` | `claude-opus-4-8` / `anthropic` |
| `tokens_in` / `tokens_out` / `cost_usd` | 1500 / 900 / 0.0855 |
| `latency_ms` / `status` | 2100 / `ok`\|`fallback`\|`error`\|`blocked` |

Isto cobre os itens do quadro "LOGS e AUDITORIA": inputs, documentos, respostas, modelo
utilizado, tokens e custo, tempo e status. A trilha é exibida por projeto no portal e via
`GET /api/projects/<id>/audit`.

## Observabilidade

`observability/logging.py` (structlog, JSON) + `observability/tracing.py` (spans com
latência/status) — equivalentes locais de Application Insights / distributed tracing.

## Segurança & Identidade

- Autenticação por API key na camada de API Management (`api/deps.py`).
- Segredos apenas em `.env` (nunca versionado); `settings.json` nega leitura de `.env`/`*.pem`.
- Em produção, mapear para EntraID/Key Vault (ver `architecture.md`).
