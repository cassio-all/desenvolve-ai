# Plano de migração — Desenvolve-AI (redesign §11)

> Ondas incrementais. Cada onda termina com um checkpoint executável e reversível.
> Estado: **Onda 0 concluída e verificada**; Ondas 1–5 planejadas com escopo e critério.
> Baseline: commit `21234bc` · Evidências: `artifacts/redesign/evidence/`.

## Princípio de execução

Nenhum artefato é reescrito só porque o template cresceu (§10). O maior item de trabalho
(CHANGE-001) é uma **re-arquitetura de autoria de specs por agentes**, não um patch de
substituição de strings — os novos templates exigem raciocínio (`{{oportunidade_em_uma_frase}}`,
`{{principal_risco}}`) e um novo layout de artefatos (`business/`, `specs/ux/`, `specs/data/`,
`specs/api/openapi.yaml`). Por isso ele é tratado como onda dedicada, com decisões de produto.

---

## Onda 0 — Preparação — ✅ CONCLUÍDA

| Ação | Status | Evidência |
|---|---|---|
| Proteger o estado atual (git status; só o spec estava alterado) | ✅ | baseline.yaml |
| Registrar baseline executável | ✅ | baseline.yaml, evidence/backend-tests-baseline.txt |
| Criar validador de templates (§7) | ✅ | scripts/validate_templates.py, template-validation-report.json |
| Inventário + grafo de contratos + análise de impacto | ✅ | template-inventory.yaml, contract-graph.yaml, change-impact-analysis.md |
| Padronizar comandos (`make setup/validate/migrate/smoke`) (§22) | ✅ | Makefile, scripts/*.sh, migrate.py |
| `.env.example` classificado (§23) | ✅ | .env.example |
| Smoke test da jornada principal (§24) | ✅ | tests/smoke/test_primary_journey.py, evidence/smoke-test.txt |

**Checkpoint 0 (verificado):** `make validate` OK (templates 0 erros; ruff limpo) ·
`make smoke` OK (2 passed) · OpenAPI gerado válido 3.1.0/21 ops · pipeline offline entrega.
**Reversível:** todos os itens são aditivos; `git checkout -- Makefile` e remoção de
`scripts/*.sh` / `artifacts/redesign/` revertem sem tocar no código de produção.

---

## Onda 1 — Contratos e autoria de specs (CHANGE-001/002/003/010) — ✅ CONCLUÍDA (núcleo)

Núcleo do redesenho. Alinhar os templates ricos com quem os produz.

- **1a. ✅ FEITO:** `generate_specs` reescrito — preenche identidade, **neutraliza** placeholders
  de scaffold como `(pendente)` (§30: 0 `{{}}`/0 `TODO:` nas 4 specs geradas) e injeta o bloco
  **"Contexto derivado da submissão"** (problema, proposta de valor, KPIs, telas, entidades,
  restrições). API pública preservada. `test_generate_specs` verde; suíte **171/0**.
- **1b. ✅ FEITO (ADR):** `docs/adr/ADR-002-artifact-layout.md` — manter layout atual e
  convergir por necessidade (§17.1/§29), tratando os caminhos dos templates como alvo.
- **1c. ✅ FEITO:** agente 07 emite `specs/api/openapi.yaml` canônico por projeto + `.json`
  gerado (CHANGE-003 / `docs/adr/ADR-003-openapi-canonical.md`).
- **1d. ✅ FEITO:** `test_generate_specs.py` verde para o novo conteúdo (sem enfraquecer intenção).
- **1e. ✅ FEITO:** JSON Schemas (§21) em `specs/contracts/*.schema.json` + validador
  (`factory.contracts.validation`, jsonschema com fallback stdlib) + `scripts/validate_artifacts.py`
  + `tests/test_artifact_schemas.py`. `jsonschema` adicionado ao requirements.

**Checkpoint 1 (✅):** templates `valid` (1 warning residual: naming); specs sem `{{}}`/`TODO:`
(§30); `openapi.yaml` canônico emitido e validado; 4 artefatos validados por schema;
**suíte 178/0**. **Risco realizado:** baixo — `generator.py`+`registry.py` (2 linhas), API intacta.

Resta da Onda 1 (não bloqueante): adotar fisicamente o layout dos templates e emitir os demais
artefatos aspiracionais (business-to-ux, ui-state-matrix, traceability) quando os agentes os produzirem.

## Onda 2 — Domínio, dados e backend — PLANEJADA

- `make migrate` idempotente em banco vazio (script pronto; falta rodar contra infra) +
  teste de migration (§26 gate).
- Alinhar entidades/seed/DDL do agente 06 ao `data-spec.md`.
- Operações OpenAPI ↔ backend (o agente 09 já implementa; validar contrato).

**Checkpoint 2:** `make up-infra && make migrate` cria o schema; teste de migration verde.

## Onda 3 — UX, frontend e integração — PLANEJADA

- Rotas/telas/estados a partir de `navigation-graph.json` (já gerado).
- Cliente de API a partir do OpenAPI; eliminar mocks não autorizados.

**Checkpoint 3:** E2E dos fluxos críticos do `navigation-graph.json`.

## Onda 4 — Orquestração multiagente — PLANEJADA

- Modelo de estados explícito (§12: DRAFT→…→COMPLETED/FAILED) sobre o LangGraph atual.
- Checkpoints/reprocessamento; impedir avanço com artefato inválido (validação por schema).

**Checkpoint 4:** transições com precondições validadas; artefato inválido barra a onda.

## Onda 5 — Qualidade, segurança e operação — 🟡 PARCIAL

- **✅ Scans de segurança (§28/§30):** `factory.security` + `scripts/security_scan.py` +
  `make security` (integrado ao `make validate`). Segredos (§28) e placeholders proibidos (§30)
  em stdlib; bandit/pip-audit rodam quando instalados (offline → `NOT_AVAILABLE`, não bloqueia).
  Gates testados (`tests/test_security_scan.py`): repo sem segredos e sem placeholders proibidos.
- **✅ `infra/volumes/` no `.gitignore`** (forward-looking). Remoção do índice (`git rm -r
  --cached`) pendente — **destrutiva, exige autorização** (CHANGE-009).
- **✅ Smoke com infra real** (Docker) já executado na DoD §34.
- **⬜ Pendente:** `test_runtime` (readiness vs timeout); build/scan com bandit/pip-audit reais
  (exige rede); performance da suíte.

**Checkpoint 5 (parcial ✅):** `make setup→validate→migrate→run→smoke→test→stop` validado;
`make validate` inclui o gate de segurança. Suíte **182/0**.

---

## Ordem recomendada e portas de qualidade

Onda 0 (feita) → 1 → 2 → 3 → 4 → 5. Cada onda só avança com o checkpoint anterior verde e
sem reduzir gates existentes (§26). Itens destrutivos (CHANGE-009) exigem autorização.
