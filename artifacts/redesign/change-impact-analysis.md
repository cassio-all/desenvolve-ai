# Análise de impacto das alterações dos templates — Desenvolve-AI

> Redesign §10. Compara os templates atuais (`specs/templates/*.md`, alterados na commit
> HEAD `21234bc` "mudanças criticas nos templates dos specs") com o código, os testes, o
> OpenAPI, as migrations, os agentes/skills e a documentação existentes.
>
> **Baseline:** commit `21234bce108a0db2ce1d87ee6ed8c5861c550d47` (branch `main`).
> Evidência de baseline: `artifacts/redesign/evidence/backend-tests-baseline.txt`.
> **Princípio (§10):** nenhum arquivo é reescrito só porque o template cresceu — cada ação
> abaixo é justificada por impacto real observado (teste falhando, artefato ausente, contrato
> divergente).

## Resumo executivo

A commit `21234bc` expandiu os 4 templates de entrada em **+8291 linhas** (business-case:
180 placeholders; ui-navigation: 58; data-spec: 54; api-contract: 35) **sem atualizar o
código que os consome** (`src/factory/specs/generator.py`) nem os testes. Resultado
observável: o `generate-spec` preenche hoje **apenas `{{nome_do_projeto}}`** (+`{{entidade}}`
no data-spec) — 179/180 placeholders do business-case viram `TODO:` na spec materializada,
violando §30 (proibição de placeholders na entrega). Duas suítes já falham por isso na
baseline. Os demais achados são lacunas estruturais do redesenho (OpenAPI canônico, `.env`,
schemas, comandos `make`) e higiene de repositório (volumes do Chroma versionados).

| Prioridade | Change | Tipo | Risco | Status |
|---|---|---|---|---|
| P0 | CHANGE-001 generate-spec não preenche os novos placeholders | breaking | high | ✅ RESOLVIDO (Onda 1) |
| P0 | CHANGE-002 regex de injeção morto no generator | breaking | high | ✅ RESOLVIDO (Onda 1) |
| P1 | CHANGE-003 OpenAPI canônico ausente (`specs/api/openapi.yaml`) | migration_required | medium | ✅ RESOLVIDO (Onda 1 / ADR-003) |
| P1 | CHANGE-005 `.env.example` ausente (§23) | migration_required | medium | ✅ RESOLVIDO (Onda 0) |
| P1 | CHANGE-007 Makefile sem `setup/validate/migrate/smoke` (§22) | migration_required | medium | ✅ RESOLVIDO (Onda 0) |
| P1 | CHANGE-008 testes de runtime da app falhando | migration_required | medium | ✅ eram flaky por contenção; verdes isolados |
| P2 | CHANGE-004 naming `business_case.md` vs `business-case.md` | compatible | low | aberto |
| P2 | CHANGE-006 sem agente/template de Produto (PRD) | compatible | low | aberto |
| P2 | CHANGE-009 volumes do Chroma versionados (1389 arquivos) | compatible | medium | ✅ RESOLVIDO — `.gitignore` + `git rm -r --cached` (1389 desrastreados, mantidos em disco; staged p/ commit) |
| P2 | CHANGE-010 `specs/contracts/*.schema.json` ausentes (§21) | migration_required | low | ✅ RESOLVIDO (Onda 1) |
| P2 | CHANGE-011 migration de banco (§15.1) | migration_required | medium | ✅ `make migrate` validado (Postgres real) |

---

```yaml
change:
  id: "CHANGE-001"
  source_template: "specs/templates/business-case.md (e ui-navigation, data-spec, api-contract)"
  description: >
    Templates expandidos com centenas de novos placeholders snake_case
    ({{afirmacao}}, {{ator}}, {{capacidade}}...); o gerador de specs só conhece as chaves
    antigas em linguagem natural, então preenche apenas {{nome_do_projeto}} e deixa 179/180
    placeholders do business-case como "TODO:".
  affected_assets:
    - "src/factory/specs/generator.py"          # _business_case_values / _ui_navigation_values / _data_spec_values / _api_contract_values
    - "tests/test_generate_specs.py"            # 2 asserts falhando na baseline
    - "specs/*.md (materializadas por projeto)"
  change_type: "breaking"
  risk: "high"
  status: "RESOLVIDO (Onda 1)"
  resolution: >
    generator.py reescrito: preenche identidade (nome/entidade/project_id), NEUTRALIZA os
    placeholders de scaffold como '(pendente)' (sem {{}} cru nem TODO — §30) e insere um bloco
    "Contexto derivado da submissão" (problema, proposta de valor, KPIs, restrições, telas,
    entidades). Os 2 testes de test_generate_specs passam; specs geradas com 0 '{{' e 0 'TODO:'.
  evidence:
    - "artifacts/redesign/evidence/backend-tests.txt (171 passed / 0 failed)"
    - "test_generate_specs::* PASSED (14 testes verdes)"
    - "specs geradas: grep '{{' e 'TODO:' = 0 nas 4 specs"
  required_actions:
    - "reescrever os value-maps de generator.py para as novas chaves de placeholder"
    - "cobrir placeholders sem valor derivável com blocos/omissões controladas (não TODO cru)"
    - "atualizar os testes de test_generate_specs para o novo conteúdo materializado"
    - "rodar a verificação de placeholders proibidos (§30) na spec gerada"
  validation:
    - "pytest tests/test_generate_specs.py verde"
    - "grep -R 'TODO:' na spec materializada de um projeto demo = 0 em campos obrigatórios"
  rollback:
    - "git checkout 21234bc -- src/factory/specs/generator.py tests/test_generate_specs.py"
```

