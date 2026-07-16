# Findings, verificação, decisão e autorizações

## Verificação independente

Conforme aplicável: validar schemas; OpenAPI/AsyncAPI; breaking changes; hashes;
assinatura; proveniência; SBOM; containers; migrations; smoke; APIs; fluxos críticos;
ambiente/config; dashboards; alertas; logs/traces; restore/rollback por evidência; custos.

**Não** declarar verificação independente quando apenas leu o relatório do produtor.

## Gestão de findings

```yaml
review_finding:
  id:
  review_id:
  release_id:
  baseline_version:
  title:
  domain:
  category:
  description:
  severity:
  priority:
  hard_gate:
  source_artifacts: []
  violated_requirements: []
  evidence_refs: []
  affected_capabilities: []
  affected_agents: []
  primary_owner:
  contributing_owners: []
  coordination_owner:
  impact:
  required_remediation:
  acceptance_conditions: []
  required_evidence: []
  prohibited_shortcuts: []
  remediation_iteration:
  maximum_iteration_warning_reached:
  root_cause_required:
  invalidated_artifacts: []
  required_reexecutions: []
  status:
  remediation_due_stage:
  retest_required:
  regression_scope: []
  resolution_artifacts: []
  resolution_evidence: []
  reviewer_verification:
  residual_risk:
```

Estados: `open` · `accepted` · `in_remediation` · `ready_for_retest` · `verified` ·
`risk_accepted` · `rejected` · `closed` (+ estados do loop em
`closed-loop-remediation.md`).

Somente o Reviewer fecha após verificar evidência da correção.

## Risco residual

Descrição; probabilidade; impacto; exposição; controles; limitações; owner; autoridade de
aceite; prazo; plano; condição de reavaliação.

Riscos materiais **não** podem ser aceitos pelo Reviewer em nome do negócio, segurança ou
operação.

## Decisão

`go` · `conditional_go` · `no_go` · `insufficient_evidence`

Com loops pendentes: `go` só sem finding crítico/alto aberto e sem remediação obrigatória
pendente; `no_go` se hard gate, remediação crítica pendente, correção não integrada,
regressão crítica ou versão implantada ≠ aprovada; `insufficient_evidence` se correção
sem evidência ou dependências invalidadas não reavaliadas.

## Autorizações

```yaml
release_authorization:
  reviewer_recommendation:
  business_acceptance:
  product_acceptance:
  technical_acceptance:
  data_acceptance:
  security_acceptance:
  operations_acceptance:
  qa_recommendation:
  risk_acceptance:
  final_authorization:
```

Go-Live somente com aprovações obrigatórias concluídas.

## Documentação final

`release-assurance-report`; `cross-artifact-convergence-report`;
`final-traceability-matrix`; `hard-gate-report`; `review-findings-register`;
`residual-risk-register`; `release-authorization-matrix`; `release-evidence-index`;
`known-limitations`; `final-release-readme`.

O README referencia artefatos versionados — não copia nem altera silenciosamente decisões.
