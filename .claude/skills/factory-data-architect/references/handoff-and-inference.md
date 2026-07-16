# Handoff, validação e inferência

## Entradas obrigatórias

Receber um `data-ai-architecture-work-package-contract` versionado do Project Manager.

Receber referências para: `project-baseline`; business-analysis; `business-decision-catalog`;
`data-requirements-spec`; `prediction-requirements`; `genai-inference-requirements`;
`optimization-requirements`; ux-design; `api-consumer-requirements`; solution-architecture;
`capacity-model`; `security-architecture`; `raid-log`; `decision-log`; arquitetura e schemas
existentes; catálogo de dados; contratos existentes; modelos existentes.

## Validação do handoff

Validar: casos de uso; decisões; consumidores; fontes; owners; volume; frequência; latência;
histórico; classificação; residência; retenção; qualidade; integrações; IA; ambientes;
segurança; custos; migração; critérios de aceite.

Estados: `data_handoff_accepted` · `data_handoff_conditionally_accepted` ·
`data_handoff_returned` · `data_handoff_blocked`.

## Tratamento de lacunas

Quando informação não crítica estiver ausente, inferir opção provisória:

```yaml
data_architecture_inference:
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

**Bloquear** quando faltar informação crítica sobre: autorização de uso; dados pessoais ou
sensíveis; residência; retenção obrigatória; owner; sistema de registro; target de IA;
definição temporal; integração indispensável; restrição regulatória.
