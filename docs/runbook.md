# Runbook

## Subir tudo

Tudo em Docker (um comando) — infra + portal (frontend/backend):

```bash
cp .env.example .env
make up               # sobe TUDO; portal em http://localhost:8000
make logs             # acompanha o boot + seed do RAG (1º boot)
```

Dev local (API com `--reload`):

```bash
make install          # .venv + dependências
make up-infra         # só postgres + redis + chroma
make api              # portal local em http://localhost:8000
```

Abra `http://localhost:8000`, informe a **API Key** (valor de `FACTORY_API_KEY`) e submeta
um projeto na aba **Submissão**. Não rode `make api` junto com `make up` — o container já
serve a porta (use `make down` antes, ou `FACTORY_PORT=8001 make api`).

## Desligar tudo (shutdown limpo)

| Comando | O que faz |
|---|---|
| `Ctrl+C` no `make api` | Encerra a API com **shutdown limpo** (uvicorn drena as requisições/background tasks em voo; a API fecha as conexões Redis/Chroma). Não derruba a infra docker. |
| `make down` **ou** `make down-all` / `make stop` | Derruba o compose **e libera a `FACTORY_PORT`** (mata uvicorn/`make api` órfão). Idempotente. |
| `make free-port` | Só libera a porta (sem derrubar postgres/redis/chroma). |
| `make run` | Sobe a infra e roda a API **em foreground**; `Ctrl+C` encerra a API, derruba a infra e libera a porta. |

Comando canônico de **subir**: `make up` (docker, tudo) — ou `make up-infra && make api`
(dev local com --reload), ou `make run` (infra + API local em foreground).
Comando canônico de **fechar tudo**: `make down-all` (ou `Ctrl+C` no `make run`).

`make up` / `make api` / `make run` também liberam uvicorn local órfão na porta antes de subir — o aviso “porta 8000 ocupada” não deve voltar após um `down`.

- O estado já persistido no Postgres não é afetado pelo shutdown (cada escrita usa sua
  própria conexão com autocommit).
- As apps geradas (`/apps/<id>/`) são servidas pela API — sobem e descem junto com ela.
- Reiniciar depois com `make up && make api` funciona normalmente.

## Rodar pela linha de comando

```bash
make demo             # cria e executa um projeto de exemplo (Portal de Reembolsos)
```

## Modos de operação

| Cenário | O que acontece |
|---|---|
| Sem `make up` (só `make install`) | Store/Redis/Chroma caem para in-memory; pipeline roda. |
| Sem chaves de modelo (`FACTORY_OFFLINE=true`) | Provedor simulado; governança real. |
| Com chaves + infra | Fallback real entre provedores; memória persistente; RAG no Chroma. |

## Execução paralela por ondas (in-process)

O pipeline in-process (`run_project`) roda como uma **DAG de ondas** derivada das
dependências explícitas (`AgentSpec.reads`): agentes independentes executam em paralelo
(`03∥04`, `08∥09`) via `asyncio` + `to_thread`, com o estado consolidado ao fim de cada
onda. Não precisa de broker. Gates (Intake/PM/…) param a run; exceção de agente → `failed`
(nunca preso em `running`). Knobs de concorrência:

| Variável | Default | O quê |
|---|---|---|
| `FACTORY_MAX_PROJECTS_CONCURRENT` | 4 | projetos rodando ao mesmo tempo (backpressure) |
| `FACTORY_MAX_AGENTS_CONCURRENT` | 4 | agentes em paralelo por processo |
| `FACTORY_MAX_MODEL_CALLS_CONCURRENT` | 4 | chamadas de modelo simultâneas |

Guarda contra dupla execução do mesmo `project_id` (retorna `already_running`).

## Orquestração assíncrona distribuída (MSG-ORCH-001)

Por padrão a fábrica roda em **`FACTORY_ORCH_MODE=sync`**: a API executa o pipeline inline
(comportamento de sempre, regressão zero). No modo **`async`** (Redis Streams), a API **só
enfileira** e os processos `orchestrator` + `workers` executam os agentes em paralelo
(`03∥04`, `08∥09`).

**Docker (recomendado):** basta pôr `FACTORY_ORCH_MODE=async` no `.env` e `make up` — o
compose sobe `factory-api` + `factory-orchestrator` + `factory-workers` juntos:

```bash
echo "FACTORY_ORCH_MODE=async" >> .env    # (ou edite o valor existente)
make up                                    # api + orchestrator + workers + infra
make logs                                  # acompanha; docker logs factory-orchestrator / factory-workers
```

**Local (sem docker):**

```bash
export FACTORY_ORCH_MODE=async
make up-infra                              # Redis de pé (streams no DB 1)
python scripts/run_orchestrator.py &       # o ÚNICO que publica task.assigned
python scripts/run_agent_worker.py --all & # os 12 workers
make api
```

> ⚠️ No modo `async`, a API precisa do orchestrator + workers rodando; senão as submissões
> ficam enfileiradas sem processar. Com docker, `make up` já sobe os três.

- Broker fora do ar → a API cai para o modo **sync** automaticamente (não perde a submissão).
- Streams num **DB Redis dedicado** (`redis_streams_url`, default `redis://localhost:6379/1`)
  para não colidir com o cache short-term (DB 0).
- Segurança: só o Orchestrator publica `task.assigned`; workers só publicam
  `artifact.ready | task.failed | gate.blocked`. Mensagens levam só refs (nunca segredos).
- Estado da run vive no Postgres/Store (fonte da verdade); mensagens são só transporte.
- Encerrar workers/orchestrator: `FACTORY_ORCH_STOP=1` (ou Ctrl+C / SIGTERM).

## Troubleshooting

| Sintoma | Causa provável | Ação |
|---|---|---|
| `401` no portal | API Key errada | Ajuste `FACTORY_API_KEY` no `.env` = valor no portal. |
| `store_fallback_memory` no log | Postgres inacessível | `make up` e confira `POSTGRES_DSN`. |
| Projeto fica `blocked` | Intake pediu mais info | Veja `block_reason`; melhore o business case/navegação. |
| `needs_more_info` por natureza | Texto é artigo/PR ou case acadêmico, não um BC de produto (ADR-005) | Reescreva como proposta de produto (problema, personas, jornada ≥3 passos, escopo, aceite). Veja `intake-classification.json`. |
| Parou pedindo confirmação de domínio | Baixa confiança (entidades sem evidência / nav híbrida) | Confirme entidades + happy path no portal (`POST /confirm-domain`). |
| Badge âmbar "demonstração (não-fiel)" | Entrega `delivered_demo` (scaffold offline) | Esperado offline; para fidelidade rode online (`FACTORY_OFFLINE=false` + chave). |
| Reviewer reprova Go-Live | QA falhou ou deploy ausente | Veja o checklist no `review-report`. |
| `app_url` 404 | Front do app não gerado | Confirme que o agente 08 rodou (projeto não bloqueado). |

## Onde ficam as coisas

- Artefatos e app gerado: `data/projects/<id>/`
- Trilha de auditoria: tabela `audit_log` / `GET /api/projects/<id>/audit`
- Consumo/custos: tabela `token_usage` / `GET /api/finops`
