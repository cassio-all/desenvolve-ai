# Contrato de API — Problema, dor, impacto e urgência. Estratégia, OKR

## Convenções
- Estilo: REST/JSON
- Autenticação: Bearer token
- Versionamento: path (`/v1`)
- Paginação: `?page`, `?size`

## Endpoints
| Método | Rota | Descrição | Req | Resp |
|--------|------|-----------|-----|------|
| GET | /health | health check | — | 200 |
| GET | /problema-dor-impacto-e-urg-ncia-estrat-gia-okr | lista | — | 200 |
| POST | /problema-dor-impacto-e-urg-ncia-estrat-gia-okr | cria | body | 201 |
| GET | /problema-dor-impacto-e-urg-ncia-estrat-gia-okr/{id} | detalha | — | 200/404 |

## Erros
| Código | Significado |
|--------|-------------|
| 400 | validação |
| 401 | não autenticado |
| 404 | não encontrado |

> O contrato canônico é gerado em `app/backend/openapi.json`.
