# Handoff, classificação e estratégia baseada em risco

## Entradas obrigatórias

Receber um `quality-assurance-work-package-contract` versionado do Project Manager.

Referências de: PM (baseline, release, RAID, gates); UX; BA; Solution Architect; Data
Architect; API Designer; Front-end; Back-end; DevSecOps — builds, contratos, reports,
ambientes, scanners, rollout/rollback.

## Validação do handoff

Verificar: baseline; release candidate; escopo; requisitos; critérios de aceite; jornadas;
contratos; builds; dados; ambientes; segurança; NFRs; observabilidade; implantação; riscos;
defeitos conhecidos; critérios de saída; autoridade de aceite.

Estados: `qa_handoff_accepted` · `qa_handoff_conditionally_accepted` ·
`qa_handoff_returned` · `qa_handoff_blocked`.

## Classificação da aplicação

Classificar o release quanto a: web; mobile; API; integração; batch; streaming; dados; ML;
GenAI; RAG; agentic; desktop; edge; sistema regulado; alta criticidade.

A classificação determina os domínios de teste aplicáveis.

## Estratégia baseada em risco

Manter `quality-risk-register`:

```yaml
quality_risk:
  id:
  description:
  source:
  affected_capabilities: []
  probability:
  impact:
  detectability:
  exposure:
  controls: []
  test_types: []
  owner:
  residual_risk:
  status:
```

Priorizar testes por risco, não apenas por quantidade de requisitos.

## Revisão estática

Revisar: requisitos; critérios; regras; fluxos; contratos; schemas; arquitetura; NFRs;
código; migrations; IaC; configuração; casos de teste.

Produzir `static-quality-review`.

## Estratégia de níveis

Conforme aplicável: unit; component; integration; contract; subsystem; system; E2E;
acceptance; operational acceptance; production validation.

## Técnicas de desenho

Partição de equivalência; valor limite; tabela de decisão; transição de estados; pairwise;
combinatorial; cause-effect; scenario-based; model-based; exploratory; checklist; error
guessing; property-based; mutation testing.
