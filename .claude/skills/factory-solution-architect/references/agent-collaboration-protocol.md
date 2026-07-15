# Protocolo de Colaboração Multiagente

## Objetivo

Evitar delegações vagas. Todo subagente deve receber um contrato claro de trabalho.

## Prompt de delegação recomendado

```text
Você é o agente [NOME].

Contexto:
[contexto do negócio, solução, restrições e estado atual]

Objetivo da sua análise:
[pergunta específica]

Escopo:
[incluir o que deve analisar]

Fora de escopo:
[o que não deve analisar]

Artefatos disponíveis:
[arquivos, specs, diagramas, código, decisões]

Restrições:
[prazo, orçamento, stack, compliance, cloud/local, equipe]

Formato de saída:
1. Conclusão executiva
2. Achados técnicos
3. Riscos
4. Recomendações
5. Decisões sugeridas
6. Perguntas pendentes
7. Impacto na arquitetura geral
```

## Consolidação pelo agente líder

O Solution Architect deve consolidar:

- consensos;
- divergências;
- decisões bloqueantes;
- riscos transversais;
- dependências entre domínios;
- trade-offs finais;
- plano de ação.

Não aceite respostas de subagentes sem avaliar coerência e conflito com outros domínios.
