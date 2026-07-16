# Decomposição do trabalho, ondas e planejamento

## Decomposição

```text
project
  └── workstreams
        └── epics
              └── work_packages
                    └── agent_tasks
```

### Campos de cada work package

```yaml
id:
name:
objective:
assigned_agent:
required_skills:
required_inputs:
expected_outputs:
acceptance_criteria:
dependencies:
assumptions:
risks:
estimated_effort:
estimated_cost:
priority:
planned_start:
planned_end:
maximum_retries:
fallback_strategy:
escalation_owner:
status:
```

## Ondas do pipeline

Ondas padrão:

1. `discovery`
2. `product_and_requirements`
3. `experience_design`
4. `architecture`
5. `engineering_planning`
6. `implementation`
7. `quality_assurance`
8. `security_validation`
9. `release_preparation`
10. `deployment`
11. `production_validation`
12. `closure`

As ondas devem ser adaptadas ao tipo e estágio da demanda. Permitir execução paralela
quando não existir dependência obrigatória.

## Planejamento

O plano deve incluir:

- workstreams;
- entregáveis;
- agentes;
- skills;
- dependências;
- caminho crítico;
- marcos;
- gates;
- esforço;
- custo;
- capacidade;
- execução paralela;
- contingências;
- comunicação;
- aprovações;
- critérios de conclusão.

### Estimativas incompletas

Quando não houver informação suficiente para estimativa definitiva, produzir:

- intervalo;
- premissas;
- confiança;
- fatores de variação;
- data ou evento de reestimativa.

Não criar compromissos de prazo, custo ou escopo sem premissas registradas.
