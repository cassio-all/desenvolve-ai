# SPEC — Orquestração segura via mensageria local (Redis Streams)

**Status:** pronta para implementação via Claude Code  
**ID:** `MSG-ORCH-001`  
**Tipo:** orquestração + infraestrutura local  
**Prioridade:** alta (evolução do grafo linear)  
**Broker canônico:** Redis Streams (já em `infra/docker-compose.yml`)  
**Não fazer nesta tarefa:** Agent-to-agent “livre”; substituir Intake/gates de negócio; Script 01/02 de app gerada; NAV-OPT (pode coexistir).

---

## 1. Objetivo

Substituir (ou encapsular) a execução **estritamente linear** `01→12` por um modelo em que:

1. Agentes rodam como **workers** consumidores de mensagens.
2. A comunicação é **assíncrona** via **Redis Streams**.
3. A **ordem e o paralelismo** são decididos só pelo **orquestrador** (com plano do PM), nunca por agentes publicando tasks uns aos outros sem gate.
4. O sistema permanece **auditável, idempotente, com DLQ, limites FinOps e definição de pronto**.

**Princípio de segurança:** mensageria transporta *trabalho autorizado*; não autoriza trabalho novo.

---

## 2. Problema atual

| Hoje | Limite |
|------|--------|
| `graph.py` / `_run_sequential` — um agente por vez | Latência alta; 03∥04 impossível com segurança |
| Estado compartilhado no invoke LangGraph | Difícil escalar workers em processos separados |
| Diagrama Azure Service Bus | Local ainda não materializa fila durável para handoffs |
| Redis usado só como short-term memory | Capacidade ociosa para Streams + consumer groups |

---

## 3. Arquitetura-alvo (local)

```text
                    ┌─────────────────────────┐
  POST /submissions │  API FastAPI            │
                    │  enqueue project.start   │
                    └───────────┬─────────────┘
                                │ XADD
                                ▼
                    ┌─────────────────────────┐
                    │  Orchestrator worker    │  ← único que publica task.assigned
                    │  - lê deps / barriers   │
                    │  - aplica planos PM     │
                    │  - FinOps budget check  │
                    └───────────┬─────────────┘
                                │ XADD factory.agents.<id>.inbox
           ┌────────────────────┼────────────────────┐
           ▼                    ▼                    ▼
     Worker 03             Worker 04            Worker 0N
     (consumer group)      (consumer group)     ...
           │                    │
           │  ao terminar: XADD factory.orchestrator.events
           │               artifact.ready | task.failed | gate.blocked
           └────────────────────┴────────────────────┘
                                ▼
                    Orchestrator atualiza Store + libera próxima onda
                                ▼
                    (opcional) factory.dlq
```

### Componentes

| Componente | Responsabilidade |
|------------|------------------|
| **API** | Cria projeto; publica `project.submitted`; **não** roda o pipeline inline em produção async (pode manter sync como fallback `FACTORY_ORCH_MODE=sync\|async`) |
| **Orchestrator** | Único publisher de `task.assigned`; interpreta eventos; barriers; rework controlado |
| **Agent workers** | Consomem só a própria inbox; executam builder+router; gravam artefatos; publicam resultado |
| **Redis Streams** | Transporte + consumer groups + ACK |
| **Postgres Store** | Fonte da verdade de projeto/status/artefatos (mensageria não substitui o Store) |
| **Audit + FinOps** | Toda mensagem relevante gera evento; budget antes de `task.assigned` |

---

## 4. Contratos de mensagens

### 4.1 Envelope comum (obrigatório)

```json
{
  "schema_version": 1,
  "message_id": "uuid-v4",
  "correlation_id": "project_id ou run_id",
  "causation_id": "message_id pai ou null",
  "project_id": "…",
  "type": "project.submitted|task.assigned|artifact.ready|task.failed|gate.blocked|rework.requested|project.completed",
  "ts": "2026-07-13T00:00:00Z",
  "producer": "api|orchestrator|01-intake|…",
  "payload": {}
}
```

Regras:
- `message_id` único global (UUID).
- Workers **idempotentes**: se `message_id` já processado para aquele agente+projeto → ACK e no-op.
- Persistência de “processed messages”: tabela `processed_messages(message_id, agent_id, project_id, processed_at)` **ou** chave Redis `factory:processed:<message_id>` com TTL ≥ 7 dias + espelho em audit.

