---
name: API Implementation Fullstack
description: Implementa APIs full-stack a partir de contratos OpenAPI/AsyncAPI/GraphQL/proto, incluindo backend, frontend client, validação, testes e documentação. Use quando o contrato já existe ou quando o usuário pedir criação de código para endpoints, clients, SDKs ou integração frontend-backend.
when_to_use: Use após a etapa de API Contract Design ou quando houver contrato claro e aprovado.
argument-hint: [openapi.yaml|endpoint|feature]
allowed-tools: Read, Write, Edit, MultiEdit, Grep, Glob, Bash
---

# API Implementation Fullstack Skill

## Objetivo

Implementar a API obedecendo ao contrato, com separação clara entre transporte, domínio, persistência, segurança e observabilidade.

## Princípios

- Contrato manda no código.
- Validação deve ocorrer na borda e no domínio.
- Autorização deve ser explícita por operação e recurso.
- DTOs de API não devem vazar modelos internos de banco.
- Toda operação crítica deve ter testes positivos e negativos.
- Logs nunca devem expor segredos ou PII sem mascaramento.

## Estrutura backend recomendada em Python/FastAPI

```text
src/
  api/
    routers/
    dependencies/
    schemas/
    errors.py
  application/
    services/
    commands/
    queries/
  domain/
    models/
    policies/
    exceptions.py
  infrastructure/
    repositories/
    clients/
    messaging/
  observability/
    logging.py
    tracing.py
  security/
    auth.py
    permissions.py
  tests/
    unit/
    integration/
    contract/
```

## Pipeline de implementação

1. Leia o contrato.
2. Liste operações e schemas afetados.
3. Crie DTOs/schemas de request e response.
4. Implemente camada de aplicação.
5. Conecte domínio e persistência.
6. Adicione authn/authz.
7. Adicione tratamento de erros padronizado.
8. Adicione logs, métricas e trace IDs.
9. Crie testes unitários, integração e contrato.
10. Rode lint/testes/validação de contrato.

## Checklist de endpoint

- [ ] Método e path conferem com o contrato.
- [ ] Request body, params e headers são validados.
- [ ] Response segue schema exato.
- [ ] Status codes corretos.
- [ ] Erros padronizados.
- [ ] Autorização por recurso validada.
- [ ] Idempotência implementada quando exigida.
- [ ] Transações e retries definidos.
- [ ] Logs estruturados com correlation ID.
- [ ] Testes negativos cobrindo validação, auth, not found e conflito.

## Frontend/API client

Quando implementar consumo frontend:

- gere ou escreva client tipado a partir do contrato;
- trate loading, empty, error e retry;
- centralize interceptors de auth, correlation ID e erro;
- não duplique regras de negócio críticas apenas no frontend;
- use feature flags quando endpoints novos coexistirem com antigos.

## Saída esperada

Ao finalizar, informe:

- arquivos criados/alterados;
- endpoints implementados;
- testes adicionados;
- comandos executados;
- riscos remanescentes;
- próximos passos para QA/DevOps/Docs.
