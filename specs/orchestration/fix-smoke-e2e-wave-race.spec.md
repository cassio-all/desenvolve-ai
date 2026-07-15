# SCRIPT — Corrigir falha falsa do Smoke E2E na onda 08∥09

**ID:** `SMOKE-RACE-001`  
**Status:** pronto para Claude Code (escopo mínimo — só este bug)  
**Não fazer:** novas features, mensageria, redesign do QA, mudar DAG de paralelismo 08∥09, Script 01/02, NAV-OPT.

---

## 1. Problema

Na onda de engenharia, **08 (front) e 09 (back) rodam em paralelo** (`run_project_async` / wave-6).

O gate `_backend_gate` chama `smoke_e2e()`, que **exige** `app/frontend/index.html` + happy path. Se o 09 terminar antes do 08 gravar o front → smoke falha → `blocked_status=failed` → projeto `failed` em `09-backend-dev`, **mesmo com backend válido**.

Evidência típica (auditoria): `09 stage_completed blocked` **antes** de `08 stage_completed ok`.

---

## 2. Correção (única, obrigatória)

### Separar dois smokes

| Função | Quando | O que valida |
|--------|--------|--------------|
| `smoke_backend(workspace)` | Gate do **09** (`_backend_gate`) | Só `main.py` importa + `GET /health` (+ opcional list/create da entidade principal **via API**, sem exigir front) |
| `smoke_e2e(workspace)` | **Depois** de 08 e 09 prontos | Front presente + health + api_calls do journey (comportamento atual de `smoke_e2e`) |

**Regra:** o gate do 09 **nunca** chama o E2E completo.

### Onde rodar o E2E completo (escolher UMA; preferir A)

**A (preferida) — início do agente 10 (`_qa_builder` / gate do QA)**  
- Após artefatos `frontend-app` e `backend-app` existir.  
- Se `smoke_e2e` falhar → `verdict=failed` / bloquear com `blocked_status=failed` e motivo claro.  
- QA já é a onda seguinte à engenharia → barreira natural.

**B — pós-onda no `run_project_async`**  
- Após consolidar wave que contém 08 e 09, se ambos ok, rodar `smoke_e2e`.  
- Se falhar → marcar `blocked`/`failed` e **não** seguir para 10+.  
- Também espelhar no orchestrator messaging se a wave-6 tiver o mesmo gate (só se já houver gancho de pós-onda; senão, só A).

Para este script: implementar **A**. Não é obrigatório B nesta entrega.

---

## 3. Arquivos a tocar (e só estes)

1. `src/factory/codegen/smoke.py`
   - Extrair `smoke_backend(ws)` (health + opcional CRUD mínimo **sem** check de `index.html`).
   - Manter `smoke_e2e(ws)` como está (front + journey), ou fazê-lo chamar `smoke_backend` e depois os checks de front/journey.
2. `src/factory/orchestration/agents/registry.py`
   - `_backend_gate`: usar **só** `smoke_backend`; gravar `content["smoke_backend"]`.
   - Em `_qa_builder` (ou `gate` do 10 se existir): chamar `smoke_e2e`; se falhar, reprovar com motivo; gravar `content["smoke_e2e"]`.
3. Testes:
   - `tests/test_smoke_race.py` (ou estender teste de smoke existente):
     - Simular workspace **só com backend** → `smoke_backend` ok; `smoke_e2e` falha (front ausente).
     - Workspace com front+back válidos → `smoke_e2e` ok.
     - Garantir que `_backend_gate` **não** falha só por ausência de front.

**Não** alterar o DAG (08∥09 continua paralelo).

---

## 4. Motivo persistido

Quando o E2E falhar no QA:
- `block_reason` / summary deve incluir as `failures` do smoke (até 4), prefixo:  
  `Smoke E2E falhou (pós 08+09): …`
- Regravar no artefato do QA (não só na memória do gate do 09 sem persistir — hoje o JSON do 09 é escrito **antes** do gate; no QA, incluir smoke no `content` **antes** de `write_text` do artefato, ou atualizar o JSON após o smoke).

---

## 5. Critérios de pronto

- [ ] Projeto com 08∥09: 09 **não** marca `failed` só porque o front ainda não existia.  
- [ ] App realmente quebrada (health 500 / main inválido): 09 ainda falha via `smoke_backend`.  
- [ ] Front ausente ao chegar no 10: QA/E2E falha com motivo explícito.  
- [ ] Teste unitário da corrida (front ausente ≠ falha do gate 09).  
- [ ] Sem mudanças fora da lista §3.

---

## 6. Prompt Claude Code (copiar/colar)

```text
Implemente specs/orchestration/fix-smoke-e2e-wave-race.spec.md (SMOKE-RACE-001) — escopo MÍNIMO.

Bug: _backend_gate chama smoke_e2e exigindo frontend enquanto 08∥09 rodam em paralelo → falso failed no 09.

Faça:
1. smoke_backend() sem exigir index.html; _backend_gate usa só isso.
2. smoke_e2e() completo no agente 10 (após 08+09), falha → failed com motivo.
3. Teste: backend-only passa gate 09; e2e exige front.
Não mude o DAG, não implemente outras specs, não adicione features.
```
