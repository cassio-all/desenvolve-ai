# Referência da API — Problema, dor, impacto e urgência. Estratégia, OKR

Contrato REST do produto (o OpenAPI completo está em `specs/openapi.json`).

## Operações

| Método | Rota | operationId |
|---|---|---|
| GET | `/health` | health |
| GET | `/v1/nomes` | listNomes |
| POST | `/v1/nomes` | createNome |
| GET | `/v1/nomes/{nomeId}` | getNome |
| PATCH | `/v1/nomes/{nomeId}` | updateNome |
| DELETE | `/v1/nomes/{nomeId}` | deleteNome |
| GET | `/v1/status` | listStatus |
| POST | `/v1/status` | createStatu |
| GET | `/v1/status/{statuId}` | getStatu |
| PATCH | `/v1/status/{statuId}` | updateStatu |
| DELETE | `/v1/status/{statuId}` | deleteStatu |

## Exemplo — criar nome

Requisição:
```http
POST /v1/nomes
Content-Type: application/json

{
  "nome": "Exemplo",
  "valor": 199.9
}
```

Resposta:
```http
HTTP/1.1 201 Created
Location: /v1/nomes/1
```

Erros seguem `application/problem+json` (RFC 9457).
