# Workflow — API Design First

## Objetivo

Conduzir uma feature de API desde requisito até implementação com contrato como fonte da verdade.

## Etapas

1. Product Agent cria objetivo, user stories e critérios.
2. UX/Frontend Agent define jornadas e necessidades de dados.
3. API Designer cria resource canvas e contrato inicial.
4. Architecture Agent revisa fronteiras e integrações.
5. Security Agent revisa ameaças e controles.
6. QA Agent cria matriz de testes.
7. DevOps/SRE Agent define gateway, observabilidade e deploy.
8. Docs Agent prepara documentação.
9. Backend/Fullstack implementa.
10. Pipeline valida contrato, testes e segurança.

## Gate de aprovação

A implementação só começa após:

- OpenAPI/AsyncAPI validado;
- security review sem critical/high;
- handoff de QA;
- scorecard >= 80 para API interna ou >= 90 para API pública/parceiro.
