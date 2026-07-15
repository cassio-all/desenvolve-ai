---
name: API Agent Handoff
description: Coordena colaboração entre agentes de Produto, UX, Arquitetura, Backend, Frontend, Segurança, QA, DevOps/SRE, Dados/IA e Documentação para entrega de APIs. Use quando a tarefa envolver múltiplos agentes, dependências, revisão ou workflow de entrega.
when_to_use: Use para preparar handoff, dividir tarefas, criar contratos de trabalho entre agentes ou revisar entregas multiagente.
argument-hint: [feature|api contract|workflow]
allowed-tools: Read, Write, Edit, Grep, Glob
---

# API Agent Handoff Skill

## Objetivo

Evitar perda de contexto entre agentes, definindo entradas, saídas, responsabilidades e critérios de aceite.

## Agentes parceiros

### Product Agent

Entrada esperada:
- objetivo de negócio;
- personas/consumidores;
- jornadas;
- regras de negócio;
- métricas de sucesso.

Saída para API Designer:
- user stories;
- casos de uso;
- critérios de aceite;
- restrições legais/comerciais.

### UX/Frontend Agent

Entrada esperada:
- telas, fluxos, estados, filtros, sort, pesquisa;
- necessidades de loading, empty, error e offline.

Saída para API Designer:
- dados necessários por tela;
- granularidade de payload;
- latência aceitável;
- necessidades de BFF.

### Backend Agent

Recebe:
- contrato OpenAPI/AsyncAPI;
- regras de validação;
- status codes;
- authz por operação;
- critérios de teste.

Entrega:
- implementação;
- migrations;
- testes;
- observabilidade.

### Security Agent

Recebe:
- threat model;
- endpoints críticos;
- dados sensíveis;
- fluxos de auth;
- scopes.

Entrega:
- security review;
- achados;
- controles obrigatórios.

### QA Agent

Recebe:
- contrato;
- matriz de testes;
- dados de exemplo;
- critérios de aceite.

Entrega:
- casos de teste;
- evidências;
- bugs e regressões.

### DevOps/SRE Agent

Recebe:
- requisitos de gateway;
- rate limits;
- métricas;
- health checks;
- SLO/SLA;
- variáveis de ambiente.

Entrega:
- pipeline;
- deployment;
- dashboards;
- alertas;
- rollback.

### Documentation Agent

Recebe:
- contrato final;
- exemplos;
- erros;
- onboarding;
- changelog.

Entrega:
- developer portal;
- guias;
- snippets;
- release notes.

## Template de handoff

```markdown
# API Handoff — <Feature/API>

## Contexto

## Decisões tomadas

## Contratos envolvidos

## Responsabilidades por agente

| Agente | Entrada | Saída esperada | Critério de aceite |
|---|---|---|---|
| Product | ... | ... | ... |
| UX/Frontend | ... | ... | ... |
| Backend | ... | ... | ... |
| Security | ... | ... | ... |
| QA | ... | ... | ... |
| DevOps/SRE | ... | ... | ... |
| Docs | ... | ... | ... |

## Dependências

## Riscos

## Definition of Done
```

## Regra de ouro

Nunca finalize uma API sem handoff claro para quem implementa, testa, consome, opera e documenta.
