---
name: API Contract Design
description: Desenha ou revisa contratos de API REST/OpenAPI, GraphQL, gRPC, Webhooks e AsyncAPI a partir de requisitos de negócio, jornadas de usuário ou modelos de domínio. Use quando o usuário pedir endpoints, contrato, payloads, schemas, versionamento, paginação, filtros, status codes ou documentação de API.
when_to_use: Use para qualquer tarefa de API design-first, criação de OpenAPI, revisão de endpoints, padronização REST, modelagem de recursos, GraphQL SDL, proto ou AsyncAPI.
argument-hint: [requisitos|arquivo openapi|descrição do recurso]
allowed-tools: Read, Write, Edit, Grep, Glob
---

# API Contract Design Skill

## Objetivo

Transformar requisitos em contratos de API estáveis, seguros, consistentes e fáceis de consumir.

## Processo

1. Identifique consumidores, jornadas, casos de uso e restrições.
2. Modele recursos, ações, estados e eventos.
3. Escolha o estilo adequado: REST, GraphQL, gRPC, Webhook ou AsyncAPI.
4. Defina contrato com schemas, exemplos, status codes, erros, paginação e segurança.
5. Classifique riscos: breaking changes, ambiguidade, segurança, performance e DX.
6. Gere handoff para agentes de implementação, QA, Security, DevOps e Docs.

## REST Resource Design

Prefira substantivos e recursos:

```text
GET    /customers
POST   /customers
GET    /customers/{customerId}
PATCH  /customers/{customerId}
DELETE /customers/{customerId}
GET    /customers/{customerId}/orders
POST   /orders/{orderId}:cancel
```

Evite RPC sem necessidade:

```text
/getCustomer
/createCustomer
/updateCustomerStatus
/deleteCustomer
```

## Operações customizadas

Use ação customizada apenas quando a operação não for CRUD natural:

```text
POST /orders/{orderId}:cancel
POST /payments/{paymentId}:capture
POST /reports:generate
```

## Status codes mínimos

- `200 OK`: leitura ou atualização com body.
- `201 Created`: criação com `Location` quando aplicável.
- `202 Accepted`: processamento assíncrono.
- `204 No Content`: sucesso sem body.
- `400 Bad Request`: request inválido sintaticamente ou semanticamente.
- `401 Unauthorized`: autenticação ausente/inválida.
- `403 Forbidden`: autenticado, mas sem permissão.
- `404 Not Found`: recurso inexistente ou ocultado por política.
- `409 Conflict`: conflito de estado ou idempotência.
- `422 Unprocessable Content`: validação de domínio quando adotado pelo style guide.
- `429 Too Many Requests`: rate limit.
- `500/502/503/504`: falhas internas ou dependências.

## Erros

Use `application/problem+json` como padrão para HTTP APIs:

```json
{
  "type": "https://api.example.com/problems/validation-error",
  "title": "Validation error",
  "status": 400,
  "detail": "One or more fields are invalid.",
  "instance": "/orders/req_123",
  "code": "ORDER_VALIDATION_ERROR",
  "correlationId": "01JABC...",
  "errors": [
    {"field": "amount", "reason": "must be greater than zero"}
  ]
}
```

## Paginação

Default preferencial: cursor pagination para listas grandes ou mutáveis.

```text
GET /orders?limit=50&pageToken=eyJvZmZzZXQiOjEwMH0
```

Resposta:

```json
{
  "data": [],
  "pagination": {
    "nextPageToken": "...",
    "hasMore": true
  }
}
```

## Filtros e ordenação

Use nomes explícitos e documentados:

```text
GET /orders?status=paid&createdAtFrom=2026-01-01&createdAtTo=2026-01-31&sort=-createdAt
```

## Idempotência

Para operações com efeito colateral e risco de retry:

```text
Idempotency-Key: 2a6ff1b0-3f58-4c8a-a224-0c7e7f2e93ad
```

Defina:

- escopo da chave;
- tempo de retenção;
- resposta em replay;
- tratamento de payload diferente com mesma chave.

## Saída esperada

Entregue:

1. Modelo de recursos.
2. Endpoints e métodos.
3. Schemas request/response.
4. Status codes e erros.
5. Segurança por operação.
6. Paginação/filtros/ordenação.
7. Idempotência quando aplicável.
8. OpenAPI/AsyncAPI/GraphQL/proto inicial.
9. Riscos e trade-offs.
10. Handoff para agentes.
