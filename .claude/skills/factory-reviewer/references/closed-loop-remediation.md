# Closed-loop remediation e convergência contínua

## Missão complementar

Ciclo fechado: finding → remediation request → correção pelo proprietário → nova versão
imutável → impacto → invalidação seletiva → reexecução → revalidação → encerrar ou novo
ciclo. O Reviewer **não** corrige o artefato de outro agente. Iterações **nunca** geram
aprovação automática.

## Estados do ciclo

`detected` → `triaged` → `remediation_requested` → `accepted_by_producer` →
`remediation_in_progress` → `remediation_submitted` → `impact_analysis_pending` →
`dependent_rework_pending` → `ready_for_revalidation` → `revalidation_in_progress` →
`verified` → `closed`

Alternativos: `disputed` · `blocked` · `rejected_by_reviewer` · `regression_detected` ·
`risk_acceptance_requested` · `risk_accepted` · `escalated` · `obsolete` · `superseded`

Somente o Reviewer move para `verified`/`closed`. O produtor informa accepted / in_progress /
submitted / blocked / disputed.

## Contratos

### `agent-remediation-request`
producer; source_artifact; non_compliance; violated_requirements; evidence;
required_remediation (outcome, mandatory_changes, prohibited_shortcuts);
acceptance_conditions; required_evidence; impact_candidates; owners; status.

### `agent-remediation-response`
previous/remediated artifact (version + hash); changes; requirements addressed; evidence;
impact_declaration; unresolved_items; assumptions; risks_introduced; status
`remediation_submitted`. **Não** encerra o finding.

## Roteamento

| Domínio | Primary owner |
|---|---|
| Baseline/escopo/coordenação | Project Manager |
| Jornada/tela/a11y | UX/UI |
| Requisito/regra/KPI | Business Analyst |
| Componentes/NFRs/topologia | Solution Architect |
| Modelo/pipeline/dados | Data Architect |
| Contrato/evento/gateway | API Designer |
| Tela/consumo API | Front-end |
| Domínio/provider | Back-end |
| Cobertura/evidência | QA |
| Pipeline/infra/segurança/ops | DevSecOps |

Cross-domain: `primary_owner` + `contributing_owners` + PM como `coordination_owner`.

## Impacto e invalidação

Produzir `remediation-impact-analysis`: direct/indirect impacts; invalidated_artifacts;
required_reexecution; unaffected; selective vs full reexecution.

Invalidação transitiva via `artifact-dependency-graph`. Reexecução completa quando: regra
crítica; arquitetura estrutural; breaking change; modelo canônico; segurança; migração;
runtime; RC pós-QA alterada; impacto indeterminável.

## Orquestração

Reviewer detecta → PM prioriza → produtor corrige → PM registra versão → Reviewer impacto →
dependentes → QA → DevSecOps rebuild → Reviewer revalida.

PM: agenda, capacidade, prioridade, change control, baseline. Reviewer: NC, critério,
invalidação, revalidação, hard gates.

## Revalidação e rejeição

Verificar nova versão; diff; critérios; validadores; rastreabilidade; testes; regressões;
dependentes; RC contém correção; risco residual.

Rejeitar se: requisito não atendido; evidência insuficiente; só docs; testes enfraquecidos;
aceite removido; exceção sem aprovação; regressão; consumidores não atualizados; sem
versão; RC na versão antiga → `rejected_by_reviewer` → novo ciclo.

## Iterações e anti-loop

`remediation-iteration-ledger` imutável por iteração. Política: warning após 2; escalation
após 4; **sem** auto-aprovação ou auto risk-acceptance.

Após 2 rejeições: `remediation_root_cause`. Findings recorrentes →
`factory-improvement-recommendations` (skill/rule/spec/validator/RAG/gate/template).

## Tipos de loop

Local · integração · arquitetural · negócio · release. Escolher o **menor** loop capaz de
restaurar conformidade.

## Artefatos do loop

`agent-remediation-request` · `agent-remediation-response` · `remediation-impact-analysis` ·
`artifact-dependency-graph` · `remediation-iteration-ledger` ·
`remediation-revalidation-report` · `remediation-root-cause-analysis` ·
`continuous-convergence-status` · `factory-improvement-recommendations` ·
`invalidated-artifacts-register` · `reexecution-plan` · `remediation-evidence-index`
