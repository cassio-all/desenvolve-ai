# Referência da API — Business case incompleto

Contrato REST do produto (o OpenAPI completo está em `specs/openapi.json`).

## Operações

| Método | Rota | operationId |
|---|---|---|
| GET | `/health` | health |
| GET | `/v1/reembolsos` | listReembolsos |
| POST | `/v1/reembolsos` | createReembolso |
| GET | `/v1/reembolsos/{reembolsoId}` | getReembolso |
| PATCH | `/v1/reembolsos/{reembolsoId}` | updateReembolso |
| DELETE | `/v1/reembolsos/{reembolsoId}` | deleteReembolso |
| GET | `/v1/colaboradors` | listColaboradors |
| POST | `/v1/colaboradors` | createColaborador |
| GET | `/v1/colaboradors/{colaboradorId}` | getColaborador |
| PATCH | `/v1/colaboradors/{colaboradorId}` | updateColaborador |
| DELETE | `/v1/colaboradors/{colaboradorId}` | deleteColaborador |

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