### 4.2 Tipos e payloads

#### `project.submitted`
```json
{
  "type": "project.submitted",
  "payload": {
    "submission_ref": "_system/submission",
    "orch_mode": "async"
  }
}
```
→ Orchestrator cria run e agenda `01-intake`.

#### `task.assigned` (só orchestrator → agent inbox)
```json
{
  "type": "task.assigned",
  "payload": {
    "agent_id": "03-uiux",
    "attempt": 1,
    "wave_id": "wave-design",
    "deps_satisfied": ["01-intake", "02-project-manager"],
    "artifact_hints": [],
    "budget_reservation_id": "optional",
    "deadline_at": null
  }
}
```

#### `artifact.ready` (agent → orchestrator.events)
```json
{
  "type": "artifact.ready",
  "payload": {
    "agent_id": "03-uiux",
    "kind": "ux-design",
    "artifact_paths": ["artifacts/03-uiux.json", "artifacts/navigation-graph.json"],
    "summary": "…",
    "wave_id": "wave-design",
    "blocked": false
  }
}
```

#### `task.failed`
```json
{
  "type": "task.failed",
  "payload": {
    "agent_id": "09-backend-dev",
    "attempt": 2,
    "error_class": "timeout|model|validation|internal",
    "error": "…",
    "retryable": true
  }
}
```

#### `gate.blocked`
```json
{
  "type": "gate.blocked",
  "payload": {
    "agent_id": "01-intake",
    "blocked_status": "blocked|needs_input|awaiting_decision",
    "reason": "…",
    "gaps": []
  }
}
```
→ Orchestrator **não** agenda agentes 03–12; status no Store; fim da run (até resubmit/decision).

#### `rework.requested` (só orchestrator, após validar política)
```json
{
  "type": "rework.requested",
  "payload": {
    "target_agent_id": "08-frontend-dev",
    "requested_by": "10-qa-tester",
    "reason": "navegação sem deep link",
    "invalidates": ["frontend-app"],
    "max_rework_per_project": 2,
    "rework_count": 1
  }
}
```
→ Orchestrator invalida artefatos listados, republica `task.assigned` aos alvos e **reagenda dependentes** necessários (ex.: após 08, precisa 10 de novo). Agente **não** manda `task.assigned` direto.

#### `project.completed`
```json
{
  "type": "project.completed",
  "payload": {
    "status": "delivered|failed|blocked",
    "app_url": "/apps/…/",
    "go_live": true
  }
}
```

---

## 5. Streams Redis (nomes estáveis)

| Stream | Quem escreve | Quem lê |
|--------|--------------|---------|
| `factory.orchestrator.inbox` | API (`project.submitted`), sistema | Orchestrator |
| `factory.orchestrator.events` | Workers (ready/failed/blocked), API (decision/resubmit) | Orchestrator |
| `factory.agents.<agent_id>.inbox` | **Só** Orchestrator | Worker do agente |
| `factory.dlq` | Orchestrator / workers (após N falhas) | Ops / replay manual |

`agent_id` = ids canônicos já usados (`01-intake`, `02-project-manager`, … `12-reviewer`).

### Consumer groups

| Stream | Group | Consumers |
|--------|-------|-----------|
| `factory.orchestrator.inbox` | `orch` | `orch-1`… |
| `factory.orchestrator.events` | `orch` | mesmos |
| `factory.agents.<id>.inbox` | `agents` | `worker-<id>-1`… |
| `factory.dlq` | `ops` | ferramenta admin |

Config sugerida:
- `XREADGROUP … COUNT 1 BLOCK 5000` (uma task por vez por consumer no MVP — evita saturar FinOps).
- Claim de mensagens órfãs: `XAUTOCLAIM` a cada 60s; `min_idle_time` = 5–15 min (ajustar ao pior tempo de agente + modelo).

---

## 6. Grafo de dependências e ondas (seguro)

O orchestrator carrega um **DAG versionado** (arquivo ou constante), não inferido em runtime pelos agentes.

### 6.1 DAG MVP (ondas)

