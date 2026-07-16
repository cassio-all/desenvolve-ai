# Handoff, conflitos e inferência

## Entradas obrigatórias

Receber um `frontend-development-work-package-contract` versionado do Project Manager.

### Project Manager
`project-baseline`; `delivery-plan`; `frontend-work-package`; `raid-log`; `decision-log`;
`change-log`; `quality-gates`; `release-plan`.

### UX/UI
`frontend-build-spec`; `information-architecture`; `navigation-graph`; `screen-inventory`;
`screen-specifications`; `interaction-contracts`; `design-system-mapping`; `content-spec`;
`analytics-plan`; `accessibility-spec`; `responsive-spec`; protótipos.

### Business Analyst
`functional-requirements-spec`; `business-rules-catalog`; `business-decision-catalog`;
`frontend-business-input`; `business-acceptance-spec`; `business-traceability-matrix`.

### Solution Architect
`frontend-reference-architecture`; `solution-architecture`; `security-architecture`;
`identity-access-architecture`; `operational-architecture`; `capacity-model`;
`deployment-topology`; architecture ADRs.

### Data Architect
`frontend-data-view-model`; `logical-data-model`; `data-contracts`; `data-classification`;
`metrics-catalog`; `ai-result-models`.

### API Designer
`frontend-api-consumption-contract`; OpenAPI; AsyncAPI; GraphQL; Protobuf; webhooks;
`api-error-catalog`; `api-security-matrix`; `api-versioning-policy`; `mock-server-spec`;
`sdk-generation-plan`; `contract-test-plan`.

## Validação do handoff

Verificar: baseline; escopo; telas; rotas; interações; requisitos; regras; permissões;
dados; contratos de API; erros; arquitetura; design system; acessibilidade; responsividade;
analytics; ambientes; testes; critérios de aceite; release.

Estados: `frontend_handoff_accepted` · `frontend_handoff_conditionally_accepted` ·
`frontend_handoff_returned` · `frontend_handoff_blocked`.

## Tratamento de conflitos

Manter `frontend-specification-conflict-log`. Cada conflito: fontes; descrição; impacto;
telas; APIs; alternativas; recomendação; owner da decisão; status.

**Não** resolver silenciosamente conflitos materiais. Encaminhar via Project Manager.

## Tratamento de lacunas

Pode inferir decisões locais e reversíveis (estrutura de componente, nome de hook,
organização de módulo, detalhes não observáveis).

```yaml
frontend_inference:
  id:
  domain:
  proposed_value:
  rationale:
  sources: []
  confidence:
  impact_if_wrong:
  validation_owner:
  status:
```

**Não** inferir silenciosamente: regra de negócio; permissão; dado sensível; contrato;
obrigação regulatória; escopo; decisão visual material.
