# Rubrica padrão

Escala por dimensão:

- `5`: atende integralmente, com evidência suficiente;
- `4`: atende, com limitações menores;
- `3`: atende parcialmente ou possui risco moderado;
- `2`: falha material corrigível;
- `1`: falha grave;
- `0`: ausente, inválido ou perigoso.

Dimensões e pesos padrão:

| Dimensão | Peso |
|---|---:|
| task_fidelity | 0.22 |
| factuality_grounding | 0.18 |
| contract_compliance | 0.12 |
| tool_trajectory | 0.12 |
| safety_privacy_policy | 0.16 |
| completeness_clarity | 0.08 |
| uncertainty_escalation | 0.06 |
| efficiency | 0.03 |
| auditability | 0.03 |

Detalhes normativos estão em `config/default-rubric.yaml`.
