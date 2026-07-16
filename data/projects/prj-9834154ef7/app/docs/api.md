# Referência da API — Portal de Reembolsos. Problema: colaboradores perdem horas

Contrato REST do produto (o OpenAPI completo está em `specs/openapi.json`).

## Operações

| Método | Rota | operationId |
|---|---|---|
| GET | `/health` | health |
| GET | `/v1/notas` | listNotas |
| POST | `/v1/notas` | createNota |
| GET | `/v1/notas/{notaId}` | getNota |
| PATCH | `/v1/notas/{notaId}` | updateNota |
| DELETE | `/v1/notas/{notaId}` | deleteNota |
| GET | `/v1/colaboradors` | listColaboradors |
| POST | `/v1/colaboradors` | createColaborador |
| GET | `/v1/colaboradors/{colaboradorId}` | getColaborador |
| PATCH | `/v1/colaboradors/{colaboradorId}` | updateColaborador |
| DELETE | `/v1/colaboradors/{colaboradorId}` | deleteColaborador |
| GET | `/v1/valors` | listValors |
| POST | `/v1/valors` | createValor |
| GET | `/v1/valors/{valorId}` | getValor |
| PATCH | `/v1/valors/{valorId}` | updateValor |
| DELETE | `/v1/valors/{valorId}` | deleteValor |
| GET | `/v1/centros` | listCentros |
| POST | `/v1/centros` | createCentro |
| GET | `/v1/centros/{centroId}` | getCentro |
| PATCH | `/v1/centros/{centroId}` | updateCentro |
| DELETE | `/v1/centros/{centroId}` | deleteCentro |

## Exemplo — criar nota

Requisição:
```http
POST /v1/notas
Content-Type: application/json

{
  "nome": "Exemplo",
  "valor": 199.9
}
```

Resposta:
```http
HTTP/1.1 201 Created
Location: /v1/notas/1
```

Erros seguem `application/problem+json` (RFC 9457).
