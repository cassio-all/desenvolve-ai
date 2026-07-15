# Requisitos Não Funcionais e Quality Attributes

## Catálogo mínimo

| Atributo | Pergunta |
|---|---|
| Disponibilidade | Quanto tempo a solução precisa ficar disponível? |
| Resiliência | O que acontece quando dependências falham? |
| Performance | Qual latência aceitável por operação? |
| Escalabilidade | Como cresce usuários, dados e carga? |
| Segurança | Quem pode acessar o quê? |
| Privacidade | Que dados são sensíveis? |
| Observabilidade | Como detectar, diagnosticar e auditar? |
| Manutenibilidade | Como evoluir sem quebrar? |
| Testabilidade | Como validar comportamento e regressões? |
| Portabilidade | Deve rodar local, cloud, híbrido ou mobile? |
| Custo | Qual custo máximo por usuário, transação ou inferência? |
| Sustentabilidade | Há consumo computacional excessivo? |

## Template de cenário de qualidade

```text
Atributo:
Fonte do estímulo:
Estímulo:
Ambiente:
Artefato afetado:
Resposta esperada:
Métrica:
```

Exemplo:

```text
Atributo: Resiliência
Fonte do estímulo: API externa indisponível
Estímulo: timeout em chamadas de pagamento
Ambiente: horário de pico
Artefato afetado: checkout
Resposta esperada: circuito abre, fila de compensação registra evento, usuário recebe status claro
Métrica: 99% dos erros tratados sem perda de pedido
```
