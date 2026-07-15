# Contrato de API — Fábrica de Software com Agentes (agente_cv)

## Convenções
- Estilo: REST/JSON
- Autenticação: Bearer token (cookie de sessão no portal)
- Versionamento: `/api/...` (sem `/v1` no MVP)
- Paginação: TODO onde listagens crescerem

## Endpoints
| Método | Rota | Descrição | Req | Resp |
|--------|------|-----------|-----|------|
| POST | `/api/submissions` | Nova submissão (multipart) | FormData | 201 + `project_id` |
| GET | `/api/projects/{id}` | Status do projeto | — | 200 |
| GET | `/api/projects/{id}/pipeline` | Estágios dos agentes | — | 200 |
| POST | `/api/projects/{id}/decision` | Aprovar/rejeitar manual | body | 200 |
| POST | `/api/projects/{id}/complements` | Complementar critério | body | 200 |
| GET | `/api/projects/{id}/intake` | Scorecards detalhados | — | 200 |
| GET | `/api/finops/{id}` | Tokens e custo | — | 200 |
| GET | `/apps/{id}/` | App gerada (proxy) | — | 200 |
| GET | `/health` | health check | — | 200 |

## Erros
| Código | Significado |
|--------|-------------|
| 400 | validação |
| 401 | não autenticado |
| 404 | projeto não encontrado |

> O contrato canônico da app gerada é `data/projects/<id>/app/backend/openapi.json`
> (skill `design-api-contract`).
