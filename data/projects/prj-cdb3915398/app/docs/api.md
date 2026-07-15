# Referência da API — Portal Docs

Contrato REST do produto (o OpenAPI completo está em `specs/openapi.json`).

## Operações

| Método | Rota | operationId |
|---|---|---|
| GET | `/v1/reembolsos` | listReembolsos |

## Exemplo — criar reembolso

Requisição:
```http
POST /v1/reembolsos
Content-Type: application/json

{
  "nome": "Exemplo",
  "valor": 199.9
}
```

Resposta:
```http
HTTP/1.1 201 Created
Location: /v1/reembolsos/1
```

Erros seguem `application/problem+json` (RFC 9457).
