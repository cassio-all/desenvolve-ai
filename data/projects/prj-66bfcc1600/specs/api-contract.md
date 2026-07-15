# Contrato de API — Business Case — Business case Talent counselor

## Convenções
- Estilo: REST/JSON
- Autenticação: Bearer token
- Versionamento: path (`/v1`)
- Paginação: `?page`, `?size`

## Endpoints
| Método | Rota | Descrição | Req | Resp |
|--------|------|-----------|-----|------|
| GET | /health | health check | — | 200 |
| GET | /business-case-business-case-talent-counselor | lista | — | 200 |
| POST | /business-case-business-case-talent-counselor | cria | body | 201 |
| GET | /business-case-business-case-talent-counselor/{id} | detalha | — | 200/404 |

## Erros
| Código | Significado |
|--------|-------------|
| 400 | validação |
| 401 | não autenticado |
| 404 | não encontrado |

> O contrato canônico é gerado em `app/backend/openapi.json`.
