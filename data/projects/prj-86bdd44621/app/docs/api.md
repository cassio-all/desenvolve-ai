# Referência da API — CareerMatch AI

Contrato REST do produto (o OpenAPI completo está em `specs/openapi.json`).

## Operações

| Método | Rota | operationId |
|---|---|---|
| GET | `/health` | health |
| GET | `/v1/solicitantes` | listSolicitantes |
| POST | `/v1/solicitantes` | createSolicitante |
| GET | `/v1/solicitantes/{solicitanteId}` | getSolicitante |
| PATCH | `/v1/solicitantes/{solicitanteId}` | updateSolicitante |
| DELETE | `/v1/solicitantes/{solicitanteId}` | deleteSolicitante |
| GET | `/v1/tickets` | listTickets |
| POST | `/v1/tickets` | createTicket |
| GET | `/v1/tickets/{ticketId}` | getTicket |
| PATCH | `/v1/tickets/{ticketId}` | updateTicket |
| DELETE | `/v1/tickets/{ticketId}` | deleteTicket |
| GET | `/v1/comentarios` | listComentarios |
| POST | `/v1/comentarios` | createComentario |
| GET | `/v1/comentarios/{comentarioId}` | getComentario |
| PATCH | `/v1/comentarios/{comentarioId}` | updateComentario |
| DELETE | `/v1/comentarios/{comentarioId}` | deleteComentario |
| GET | `/v1/slas` | listSlas |
| POST | `/v1/slas` | createSla |
| GET | `/v1/slas/{slaId}` | getSla |
| PATCH | `/v1/slas/{slaId}` | updateSla |
| DELETE | `/v1/slas/{slaId}` | deleteSla |

## Exemplo — criar solicitante

Requisição:
```http
POST /v1/solicitantes
Content-Type: application/json

{
  "nome": "Exemplo",
  "valor": 199.9
}
```

Resposta:
```http
HTTP/1.1 201 Created
Location: /v1/solicitantes/1
```

Erros seguem `application/problem+json` (RFC 9457).
