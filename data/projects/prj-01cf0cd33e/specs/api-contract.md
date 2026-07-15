# Contrato de API — Problema, dor, impacto, urgencia, estrategia, OKR, crescimen

## Convenções
- Estilo: REST/JSON
- Autenticação: Bearer token
- Versionamento: path (`/v1`)
- Paginação: `?page`, `?size`

## Endpoints
| Método | Rota | Descrição | Req | Resp |
|--------|------|-----------|-----|------|
| GET | /health | health check | — | 200 |
| GET | /reembolso | lista | — | 200 |
| POST | /reembolso | cria | body | 201 |
| GET | /reembolso/{id} | detalha | — | 200/404 |

## Erros
| Código | Significado |
|--------|-------------|
| 400 | validação |
| 401 | não autenticado |
| 404 | não encontrado |

> O contrato canônico é gerado em `app/backend/openapi.json`.
