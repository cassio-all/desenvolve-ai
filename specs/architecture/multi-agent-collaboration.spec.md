# Spec: Multi-Agent Collaboration

## Objetivo

Definir como o Solution Architect coordena agentes especialistas sem gerar caos, duplicidade ou recomendações conflitantes.

## Papéis

| Agente | Responsabilidade |
|---|---|
| solution-architect | Líder, síntese, decisão e roadmap |
| cloud-platform-architect | Plataforma, runtime, rede, deployment |
| security-governance-architect | Segurança, risco e compliance |
| data-ai-architect | Dados, IA, RAG, memória e MLOps |
| devops-sre-architect | CI/CD, operação, SLO e observabilidade |
| integration-api-architect | APIs, eventos e integração |
| frontend-mobile-architect | Web, mobile, BFF e experiência técnica |
| cost-finops-architect | Custo, consumo e otimização |
| qa-performance-architect | Testes, performance e resiliência |
| product-ux-architect | Jornada, adoção e viabilidade de produto |
| enterprise-architecture-reviewer | Governança corporativa e roadmap |

## Contrato de delegação

Todo pedido a subagente deve conter:

- contexto;
- objetivo;
- escopo;
- fora de escopo;
- restrições;
- artefatos;
- perguntas;
- formato de resposta;
- nível de profundidade.

## Contrato de resposta do subagente

Todo subagente deve retornar:

- conclusão;
- achados;
- riscos;
- recomendações;
- decisões sugeridas;
- perguntas pendentes;
- impacto no desenho geral.

## Consolidação

O agente líder deve produzir:

- pontos convergentes;
- conflitos;
- decisões necessárias;
- impacto cruzado;
- recomendação final;
- riscos residuais.