```text
Wave 0:  01-intake
         gate → se blocked/awaiting_decision: STOP

Wave 1:  02-project-manager
         gate → needs_input: STOP

Wave 2:  03-uiux  ∥  04-business-analyst
         barrier: ambos artifact.ready

Wave 3:  05-solution-architect

Wave 4:  06-data-architect

Wave 5:  07-api-designer
         barrier implícita: contrato + (se NAV-OPT) navigation-graph presente

Wave 6:  08-frontend-dev  ∥  09-backend-dev
         só se openapi (+ navigation-graph se aplicável) frozen

Wave 7:  10-qa-tester

Wave 8:  11-devsecops

Wave 9:  12-reviewer → project.completed
```

### 6.2 Barreiras (barrier)

Antes de publicar a próxima onda:
1. Todos os `agent_id` da onda atual com status `ready` no run state.
2. Artefatos mínimos listados no manifesto da onda existem no workspace/Store.
3. Nenhum `gate.blocked` aberto.
4. FinOps: `can_afford(next_wave)` (reserva ou check diário/projeto).

### 6.3 Paralelismo máximo

| Escopo | Limite MVP |
|--------|------------|
| Agentes em paralelo **no mesmo projeto** | Só os pares declarados (03∥04, 08∥09) |
| Workers globais por agent_id | 1–2 consumers |
| Projetos concurrentes | `FACTORY_MAX_PARALLEL_PROJECTS` (ex.: 2–5) |
| Rework cycles por projeto | `max_rework_per_project = 2` (hard stop → needs_input) |

---

## 7. Run state (fonte da verdade além das mensagens)

Mensagens são transporte. O estado da run vive no **Postgres** (ou Store):

```text
orchestration_runs
  run_id, project_id, status, orch_mode, created_at, updated_at

orchestration_wave_status
  run_id, wave_id, status (pending|running|done|failed), started_at, finished_at

orchestration_agent_status
  run_id, agent_id, status (pending|assigned|running|ready|failed|skipped),
  attempt, last_message_id, artifact_kinds[], error

orchestration_frozen_artifacts
  run_id, kind, path, content_hash, frozen_at
```

Regras:
- Ao `artifact.ready`, orchestrator grava/atualiza status e **hash** do artefato.
- Onda 6 (08∥09) só libera se hash de `api-contract` / `openapi.json` (e navigation-graph se NAV-OPT) está **frozen**.
- Rework: remove freeze dos `invalidates[]` e marca dependentes como `stale` → reassign.

Status do projeto (`projects.status`) continua sendo o que o portal lê: `running|blocked|awaiting_decision|needs_input|delivered|failed`.

---

## 8. Políticas de segurança (obrigatórias)

### 8.1 Quem pode publicar o quê

| Produtor | Pode publicar |
|----------|----------------|
| API | `project.submitted`, eventos de `user_decision` / `resubmit` em `orchestrator.events` |
| Orchestrator | `task.assigned` em agent inboxes; `project.completed`; DLQ |
| Agent worker | **somente** `artifact.ready`, `task.failed`, `gate.blocked` em `orchestrator.events` |
| Agent worker | **PROIBIDO** escrever na inbox de outro agente |

Enforcement: workers usam cliente Redis com permissões lógicas no código (helper `publish_event` vs `assign_task`); só o processo orchestrator importa `assign_task`.

### 8.2 Idempotência e exactly-once *de negócio*

Redis Streams = at-least-once. Portanto:
1. Dedup por `message_id`.
2. Side effects (gravação de artefato) versionados por `(project_id, agent_id, attempt)` ou overwrite determinístico do path canônico.
3. ACK **só depois** de persistir resultado no Store + publicar evento de conclusão (ou outbox — ver §8.3).

### 8.3 Outbox (recomendado)

Para não perder `artifact.ready` se Redis cair após gravar artefato:

1. Worker grava artefato + linha `outbox(pending)` no Postgres na mesma unidade lógica.
2. Publica no Stream.
3. Marca outbox `sent`.
4. Job periódico reenvia `pending` > 30s.

MVP aceitável: sem outbox se documentar risco; **v1 segura** inclui outbox simples.

### 8.4 Retries

| error_class | retries | backoff |
|-------------|---------|---------|
| `model` / `timeout` | 2 | 5s, 30s |
| `validation` (grafo inválido etc.) | 0 | → `gate.blocked` / `needs_input` |
| `internal` | 1 | 10s |
| excede retries | DLQ + `projects.status=failed` ou `needs_input` |

