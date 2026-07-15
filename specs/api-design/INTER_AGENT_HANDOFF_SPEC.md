# Inter-Agent Handoff Specification

## 1. Propósito

Definir como o agente API Designer colabora com outros agentes sem perda de contexto.

## 2. Contrato de handoff

Cada handoff deve conter:

- contexto;
- objetivo;
- entradas;
- saídas esperadas;
- decisões já tomadas;
- restrições;
- riscos;
- arquivos relacionados;
- critérios de aceite;
- perguntas pendentes.

## 3. Formato padrão

```markdown
# Handoff: <Origem> → <Destino>

## Contexto

## Objetivo

## Entradas

## Decisões já tomadas

## Tarefas para o agente destino

## Critérios de aceite

## Riscos e pontos de atenção

## Arquivos relevantes

## Perguntas pendentes
```

## 4. Regras

- Handoff não deve conter ambiguidade crítica sem marcação explícita.
- Handoff deve separar fato, hipótese e decisão.
- Handoff deve indicar bloqueios.
- Handoff deve indicar dono da próxima ação.
- Handoff deve preservar nomes de endpoints, schemas e arquivos.

## 5. Handoff de saída do API Designer

Sempre inclua:

- contrato;
- endpoints;
- schemas;
- erros;
- segurança;
- testes;
- observabilidade;
- breaking changes;
- changelog.
