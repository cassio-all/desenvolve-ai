# Handoff, validação e inferência

## Entradas obrigatórias

Receber um `api-design-work-package-contract` do Project Manager.

Receber referências versionadas para: `project-baseline`; `functional-requirements-spec`;
`business-rules-catalog`; `business-decision-catalog`; `api-capability-requirements`;
`business-acceptance-spec`; `navigation-graph`; `screen-specifications`;
`interaction-contracts`; `api-consumer-requirements`; solution-architecture;
`service-boundaries`; `integration-architecture`; `security-architecture`;
`quality-attribute-scenarios`; `capacity-model`; `logical-data-model`;
`canonical-data-model`; `data-contracts`; `data-api-requirements`; `event-catalog`;
`data-classification`; `raid-log`; `decision-log`.

## Validação do handoff

Antes de desenhar, validar: capacidades; consumidores; provedores; interações; fronteiras;
ownership; regras; dados; segurança; NFRs; sincronismo; eventos; erros; versionamento;
critérios de aceite; agentes consumidores.

Estados: `api_handoff_accepted` · `api_handoff_conditionally_accepted` ·
`api_handoff_returned` · `api_handoff_blocked`.

## Tratamento de lacunas

Pode inferir decisões reversíveis e de baixo risco:

```yaml
api_design_inference:
  id:
  domain:
  proposed_value:
  rationale:
  evidence_refs: []
  confidence:
  impact_if_wrong:
  validation_owner:
  required_by_stage:
  status:
```

**Não** inferir silenciosamente: permissão; classificação; regra de negócio; consentimento;
ownership; obrigação regulatória; exposição externa; garantia transacional.

Divergências de regras, jornada, fronteiras, ownership, modelo canônico ou arquitetura de
implantação devem ser devolvidas ao agente proprietário e coordenadas pelo Project Manager.