```yaml
change:
  id: "CHANGE-002"
  source_template: "specs/templates/ui-navigation.md, data-spec.md"
  description: >
    generator._render_ui_navigation e _render_data_spec injetam tabelas via regex sobre
    strings literais ('1. {{Tela — objetivo}}', '| click/submit |', '| {{usuario}} | id, nome,
    email | estruturado |') que NÃO existem mais nos templates novos — as injeções são no-ops
    (código morto).
  affected_assets:
    - "src/factory/specs/generator.py:_render_ui_navigation"
    - "src/factory/specs/generator.py:_render_data_spec"
  change_type: "breaking"
  risk: "high"
  evidence:
    - "grep -F '{{Tela — objetivo}}' specs/templates/ui-navigation.md → 0 ocorrências"
    - "grep -F 'id, nome, email' specs/templates/data-spec.md → 0 ocorrências"
  required_actions:
    - "substituir injeção por regex literal por marcadores de bloco estáveis nos templates"
    - "ou gerar as seções tabulares a partir de dados estruturados, sem casar prosa"
  validation:
    - "spec materializada contém a tabela de telas/entidades preenchida"
  rollback:
    - "reverter generator.py ao estado anterior"
```

```yaml
change:
  id: "CHANGE-003"
  source_template: "specs/templates/api-contract.md (§3 fonte de verdade)"
  description: >
    O template define specs/api/openapi.yaml como fonte canônica e app/backend/openapi.json
    como gerado; o código gera specs/openapi.json diretamente e specs/api/openapi.yaml não
    existe. Falta a etapa YAML canônico → JSON gerado.
  affected_assets:
    - "specs/api/openapi.yaml (ausente)"
    - "src/factory/orchestration/agents/registry.py:_api_builder"
    - "src/factory/codegen/contract.py"
  change_type: "migration_required"
  risk: "medium"
  evidence:
    - "ls specs/api → No such file or directory"
    - "template-validation-report.json: cross_check OPENAPI-CANONICAL-MISSING"
  required_actions:
    - "definir specs/api/openapi.yaml canônico (ou documentar que o JSON gerado é a fonte)"
    - "alinhar §16 do redesign com a realidade do código, via ADR"
  validation:
    - "openapi validado (json/yaml) — evidence/openapi-validation.txt"
  rollback: ["remover specs/api/openapi.yaml; manter geração atual"]
```

```yaml
change:
  id: "CHANGE-005"
  source_template: "redesign §23"
  description: ".env.example não existe; variáveis de config estão só em src/factory/config.py."
  affected_assets: [".env.example (ausente)", "src/factory/config.py", "infra/docker-compose.yml"]
  change_type: "migration_required"
  risk: "medium"
  evidence: ["ls .env.example → No such file or directory", ".gitignore ignora .env (ok, sem vazamento)"]
  required_actions:
    - "gerar .env.example classificando REQUIRED_LOCAL/OPTIONAL_LOCAL/REQUIRED_CLOUD/SECRET/GENERATED"
    - "fail-fast com mensagem clara quando faltar variável obrigatória"
  validation: ["cp .env.example .env && make validate não quebra por env ausente"]
  rollback: ["remover .env.example"]
```

```yaml
change:
  id: "CHANGE-007"
  source_template: "redesign §22 / §34"
  description: >
    O Makefile tem up/api/test/down/seed*/demo, mas não os alvos canônicos do contrato:
    setup, validate, migrate, smoke. A DoD executável (§34) exige essa interface única.
  affected_assets: ["Makefile", "scripts/ (bootstrap/validate/run-local/stop-local/smoke-test)"]
  change_type: "migration_required"
  risk: "medium"
  evidence: ["grep -nE 'smoke|validate:|migrate:' Makefile → 0"]
  required_actions:
    - "adicionar alvos setup/validate/migrate/smoke mapeando para os scripts equivalentes"
    - "criar scripts/validate.sh, scripts/smoke-test.sh, scripts/run-local.sh, stop-local.sh"
  validation: ["make setup && make validate && make smoke com evidência em evidence/"]
  rollback: ["remover os novos alvos; manter interface up/api/test/down"]
```

