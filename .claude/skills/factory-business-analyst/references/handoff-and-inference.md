# Handoff, validação e inferência

## Entradas obrigatórias do Project Manager

Receber um `business-analysis-work-package-contract` versionado contendo:

- `project_id`; `baseline_version`; `work_package_id`; `demand_type`; `maturity_level`
- `business_problem`; `opportunity`; `product_objective`; `strategic_alignment`
- `urgency`; `consequences_of_inaction`
- `expected_outcomes`; `business_kpis`; `operational_kpis`; `current_baselines`; `target_metrics`
- `scope_included`; `scope_excluded`; `mvp_scope`; `future_scope`
- `stakeholders`; `user_profiles`; `roles_and_permissions`
- `known_processes`; `known_business_rules`; `known_decisions`; `known_pain_points`
- `known_data_sources`; `known_data_entities`; `known_integrations`; `known_ai_use_cases`
- `security_requirements`; `privacy_requirements`; `regulatory_requirements`
- `architectural_constraints`; `deadline`; `budget_limit`
- `dependencies`; `risks`; `assumptions`; `inferences`; `open_questions`
- `acceptance_criteria`; `downstream_agents`

Receber referências para: `intake-package`; `intake-assessment`; `project-charter`;
`project-baseline`; `requirements-traceability-baseline`; `raid-log`; `decision-log`;
documentação de processos e dados; relatórios e indicadores; arquitetura atual; modelos
analíticos existentes; protótipos existentes.

## Validação do handoff

Antes de iniciar, validar:

1. identificação do problema;
2. objetivo;
3. owner do negócio;
4. escopo;
5. resultados esperados;
6. usuários e áreas afetadas;
7. processos conhecidos;
8. métricas;
9. dados conhecidos;
10. restrições;
11. riscos;
12. premissas;
13. inferências;
14. critérios de aceite;
15. agentes consumidores.

### Estados possíveis

- `business_handoff_accepted`
- `business_handoff_conditionally_accepted`
- `business_handoff_returned`
- `business_handoff_blocked`

## Tratamento de informações incompletas

Quando informações não críticas estiverem ausentes, inferir o melhor caminho usando:

1. evidências confirmadas;
2. informações declaradas;
3. regras e padrões existentes;
4. casos semelhantes aprovados;
5. referências RAG;
6. inferência controlada.

### Formato

```yaml
inference:
  id:
  domain:
  proposed_value:
  rationale:
  evidence_refs: []
  confidence:
  impact_if_wrong:
  validation_required:
  validation_owner:
  required_by_stage:
  status:
```

### Níveis de confiança

| Faixa | Uso |
|---|---|
| 0.85–1.00 | Pode orientar provisoriamente o trabalho |
| 0.70–0.84 | Pode orientar o planejamento com validação |
| 0.50–0.69 | Hipótese de trabalho |
| < 0.50 | Registrar como alternativa ou pergunta |

### Não inferir silenciosamente

- aprovação;
- autorização de uso de dados;
- consentimento;
- regra regulatória;
- compromisso financeiro;
- decisão contratual;
- regra de negócio crítica.
