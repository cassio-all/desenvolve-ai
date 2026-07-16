# Referência da API — Portal de Reembolsos corporativos. Problema: colaboradores g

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
| GET | `/v1/despesas` | listDespesas |
| POST | `/v1/despesas` | createDespesa |
| GET | `/v1/despesas/{despesaId}` | getDespesa |
| PATCH | `/v1/despesas/{despesaId}` | updateDespesa |
| DELETE | `/v1/despesas/{despesaId}` | deleteDespesa |
| GET | `/v1/colaboradors` | listColaboradors |
| POST | `/v1/colaboradors` | createColaborador |
| GET | `/v1/colaboradors/{colaboradorId}` | getColaborador |
| PATCH | `/v1/colaboradors/{colaboradorId}` | updateColaborador |
| DELETE | `/v1/colaboradors/{colaboradorId}` | deleteColaborador |
| GET | `/v1/centros` | listCentros |
| POST | `/v1/centros` | createCentro |
| GET | `/v1/centros/{centroId}` | getCentro |
| PATCH | `/v1/centros/{centroId}` | updateCentro |
| DELETE | `/v1/centros/{centroId}` | deleteCentro |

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
