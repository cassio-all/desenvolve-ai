# Contrato de API — Portal de Reembolsos. Problema: colaboradores perdem horas

## Convenções
- Estilo: REST/JSON
- Autenticação: Bearer token
- Versionamento: path (`/v1`)
- Paginação: `?page`, `?size`

## Endpoints
| Método | Rota | Descrição | Req | Resp |
|--------|------|-----------|-----|------|
| GET | /health | health check | — | 200 |
| GET | /portal-de-reembolsos-problema-colaboradores-perdem-horas | lista | — | 200 |
| POST | /portal-de-reembolsos-problema-colaboradores-perdem-horas | cria | body | 201 |
| GET | /portal-de-reembolsos-problema-colaboradores-perdem-horas/{id} | detalha | — | 200/404 |

## Erros
| Código | Significado |
|--------|-------------|
| 400 | validação |
| 401 | não autenticado |
| 404 | não encontrado |

> O contrato canônico é gerado em `app/backend/openapi.json`.
