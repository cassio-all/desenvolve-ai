# Automação, evidências, defeitos e veredito

## Automação

Definir: pirâmide; ownership; frameworks; execução; paralelismo; isolamento; flakiness
policy; retries permitidos; manutenção; evidências; integração CI/CD.

Produzir `test-automation-architecture`. Não ocultar flakiness com retries. Automação ≠
qualidade.

## Gestão de dados de teste

Synthetic data; masking; seeds; fixtures; reset; isolation; versioning; retention; privacy;
ownership.

Produzir `test-data-management-plan`.

## Gestão de ambientes

Ambientes; versões; configurações; dependencies; mocks; health; data state; observability;
owner.

Produzir `test-environment-readiness-report`.

## Gestão de defeitos

```yaml
defect:
  id:
  title:
  description:
  classification: product | test | environment | data | specification
  severity:
  priority:
  affected_version:
  environment:
  preconditions:
  steps:
  expected:
  actual:
  evidence_refs: []
  related_requirements: []
  related_tests: []
  suspected_component:
  owner:
  reproducibility:
  workaround:
  status:
```

## Evidências

Produzir `test-evidence-manifest`. Cada execução: test case; release; build; environment;
dataset; executor; timestamp; result; logs; screenshots; videos; traces; metrics; linked
defects.

## Estados de execução

`planned` · `implemented` · `queued` · `running` · `passed` · `failed` · `skipped` ·
`blocked` · `inconclusive` · `not_applicable`

Não tratar `blocked` como aprovado.

## Veredito

Por escopo e por release:

- `go`
- `conditional_go`
- `no_go`
- `insufficient_evidence`

Considerar: cobertura; defeitos; criticidade; evidência; riscos residuais; testes
bloqueados; requisitos não testados; aprovação de risco.

Riscos aceitos devem ter autoridade identificada.
