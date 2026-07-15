# OpenAPI Contract Specification

## 1. Versão

Default recomendado: OpenAPI 3.1 para compatibilidade ampla de tooling.
Use OpenAPI 3.2 quando a cadeia de ferramentas do projeto suportar a versão.

## 2. Estrutura obrigatória

```yaml
openapi: 3.1.0
info:
  title: Example API
  version: 1.0.0
  description: API description
servers:
  - url: https://api.example.com/v1
tags: []
paths: {}
components:
  schemas: {}
  parameters: {}
  responses: {}
  securitySchemes: {}
```

## 3. Operation Object

Cada operação deve conter:

- `operationId`;
- `summary`;
- `description`;
- `tags`;
- `parameters` quando aplicável;
- `requestBody` quando aplicável;
- `responses`;
- `security` explícito;
- exemplos.

## 4. operationId

Padrão:

```text
listCustomers
createCustomer
getCustomerById
updateCustomer
deleteCustomer
cancelOrder
capturePayment
```

## 5. Components

Centralize:

- schemas reutilizáveis;
- parâmetros comuns;
- headers comuns;
- responses comuns;
- exemplos;
- security schemes.

## 6. Common Headers

```yaml
X-Correlation-Id:
  description: Correlation identifier for tracing requests across systems.
  schema:
    type: string

Idempotency-Key:
  description: Unique key used to make unsafe operations idempotent.
  schema:
    type: string
    minLength: 16
    maxLength: 128
```

## 7. Security Schemes

```yaml
OAuth2:
  type: oauth2
  flows:
    clientCredentials:
      tokenUrl: https://identity.example.com/oauth2/token
      scopes:
        customers:read: Read customers
        customers:write: Create or update customers
```

## 8. Schema Guidelines

- Use `additionalProperties: false` para payloads fechados quando aplicável.
- Use `readOnly` e `writeOnly`.
- Defina `format` para datas, emails, UUIDs e URIs.
- Evite `nullable` sem necessidade.
- Não use `object` genérico sem propriedades.
- Adicione exemplos realistas.

## 9. Response Guidelines

Todo endpoint deve declarar explicitamente:

- sucesso principal;
- validação;
- auth;
- forbidden;
- not found quando aplicável;
- conflict quando aplicável;
- rate limit;
- erro interno padrão.

## 10. Review Checklist

- [ ] O arquivo valida.
- [ ] Não há schemas órfãos críticos.
- [ ] Todos paths seguem naming convention.
- [ ] Todos operationIds são únicos.
- [ ] Todos erros usam ProblemDetails.
- [ ] Security está por operação.
- [ ] Há exemplos.
- [ ] Breaking changes foram avaliados.
