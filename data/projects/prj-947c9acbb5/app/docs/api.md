# Referência da API — Problema, dor, impacto e urgência. Estratégia, OKR

Contrato REST do produto (o OpenAPI completo está em `specs/openapi.json`).

## Operações

| Método | Rota | operationId |
|---|---|---|
| GET | `/health` |  |
| GET | `/v1/usuarios` | listUsuarios |
| POST | `/v1/usuarios` | createUsuario |
| GET | `/v1/usuarios/{usuarioId}` | getUsuario |
| PATCH | `/v1/usuarios/{usuarioId}` | updateUsuario |
| DELETE | `/v1/usuarios/{usuarioId}` | deleteUsuario |
| GET | `/v1/items` | listItems |
| POST | `/v1/items` | createItem |
| GET | `/v1/items/{itemId}` | getItem |
| PATCH | `/v1/items/{itemId}` | updateItem |
| DELETE | `/v1/items/{itemId}` | deleteItem |
| GET | `/v1/transacaos` | listTransacaos |
| POST | `/v1/transacaos` | createTransacao |
| GET | `/v1/transacaos/{transacaoId}` | getTransacao |
| PATCH | `/v1/transacaos/{transacaoId}` | updateTransacao |
| DELETE | `/v1/transacaos/{transacaoId}` | deleteTransacao |

## Exemplo — criar usuario

Requisição:
```http
POST /v1/usuarios
Content-Type: application/json

{
  "nome": "Exemplo",
  "valor": 199.9
}
```

Resposta:
```http
HTTP/1.1 201 Created
Location: /v1/usuarios/1
```

Erros seguem `application/problem+json` (RFC 9457).
