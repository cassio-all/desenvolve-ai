# Handoff, conflitos e inferência

## Entradas obrigatórias

Receber um `backend-development-work-package-contract` versionado do Project Manager.

### Project Manager
`project-baseline`; `delivery-plan`; `backend-work-package`; `raid-log`; `decision-log`;
`change-log`; `quality-gates`; `release-plan`.

### Business Analyst
`functional-requirements-spec`; `business-rules-catalog`; `business-decision-catalog`;
`backend-business-capability-map`; `business-acceptance-spec`;
`business-traceability-matrix`; processos e workflows.

### UX/UI
`user-journeys`; `screen-specifications`; `interaction-contracts`;
`backend-capability-map`; `api-consumer-requirements`; fluxos alternativos e excepcionais.

### Solution Architect
`solution-architecture`; `component-bill-of-materials`; `service-boundaries`;
`integration-architecture`; `security-architecture`; `identity-access-architecture`;
`operational-architecture`; `capacity-model`; `deployment-topology`; architecture ADRs.

### Data Architect
`conceptual-data-model`; `logical-data-model`; `physical-data-model`;
`persistence-architecture`; `backend-persistence-contract`; `data-contracts`;
`event-catalog`; `data-security-architecture`; `schema.sql`; migration requirements.

### API Designer
`backend-api-provider-contract`; OpenAPI; AsyncAPI; GraphQL; Protobuf; webhooks; event
schemas; `api-error-catalog`; `api-security-matrix`; `api-compatibility-policy`;
`contract-test-plan`; mocks e exemplos.

### Front-end
`frontend-api-consumption-contract`; `frontend-api-binding-matrix`; consumer-driven
contracts; `frontend-error-mapping`; async UI flows; operações, filtros, buscas,
paginação, uploads e real time efetivamente utilizados.

## Validação do handoff

Verificar: baseline; capacidades; requisitos; regras; workflows; operações; schemas; dados;
persistência; integrações; eventos; segurança; NFRs; observabilidade; ambientes; testes;
implantação; critérios de aceite; dependências; release.

Estados: `backend_handoff_accepted` · `backend_handoff_conditionally_accepted` ·
`backend_handoff_returned` · `backend_handoff_blocked`.

## Tratamento de conflitos

Manter `backend-specification-conflict-log`. Cada conflito: fontes; descrição; impacto;
operações; dados; alternativas; recomendação; owner da decisão; status.

**Não** escolher silenciosamente entre especificações conflitantes.

## Tratamento de lacunas

Pode inferir decisões internas, locais e reversíveis (nomes de classes, organização
interna, detalhes de implementação, algoritmos equivalentes sem alterar comportamento
externo).

```yaml
backend_inference:
  id:
  domain:
  proposed_value:
  rationale:
  evidence_refs: []
  confidence:
  impact_if_wrong:
  validation_owner:
  status:
```

**Não** inferir silenciosamente: regra de negócio; permissão; contrato; classificação;
transação crítica; consistência; retenção; obrigação regulatória.