### 8.5 Poison messages

Após `N` deliveries (`attempt` ou XPENDING cycles) → `XADD factory.dlq` + remover/ACK da inbox + alert audit `poison_message`.

### 8.6 FinOps

Antes de cada `task.assigned`:
- Consultar `FinOps` (budget diário/projeto).
- Se sem orçamento: **não** assign; status `blocked` ou fila `deferred` com evento audit `budget_exhausted`.
- Paralelismo 08∥09 conta **duas** reservas.

### 8.7 Segredos

Mensagens **nunca** carregam API keys, business case completo se evitável (usar refs ao Store/workspace), nem conteúdo enorme — só paths + ids. Workers leem submission do Store.

### 8.8 Isolamento de projeto

Toda mensagem leva `project_id`. Worker valida que paths escritos estão sob `data/projects/<project_id>/`. Violação → `task.failed` + audit security.

---

## 9. Rework controlado (assíncrono seguro)

Permitido apenas se:
1. Origem é agente de gate de qualidade (10, 12) **via evento para o orchestrator**, não assign direto.
2. Payload lista `invalidates` explícito.
3. `rework_count < max_rework_per_project`.
4. Orchestrator recalcula onda mínima (ex.: falha de contrato API → invalida 07+08+09+10, não só cosmético no 08).

Proibido:
- Loops 08↔09 “conversando” por mensagens.
- Rework sem invalidação de hash frozen.

---

## 10. Compatibilidade com o grafo atual

| Modo | Env | Comportamento |
|------|-----|---------------|
| `sync` (default inicial) | `FACTORY_ORCH_MODE=sync` | Mantém `run_project()` / LangGraph sequencial — regressão zero |
| `async` | `FACTORY_ORCH_MODE=async` | API só enfileira; workers + orchestrator executam |

Feature flag por projeto opcional depois. Testes devem cobrir **ambos** ou pelo menos sync + contract tests das mensagens.

LangGraph: pode permanecer como documentação/DAG export, ou checkpointer só no modo sync. **Não** misturar invoke completo + workers async no mesmo run.

---

## 11. API / portal (impacto mínimo)

- `POST /submissions`: se async → `status=running` + mensagem; resposta igual (`project_id`).
- `GET /projects/{id}`: status atualizado pelo orchestrator (como hoje pelo graph).
- Acompanhamento: opcionalmente listar `current_wave` / agentes `ready` (nice-to-have; não bloqueia MVP).
- Decisão manual Intake / resubmit: API publica em `orchestrator.events` (`user.decision`, `project.resubmit`); orchestrator retoma Wave apropriada.

---

## 12. Pacotes / arquivos sugeridos (implementação)

```text
src/factory/orchestration/messaging/
  envelope.py          # schema + validação pydantic
  streams.py           # nomes, ensure_group, xadd, xreadgroup, ack, claim
  outbox.py            # opcional v1
  orchestrator.py      # loop + DAG + barriers
  worker.py            # loop genérico por agent_id
  policies.py          # who-can-publish, retries, rework caps
  dag.py               # waves + required artifacts

scripts/
  run_orchestrator.py
  run_agent_worker.py  # --agent 03-uiux

tests/
  test_messaging_envelope.py
  test_orch_dag_barriers.py
  test_orch_idempotency.py
  test_orch_rework_policy.py
```

Reuse: `make_node` / builders atuais dentro do worker (não reescrever lógica de agente na primeira entrega).

---

## 13. Observabilidade

Cada assign/ready/fail/block/dlq:
- `AuditTrail.log_event(...)` com `message_id`, `wave_id`, `agent_id`.
- Logs estruturados: `orch.assign`, `worker.start`, `worker.done`, `orch.barrier_wait`.
- Métricas (se já houver hook): queue lag (`XPENDING`), tempo por onda, taxa DLQ.

---

## 14. Critérios de aceite (DoD)

