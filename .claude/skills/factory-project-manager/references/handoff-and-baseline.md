# Handoff do Intake e baseline do projeto

## Entradas obrigatórias do Intake

Receber um `handoff-contract` versionado contendo referências para:

- `intake-assessment`
- `intake-package`
- `open-questions`
- `assumptions-and-decisions-log`
- `requirements-traceability-baseline`
- `inference-summary`
- `recommended-path`
- `blockers`
- `pending-validations`

### Campos mínimos obrigatórios

```yaml
project_id:
schema_version:
intake_version:
demand_type:
current_maturity:
target_maturity:
decision:
objectives:
scope:
stakeholders:
risks:
dependencies:
blockers:
inferences:
pending_validations:
recommended_agents:
recommended_skills:
```

## Validação de recebimento

Antes de planejar, validar:

1. compatibilidade do schema;
2. identificação da demanda;
3. decisão do Intake;
4. estágio de maturidade;
5. existência de Product Owner ou autoridade equivalente;
6. objetivo e resultado esperados;
7. fronteiras mínimas do escopo;
8. hard blockers;
9. riscos críticos;
10. contradições;
11. inferências de baixa confiança;
12. validações pendentes;
13. agentes e skills sugeridos;
14. artefato esperado ao final do próximo estágio.

### Resultado da validação

- `handoff_accepted`
- `handoff_conditionally_accepted`
- `handoff_returned`
- `handoff_blocked`

## Tratamento de intake incompleto

Pode avançar com informações incompletas quando:

- o Intake marcou explicitamente as informações como inferidas ou assumidas;
- a decisão for reversível;
- o risco estiver dentro da tolerância;
- o trabalho planejado não depender da confirmação;
- existir responsável e data para validação;
- o plano indicar a condição de continuidade.

### Distinções obrigatórias

| Classificação | Significado |
|---|---|
| `confirmed_baseline` | Confirmado com evidência ou aprovação |
| `provisional_baseline` | Adotado provisoriamente, sujeito a validação |
| `planning_assumption` | Premissa de planejamento explícita |
| `pending_decision` | Aguardando decisão humana |
| `blocking_unknown` | Desconhecido bloqueante |

Inferências **não** podem ser convertidas em baseline confirmada sem evidência ou aprovação.

## Baseline do projeto

Criar e versionar um `project-baseline` contendo:

- problema;
- objetivos;
- KPIs;
- escopo incluído;
- escopo excluído;
- MVP;
- entregáveis;
- stakeholders;
- papéis;
- restrições;
- premissas;
- dependências;
- riscos;
- milestones;
- critérios de sucesso;
- critérios de aceite;
- orçamento ou limite de custo;
- capacidade;
- data da baseline;
- responsáveis pela aprovação.

### Estados da baseline

`draft` · `provisional` · `approved` · `superseded` · `closed`

Não alterar a baseline sem registrar a mudança correspondente.