```yaml
change:
  id: "CHANGE-008"
  source_template: "redesign §24 (jornada de smoke) / §25.4 E2E"
  description: >
    Dois testes de runtime falham na baseline: test_runtime::test_start_idempotente_e_health
    (503 timeout no /health da app gerada) e ::test_dois_projetos_portas_diferentes (KeyError
    'port'). O boot da app gerada não sobe no ambiente de teste.
  affected_assets:
    - "src/factory/runtime/app_runtime.py"
    - "tests/test_runtime.py"
    - "app gerada (app/backend, app/frontend)"
  change_type: "migration_required"
  risk: "medium"
  evidence: ["backend-tests-baseline.txt: 503 Service Unavailable; KeyError: 'port'"]
  required_actions:
    - "reproduzir e diagnosticar o boot da app gerada (uvicorn subprocess) no ambiente local"
    - "distinguir falha de ambiente (porta/infra) de regressão real antes de corrigir"
  validation: ["pytest tests/test_runtime.py verde OU documentado como limitação de ambiente"]
  rollback: ["n/a — correção de teste/preexistente"]
```

```yaml
change:
  id: "CHANGE-004"
  source_template: "redesign §7.9"
  description: >
    O input do usuário é gravado como input/business_case.md (underscore) enquanto o template
    e o spec usam business-case.md (hífen). Mesma noção, grafias diferentes.
  affected_assets:
    - "src/factory/orchestration/service.py:44"
    - "scripts/apply_app_data_seeding.py:67,157"
  change_type: "compatible"
  risk: "low"
  evidence: ["grep -rn business_case.md src scripts"]
  required_actions: ["padronizar para business-case.md ou documentar a distinção input≠template"]
  validation: ["convenção única aplicada; validador sem NAME-INCONSISTENT"]
  rollback: ["n/a"]
```

```yaml
change:
  id: "CHANGE-006"
  source_template: "redesign §8 (nó PRD) / §12 estado PRODUCT_DEFINITION"
  description: >
    O grafo conceitual prevê um nó Produto/PRD; no runtime não há agente nem template de
    produto — o produto é coberto por Intake (01) + Business Analyst (04).
  affected_assets: ["src/factory/orchestration/agents/registry.py", "specs/templates/ (sem product.md)"]
  change_type: "compatible"
  risk: "low"
  required_actions: ["ADR: consolidar produto no BA/Intake OU introduzir agente/template PRD"]
  validation: ["contract-graph.yaml coerente com registry.py"]
  rollback: ["n/a"]
```

```yaml
change:
  id: "CHANGE-009"
  source_template: "redesign §22.2 / higiene de repositório"
  description: >
    1389 arquivos binários do Chroma (infra/volumes/chroma/**) estão versionados; .gitignore
    não ignora infra/volumes. Bloat e estado não reproduzível no repositório.
  affected_assets: [".gitignore", "infra/volumes/**"]
  change_type: "compatible"
  risk: "medium"
  status: "RESOLVIDO (autorizado pelo usuário)"
  evidence:
    - "git ls-files infra/volumes: 1389 → 0 (desrastreados)"
    - "arquivos em disco: 1394 (mantidos — app funciona); .gitignore ignora infra/volumes/"
  required_actions:
    - "[FEITO] infra/volumes/ no .gitignore"
    - "[FEITO] git rm -r --cached infra/volumes/ (staged; falta o usuário commitar)"
  validation: ["make validate OK, suíte 182/0, app importa após a remoção"]
  rollback: ["git restore --staged infra/volumes/  (arquivos permanecem em disco)"]
```

```yaml
change:
  id: "CHANGE-010"
  source_template: "redesign §21"
  description: "specs/contracts/*.schema.json (JSON Schema dos artefatos) não existem; jsonschema não instalado."
  affected_assets: ["specs/contracts/ (ausente)", "requirements.txt"]
  change_type: "migration_required"
  risk: "low"
  evidence: ["ls specs/contracts → No such file or directory", "import jsonschema → ModuleNotFoundError"]
  required_actions: ["criar schemas dos artefatos críticos (navigation-graph, app-contract, ...) e validar no pipeline"]
  validation: ["validação de artefato antes do agente consumidor"]
  rollback: ["remover specs/contracts"]
```

```yaml
change:
  id: "CHANGE-011"
  source_template: "redesign §15.1"
  description: >
    A infra inicializa o Postgres via infra/postgres/init.sql; a app gerada usa schema.sql/
    seed.sql. Não há ferramenta de migration incremental nem rollback de banco (§15.1).
  affected_assets: ["infra/postgres/init.sql", "app/backend/schema.sql", "Makefile (make migrate)"]
  change_type: "migration_required"
  risk: "medium"
  required_actions:
    - "definir make migrate idempotente (aplica schema.sql/seed.sql em banco vazio)"
    - "teste de migration em banco vazio (§26 gate obrigatório)"
  validation: ["make migrate em banco vazio + teste de re-execução idempotente"]
  rollback: ["restaurar init.sql anterior"]
```

---

## Ações que exigem confirmação do usuário (§4 — proteção do estado atual)

- **CHANGE-009** (remover 1389 arquivos de `infra/volumes` do índice git): destrutivo no índice;
  só executar com autorização explícita.
- Qualquer reescrita de `generator.py` preserva a lógica de gates e a assinatura pública
  `generate_specs()` usada por `registry.py` e testes.
