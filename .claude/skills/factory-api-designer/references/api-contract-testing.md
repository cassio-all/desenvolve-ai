---
name: API Contract Testing
description: Cria estratégia e testes de contrato para APIs REST/OpenAPI, GraphQL, gRPC, Webhooks e AsyncAPI, incluindo consumer-driven contracts, testes negativos e validação schema-based. Use para garantir que implementação e contrato permaneçam alinhados.
when_to_use: Use quando o usuário pedir testes de API, contract tests, Pact, Schemathesis, Dredd, mocks, test cases ou CI/CD de contrato.
argument-hint: [openapi.yaml|endpoint|consumer]
allowed-tools: Read, Write, Edit, Grep, Glob, Bash
---

# API Contract Testing Skill

## Objetivo

Garantir que provedores e consumidores respeitem contratos durante todo o ciclo de vida.

## Estratégia mínima

1. Validar OpenAPI/AsyncAPI sintaticamente.
2. Criar mock server a partir do contrato.
3. Validar implementação contra contrato.
4. Criar testes negativos para validação, auth e erros.
5. Rodar breaking change detection em PRs.
6. Para consumidores críticos, usar consumer-driven contract.

## Tipos de teste

### Provider contract tests

Verificam que a API real responde conforme o contrato.

### Consumer-driven contract tests

Verificam que mudanças no provedor não quebram consumidores.

### Schema validation tests

Validam request/response contra schemas.

### Negative tests

Cobrem:

- campos obrigatórios ausentes;
- tipos inválidos;
- enum inválido;
- auth ausente;
- escopo insuficiente;
- recurso inexistente;
- conflito de estado;
- rate limit;
- payload grande;
- request malformado.

### Property-based/fuzz tests

Úteis para filtros, busca, ordenação, validação de payload e segurança.

## Casos obrigatórios por endpoint

- [ ] Sucesso mínimo.
- [ ] Sucesso com todos os campos opcionais.
- [ ] Validação de parâmetros.
- [ ] Validação de body.
- [ ] Não autenticado.
- [ ] Sem permissão.
- [ ] Recurso inexistente.
- [ ] Conflito de estado.
- [ ] Rate limit/quota quando aplicável.
- [ ] Idempotency replay quando aplicável.

## CI/CD gates

```text
1. openapi lint
2. openapi bundle
3. breaking change check
4. unit tests
5. integration tests
6. contract tests
7. security scan
8. documentation build
```

## Saída esperada

Entregue:

- matriz de testes por operação;
- exemplos de payloads;
- comandos de execução;
- estratégia de mocks;
- gates de CI/CD;
- recomendações para QA e DevOps.
