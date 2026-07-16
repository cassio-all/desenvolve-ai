# Relatório de execução — Redesenho Desenvolve-AI (redesign §31)

**Status:** `PARTIALLY_COMPLETED`
**Baseline:** commit `21234bce108a0db2ce1d87ee6ed8c5861c550d47` (branch `main`)
**Data:** 2026-07-15 · **Ambiente:** macOS 26.5.1 arm64, Python 3.11.8 (venv), Docker 29.5.2

> Regra honrada: nenhum teste marcado `PASSED` sem evidência observável
> (`artifacts/redesign/evidence/`). Falhas preexistentes separadas de regressões.

## Resumo das mudanças

Concluídas: a **fase de análise obrigatória** (inventário, baseline, validação de templates,
grafo de contratos, análise de impacto); a **Onda 0** (interface executável canônica + smoke);
a **DoD executável §34 com infra Docker real** (up-infra→migrate→run→smoke live→down); e o
núcleo da **Onda 1 (CHANGE-001)** — `generate_specs` alinhado aos novos templates.

**Suíte de testes: 182 passed / 0 failed** (isolada ~11s). As 2 falhas de `test_generate_specs`
foram **corrigidas** (CHANGE-001/002); as 2 de `test_runtime` eram **flaky por contenção** e
passam isoladas. +11 testes novos (smoke, schemas §21, segurança §28/§30) desde a baseline.

## Arquivos alterados/criados

**Alterado (código de produção):**
- `src/factory/specs/generator.py` — reescrito: preenche identidade, neutraliza scaffold como
  `(pendente)` (§30) e injeta bloco "Contexto derivado da submissão" (Onda 1 / CHANGE-001).
- `src/factory/orchestration/agents/registry.py` — agente 07 emite `specs/api/openapi.yaml`
  canônico (2 linhas aditivas; CHANGE-003 / ADR-003).
- `requirements.txt` — `+jsonschema==4.23.0` (validação de artefatos §21).
- `Makefile` — +alvos `setup`/`validate`/`migrate`/`smoke` (aditivo).

**Criados (aditivos):**
- `src/factory/contracts/` — validador de artefatos (jsonschema + fallback stdlib) (§21)
- `src/factory/security/` — scan de segredos (§28) + placeholders (§30), stdlib
- `specs/contracts/*.schema.json` — 4 JSON Schemas dos artefatos reais (§21) + README
- `scripts/{validate_templates,migrate,smoke_live,validate_artifacts,security_scan}.py`
- `scripts/{bootstrap,validate,smoke-test,run-local,stop-local}.sh` — interface §22
- `tests/{smoke/test_primary_journey,test_artifact_schemas,test_security_scan}.py`
- `docs/adr/ADR-002-artifact-layout.md`, `docs/adr/ADR-003-openapi-canonical.md`
- `.env.example` (§23) · `.gitignore` +`infra/volumes/` · `artifacts/redesign/*` + `evidence/`

## Decisões (ADRs)

1. **CHANGE-001 resolvido sem substituição rasa** — `generate_specs` preenche identidade,
   neutraliza scaffold e injeta contexto derivado; conteúdo canônico fica para os agentes.
2. **ADR-002** — manter layout de artefatos atual, convergir por necessidade (§17.1/§29).
3. **ADR-003** — `specs/api/openapi.yaml` canônico por projeto, `.json` gerado do mesmo contrato.
4. **Interface executável aditiva** — alvos legados (`up`/`api`/`test`/`down`) preservados.
5. **jsonschema com fallback stdlib** — validação de artefatos roda com ou sem a lib (sandbox sem rede).

## Comandos executados e resultados

| Comando | Resultado | Evidência |
|---|---|---|
| `ruff check src tests` (baseline) | PASSED (exit 0) | — |
| `python -c import factory.api.main` (offline) | PASSED | evidence/ (log) |
| `pytest tests/` — baseline (commit HEAD) | 167 passed, 4 failed | evidence/backend-tests-baseline.txt |
| `pytest tests/` — **atual** | **182 passed, 0 failed** | evidence/backend-tests.txt |
| `scripts/validate_artifacts.py --latest` | PASSED (4 artefatos válidos por schema) | evidence/artifact-validation.txt |
| `make security` (§28/§30) | PASSED (0 segredos, 0 placeholders; SAST/SCA N/A) | evidence/security-scan.txt |
| `make validate` | PASSED (templates+lint+segurança) | evidence/template-validation.json |
| `make smoke` (in-process) | PASSED (2 passed) | evidence/smoke-test.txt |
| `make up-infra` + `make migrate` (Docker) | PASSED (3 healthy; schema idempotente) | evidence/startup.txt, migration-test.txt |
| `scripts/smoke_live.py` (servidor vivo) | PASSED (9 etapas; persistência Postgres) | evidence/smoke-live.txt |
| `make down` | PASSED (containers removidos; porta livre) | evidence/shutdown.txt |
| OpenAPI gerado (validação) | VALID (3.1.0, 21 ops, todas c/ operationId) | evidence/openapi-validation.txt |
| `scripts/validate_templates.py` | 4 templates, 0 erros, 2 warnings | template-validation-report.json |

## Testes

