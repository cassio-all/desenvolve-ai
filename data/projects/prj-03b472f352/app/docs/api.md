# Referência da API — Portal de Reembolsos. Problema: colaboradores perdem horas

Contrato REST do produto (o OpenAPI completo está em `specs/openapi.json`).

## Operações

| Método | Rota | operationId |
|---|---|---|
| GET | `/health` |  |
| GET | `/v1/colaboradors` | listColaboradors |
| POST | `/v1/colaboradors` | createColaborador |
| GET | `/v1/colaboradors/{colaboradorId}` | getColaborador |
| PATCH | `/v1/colaboradors/{colaboradorId}` | updateColaborador |
| DELETE | `/v1/colaboradors/{colaboradorId}` | deleteColaborador |
| GET | `/v1/solicitacaos` | listSolicitacaos |
| POST | `/v1/solicitacaos` | createSolicitacao |
| GET | `/v1/solicitacaos/{solicitacaoId}` | getSolicitacao |
| PATCH | `/v1/solicitacaos/{solicitacaoId}` | updateSolicitacao |
| DELETE | `/v1/solicitacaos/{solicitacaoId}` | deleteSolicitacao |
| GET | `/v1/aprovacaos` | listAprovacaos |
| POST | `/v1/aprovacaos` | createAprovacao |
| GET | `/v1/aprovacaos/{aprovacaoId}` | getAprovacao |
| PATCH | `/v1/aprovacaos/{aprovacaoId}` | updateAprovacao |
| DELETE | `/v1/aprovacaos/{aprovacaoId}` | deleteAprovacao |
| GET | `/v1/anexos` | listAnexos |
| POST | `/v1/anexos` | createAnexo |
| GET | `/v1/anexos/{anexoId}` | getAnexo |
| PATCH | `/v1/anexos/{anexoId}` | updateAnexo |
| DELETE | `/v1/anexos/{anexoId}` | deleteAnexo |

## Exemplo — criar colaborador

Requisição:
```http
POST /v1/colaboradors
Content-Type: application/json

{
  "nome": "Exemplo",
  "valor": 199.9
}
```

Resposta:
```http
HTTP/1.1 201 Created
Location: /v1/colaboradors/1
```

Erros seguem `application/problem+json` (RFC 9457).
