# Consumo — runtime das aplicações geradas

Após o Go-Live (`status=delivered`), a aba **Consumo** expõe três entregáveis:

| Botão | Fluxo |
|-------|--------|
| **Abrir aplicação** | `POST /api/projects/{id}/runtime/start` → sobe o backend → abre `/apps/{id}/` |
| **Código-fonte** | download de `/api/projects/{id}/source.zip` (`<Nome-do-Projeto>.zip`) |
| **Documentação** | hub em `/api/projects/{id}/docs` (técnica + guias de uso) |

## Runtime

O manager (`src/factory/runtime/app_runtime.py`):

1. Só aceita projetos `delivered` com `app/backend/main.py`
2. Aloca porta estável: `FACTORY_APP_PORT_BASE` + hash(`project_id`) % `FACTORY_APP_PORT_SPAN`
3. Sobe `python -m uvicorn main:app --host 127.0.0.1 --port <porta>` no diretório do backend
4. Aguarda `GET /health` (timeout `FACTORY_APP_START_TIMEOUT_S`, padrão 15s)
5. Reusa o processo se já estiver healthy (idempotente)
6. No shutdown da API, chama `shutdown_all()`

A fábrica faz **proxy** de `/apps/{id}/api/*` → `127.0.0.1:<porta>/*` (same-origin, sem CORS).
O front gerado usa `location.pathname + '/api'` como base.

### Endpoints

```
POST /api/projects/{id}/runtime/start   → {app_url, backend_url, port, status}
GET  /api/projects/{id}/runtime/status
POST /api/projects/{id}/runtime/stop
```

Autenticados como o restante da API (cookie `factory_session` ou `X-API-Key`).

## ZIP

Inclui `app/`, `specs/`, `artifacts/` + `README.md` na raiz do archive.
`input/` fica de fora (privacidade). Nome: slug do **nome do projeto**.

## Documentação

Gerada no Reviewer (12) via `factory.docs.generator.build_docs`:

```
app/docs/README.md
app/docs/technical/*.md   # 23 seções canônicas
app/docs/user/*.md        # guias de tarefa
```

Projetos antigos: `POST /api/projects/{id}/docs/regenerate`.

## Configuração (`.env`)

```
FACTORY_APP_PORT_BASE=8100
FACTORY_APP_PORT_SPAN=200
FACTORY_APP_START_TIMEOUT_S=15.0
```

## Limitações

- Runtime local (POSIX); Windows não é o alvo principal
- Um processo por app; porta preferida pode variar se a faixa estiver ocupada
- Apps sem `main.py` ou não `delivered` não sobem
- Sem deploy em nuvem — o Consumo é o runtime funcional local
