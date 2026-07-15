# Spec: Non-Functional Requirements

## NFRs mínimos para qualquer solução

| Categoria | Pergunta | Métrica exemplo |
|---|---|---|
| Disponibilidade | Quanto precisa ficar online? | 99.5%, 99.9% |
| Latência | Tempo máximo por operação? | p95 < 500 ms |
| Throughput | Carga esperada? | 100 req/s, 10k eventos/h |
| Resiliência | Como falha? | RTO/RPO, retry, circuit breaker |
| Segurança | Quem acessa o quê? | MFA, RBAC, ABAC |
| Privacidade | Há dados pessoais? | classificação, retenção, masking |
| Observabilidade | Como diagnosticar? | logs, métricas, traces, dashboards |
| Operação | Como deploya e reverte? | blue/green, canary, rollback |
| Custo | Qual limite? | custo por usuário/transação/inferência |
| Testabilidade | Como prova que funciona? | contrato, carga, E2E, avaliação IA |
| Escalabilidade | Como cresce? | horizontal, filas, particionamento |
| Manutenibilidade | Como evolui? | modularidade, ADRs, versionamento |

## Template

```text
NFR:
Motivo:
Métrica:
Ambiente:
Prioridade:
Estratégia arquitetural:
Como validar:
```