- [ ] Modo `sync` inalterado nos testes existentes (default).  
- [ ] Modo `async`: projeto demo passa Intake→…→delivered com 03∥04 e 08∥09 reais (dois workers ou um multi-agent process).  
- [ ] Agente **não consegue** (pelo API de messaging do código) publicar `task.assigned` para outro.  
- [ ] Mensagem duplicada não duplica efeito de negócio (idempotência).  
- [ ] Falha de modelo esgota retries → DLQ ou failed com audit.  
- [ ] `gate.blocked` no Intake impede assign de 03+.  
- [ ] Sem orçamento FinOps → não assign.  
- [ ] Rework acima do cap → stop + needs_input.  
- [ ] Documentado em `docs/architecture.md` / `docs/runbook.md`: como subir orchestrator + workers.  
- [ ] Nenhum segredo no body Redis.

---

## 15. Fora de escopo

- Kafka/RabbitMQ/NATS (Redis Streams basta no local).  
- Multi-região / exactly-once broker nativo.  
- Gossip livre entre os 12 agentes.  
- UI de “mensagens entre agentes”.  
- Substituir short-term memory Redis (DB index separado se conflito: ex. Streams no DB `1`, cache no `0`).  
- Implementação completa do Script 01 (front/back mount) — só garantir que onda 6 espera artefatos frozen.

---

## 16. Ordem de implementação (Claude Code)

1. Envelope Pydantic + testes.  
2. `streams.py` (create group, produce, consume, ack, claim) + Redis DB dedicado se necessário.  
3. `dag.py` + barrier unit tests (sem Redis).  
4. Orchestrator loop + persistência run state (Postgres/Store).  
5. Worker genérico chamando `make_node` / builder atual.  
6. Feature flag `FACTORY_ORCH_MODE`; API enqueue.  
7. Políticas publish/retry/rework/finops.  
8. DLQ + outbox (outbox pode ser fase 1.1).  
9. Scripts runbook + teste integração docker Redis.  
10. Docs.

---

## 17. Casos de teste mínimos

| ID | Cenário | Esperado |
|----|---------|----------|
| M1 | `project.submitted` | assign só `01-intake` |
| M2 | Intake blocked | nenhum assign 02+ |
| M3 | PM ready | assign 03 e 04 (paralelo) |
| M4 | só 03 ready | onda 3 **não** inicia |
| M5 | 03+04 ready | assign 05 |
| M6 | duplicate `task.assigned` | um único artefato / no-op 2ª vez |
| M7 | worker publica na inbox de outro (se tentar via API interna) | rejeitado |
| M8 | model fail ×3 | DLQ / failed |
| M9 | rework 08 com invalidate | 08 reassigned; 10 stale→reassigned; freeze 08 limpo |
| M10 | rework_count > max | stop |
| M11 | budget exhaust | sem novo assign |
| M12 | sync mode | pipeline antigo verde |

---

## 18. Riscos e mitigações

| Risco | Mitigação |
|-------|-----------|
| Deadlock de barreira | Timeout de onda + `needs_input` + audit |
| Worker morte no meio | XAUTOCLAIM + idempotência |
| Tempestade de tokens (08∥09) | reserva FinOps dupla + COUNT 1 |
| Mensagem grande | só refs; payloads &lt; 16KB |
| Confusão sync/async | flag global + um run_id por modo |
| Race freeze openapi | freeze só no orchestrator após ready do 07 |

---

## 19. Prompt curto para Claude Code

```text
Implemente specs/orchestration/messaging-orchestration.spec.md (MSG-ORCH-001).

- Redis Streams locais; orchestrator é o ÚNICO que publica task.assigned.
- Workers só publicam artifact.ready | task.failed | gate.blocked.
- DAG em ondas com barriers (03∥04, 08∥09); Intake/PM gates param a run.
- Idempotência por message_id; retries; DLQ; FinOps antes de assign; rework com cap.
- Feature flag FACTORY_ORCH_MODE=sync|async (default sync, sem regressão).
- Reuse make_node/builders. Não implemente gossip livre entre agentes.
- DoD e testes M1–M12 da spec. Atualize docs/runbook de como subir orch+workers.
```

---

## 20. Referências no repositório

- Grafo atual: `src/factory/orchestration/graph.py`  
- Nós: `src/factory/orchestration/agents/base.py`, `registry.py`  
- Redis hoje: `src/factory/memory/redis_store.py`, `config.redis_url`  
- Diagrama: `docs/architecture.md` (Service Bus → fila local)  
- FinOps: `src/factory/governance/finops.py`  
- Audit: `src/factory/governance/audit.py`  
- Compose: `infra/docker-compose.yml` (serviço `redis`)