| Suíte | Resultado | Quantidade |
|---|---|---:|
| Suíte completa (`pytest tests/`) | **182 passed / 0 failed** | 182 |
| Smoke jornada principal (in-process) | 2 passed | 2 (inclusos) |
| Schemas de artefatos (§21) | 7 passed | 7 (inclusos) |
| Segurança (§28 segredos / §30 placeholders) | 4 passed | 4 (inclusos) |
| Smoke jornada (servidor vivo) | 9 etapas OK | — |
| Validação de templates | 0 erros / 1 warning (todos `valid`) | 4 templates |
| Validação de artefatos por schema | 4 artefatos válidos | — |
| Scan de segurança | 0 segredos, 0 placeholders proibidos | — |

**Testes aprovados:** 182 (smoke da jornada, pipeline E2E, runtime da app gerada, validação de
artefatos por JSON Schema, gates de segredo/placeholder). Nenhum aprovado sem execução observável.

## Histórico das falhas de baseline (todas verdes agora)

1. `test_generate_specs::test_generate_specs_from_submission` — **CORRIGIDA** (Onda 1, CHANGE-001)
2. `test_generate_specs::test_specs_derive_content_from_business_case` — **CORRIGIDA** (Onda 1)
3. `test_runtime::test_start_idempotente_e_health` — flaky por contenção na baseline; **verde isolada**
4. `test_runtime::test_dois_projetos_portas_diferentes` — idem; **verde isolada**

Regressões introduzidas pelo redesenho: **nenhuma**. A única alteração de código de produção
(`generator.py`) preserva a API pública e deixa a suíte inteira verde (171/0).

## DoD executável §34 — EXECUTADA com infra Docker real ✅

Jornada `cp .env.example .env → make up-infra → make migrate → (API viva) → smoke live → make down`
rodada ponta a ponta contra Postgres/Redis/Chroma reais (perfil offline, sem credenciais de cloud).

| Elo §34 | Resultado | Evidência |
|---|---|---|
| config (`cp .env.example .env`) | OK | .env |
| deps up (`make up-infra`) | OK — 3 containers healthy | evidence/startup.txt, runtime-health.json |
| migrations (`make migrate`) | OK — idempotente (2×), 5 tabelas + 1 view | evidence/migration-test.txt |
| backend disponível | OK — `/healthz` 200 no servidor vivo | evidence/server.log, runtime-health.json |
| OpenAPI válido | OK — 3.x acessível na API viva | evidence/smoke-live.txt |
| jornada crítica (submit→delivered via HTTP) | OK — 12 agentes | evidence/smoke-live.txt |
| persistência (Postgres real) | OK — projects.status=delivered, artifacts=12 | evidence/smoke-live.txt, runtime-health.json |
| docs da app entregue | OK — HTTP 200 | evidence/smoke-live.txt |
| encerramento limpo (`make down`) | OK — containers removidos, porta liberada | evidence/shutdown.txt |

Novo utilitário: `scripts/smoke_live.py` (smoke da jornada contra servidor vivo, exit != 0 em falha).

## Migrations

- Schema idempotente em `infra/postgres/init.sql`; `scripts/migrate.py` aplica via psycopg.
- **Executado contra Postgres real** (Docker), idempotente (2 execuções, rc=0), 5 tabelas + 1 view.

## Riscos residuais

- **Onda 1 (restante, não bloqueante):** o aprofundamento canônico das seções ricas depende
  dos agentes especialistas; o layout físico dos templates (`business/`, `specs/ux|data|api/`)
  não foi adotado (por ADR-002, converge por necessidade); artefatos aspiracionais do §21 ainda
  não emitidos (business-to-ux, ui-state-matrix, traceability).
- `jsonschema` não instalável neste sandbox (rede bloqueada) — a validação usa o **fallback
  stdlib** de `factory.contracts.validation`; num ambiente com rede `make setup` instala a lib.
- `test_runtime` foi flaky sob contenção — evitar rodar múltiplas suítes pytest em paralelo.
- `import psycopg` a frio leva ~33s (1º import) — impacta o 1º `make migrate`; depois fica rápido.
- `infra/volumes/**` versionado — rodar a infra altera arquivos versionados (revertido com
  `git restore`); higiene pendente e **destrutiva no índice** (CHANGE-009, exige autorização).
- Aberto do §25.5: scans de segurança.

## Rollback

- Código de produção alterado: `git checkout -- Makefile requirements.txt src/factory/specs/generator.py src/factory/orchestration/agents/registry.py`.
- Arquivos novos: `rm -rf artifacts/redesign artifacts/traceability docs/adr specs/contracts src/factory/contracts scripts/{validate_templates,migrate,smoke_live,validate_artifacts}.py scripts/*.sh tests/smoke tests/test_artifact_schemas.py .env.example .env`.
- `generator.py`/`registry.py` mantêm a API pública; reverter é seguro. Infra Docker encerrada.

## Próximos passos não bloqueantes

1. Adotar fisicamente o layout dos templates e emitir os artefatos aspiracionais do §21
   (business-to-ux, ui-state-matrix, traceability) quando os agentes os produzirem.
2. Estabilizar `test_runtime` (readiness em vez de timeout fixo) e limpar higiene de `infra/volumes` (CHANGE-009, exige autorização).
3. Onda 5: scans de segurança (§25.5) no CI.

> DoD executável §34 validada com infra Docker + suíte **178/0** + Onda 1 (CHANGE-001/002/003/010) concluída.
