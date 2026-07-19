"""FastAPI — camada de API Management + Portais (Submissão e Consumo).

Responsabilidades (do diagrama):
  - Autenticação/Autorização (deps.require_api_key)
  - Taxa de Limitação / Throttling (slowapi)
  - Serve o portal (frontend/) e as aplicações geradas (/apps/<id>/)
"""

from __future__ import annotations

import asyncio
from contextlib import asynccontextmanager
from pathlib import Path

import httpx
from fastapi import Depends, FastAPI, HTTPException, Request
from fastapi.concurrency import run_in_threadpool
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import FileResponse, HTMLResponse, Response
from fastapi.staticfiles import StaticFiles

from fastapi.responses import JSONResponse

from factory.api.auth import router as auth_router
from factory.api.deps import require_api_key
from factory.api.routes import router
from factory.config import get_settings
from factory.memory.agent_memory import close_memory
from factory.observability.logging import configure_logging, get_logger
from factory.orchestration.agents.base import workspace
from factory.runtime import app_runtime

configure_logging()
log = get_logger("api")
settings = get_settings()


@asynccontextmanager
async def lifespan(app: FastAPI):
    """Ciclo de vida da API. No shutdown (SIGINT/SIGTERM → uvicorn drena as requisições em
    voo, inclusive as background tasks do pipeline), fecha as conexões compartilhadas
    (Redis/Chroma) de forma silenciosa. O estado já persistido no Postgres não é afetado:
    cada escrita usa sua própria conexão com autocommit. A infra docker é derrubada por
    fora (make down / make down-all / trap do make run), não pela API."""
    log.info("api_startup", offline=settings.factory_offline)
    try:
        from factory.api.runtime_config import apply_overrides
        apply_overrides()  # reaplica orçamento/limites/roteamento editados no portal
    except Exception as exc:  # noqa: BLE001 — override inválido nunca derruba o boot
        log.warning("runtime_config_error", reason=repr(exc))
    try:
        from factory.api.auth import seed_bootstrap_admin
        seed_bootstrap_admin()
    except Exception as exc:  # noqa: BLE001 — seed nunca derruba o boot
        log.warning("bootstrap_admin_error", reason=repr(exc))
    yield
    log.info("api_shutdown")
    try:
        app_runtime.shutdown_all()   # encerra os backends das apps geradas
    except Exception as exc:  # noqa: BLE001
        log.warning("shutdown_runtime_error", reason=repr(exc))
    try:
        close_memory()
    except Exception as exc:  # noqa: BLE001
        log.warning("shutdown_close_error", reason=repr(exc))


app = FastAPI(title="Fábrica de Software com Agentes", version="0.1.0", lifespan=lifespan)

app.add_middleware(
    CORSMiddleware, allow_origins=["*"], allow_methods=["*"], allow_headers=["*"],
)

# ---- Throttling (Taxa de Limitação) ----
try:
    from slowapi import _rate_limit_exceeded_handler
    from slowapi.errors import RateLimitExceeded
    from slowapi.middleware import SlowAPIMiddleware

    from factory.api.ratelimit import limiter

    app.state.limiter = limiter
    app.add_exception_handler(RateLimitExceeded, _rate_limit_exceeded_handler)
    app.add_middleware(SlowAPIMiddleware)
except Exception as exc:  # noqa: BLE001
    log.warning("rate_limit_disabled", reason=repr(exc))

# ---- Rotas de identidade (públicas: registro/login) ----
app.include_router(auth_router)

# ---- Rotas da API (protegidas por sessão/API key) ----
app.include_router(router)


@app.middleware("http")
async def no_cache_portal(request, call_next):
    """Desliga o cache do navegador para o portal (frontend/), que está em iteração
    constante. Sem isto, o StaticFiles não envia Cache-Control e o navegador pode
    continuar servindo index.html/app.js/styles.css antigos do cache mesmo após o
    servidor reiniciar com arquivos novos. Não afeta as apps entregues em /apps/<id>/.
    """
    response = await call_next(request)
    path = request.url.path
    if not path.startswith(("/api/", "/apps/")) and path != "/healthz":
        response.headers["Cache-Control"] = "no-store, no-cache, must-revalidate"
        response.headers["Pragma"] = "no-cache"
    return response


@app.get("/healthz")
async def healthz() -> dict:
    return {"status": "ok"}


@app.get("/api/bootstrap")
async def bootstrap(request: Request) -> JSONResponse:
    """Informa o estado do portal ao carregar (ADR-004).

    NÃO entrega mais credencial: a identidade agora vem do login (cookie de sessão por
    usuário). Este endpoint é público e só informa modo/offline e se há sessão ativa, para
    o front decidir entre mostrar o portal ou a tela de login. As chaves de modelo
    permanecem no servidor e nunca aparecem na interface.
    """
    from factory.api.deps import SESSION_COOKIE, current_user

    principal = await current_user(
        x_api_key=request.headers.get("x-api-key"),
        factory_session=request.cookies.get(SESSION_COOKIE),
    )
    authed = principal is not None and principal.user is not None
    return JSONResponse({
        "ok": True,
        "mode": "demo",
        "offline": settings.factory_offline,
        "authenticated": authed,
        "user": {
            "email": principal.user["email"],
            "display_name": principal.user.get("display_name", ""),
            "role": principal.role,
        } if authed else None,
    })


# ---- Portal de Consumo: serve as aplicações geradas ----
# Cabeçalhos hop-by-hop que não devem ser repassados no proxy. `cookie` é incluído de
# propósito (ADR-004): a sessão do PORTAL não pode vazar para o backend da app gerada.
_HOP_BY_HOP = {"connection", "keep-alive", "proxy-authenticate", "proxy-authorization",
               "te", "trailers", "transfer-encoding", "upgrade", "host", "content-length",
               "cookie"}


# Referências fortes das tarefas de aquecimento em voo (evita que o GC as recolha
# antes de terminarem — asyncio guarda apenas referência fraca à task).
_warm_tasks: set[asyncio.Task] = set()


async def _warm_app_runtime(project_id: str) -> None:
    """Aquece o backend da app em segundo plano, sem bloquear a entrega do HTML.

    `ensure_started` é síncrono e bloqueante (spawn + poll do /health), então roda num
    threadpool para não travar o event loop. Idempotente: reusa o processo se já subiu.
    """
    try:
        await run_in_threadpool(app_runtime.ensure_started, project_id)
    except (app_runtime.AppIncompleteError, app_runtime.RuntimeStartError) as exc:
        log.warning("serve_app_runtime_unavailable", project_id=project_id, reason=str(exc))
    except Exception as exc:  # noqa: BLE001 — aquecimento nunca derruba a página
        log.warning("serve_app_warm_error", project_id=project_id, reason=repr(exc))


@app.get("/apps/{project_id}/", response_class=HTMLResponse,
         dependencies=[Depends(require_api_key)])
async def serve_app(project_id: str) -> HTMLResponse:
    index = workspace(project_id) / "app" / "frontend" / "index.html"
    if not index.exists():
        raise HTTPException(404, "aplicação ainda não publicada")
    # Dispara o aquecimento do backend (idempotente) e devolve o HTML imediatamente —
    # o front consome a API assim que o backend fica healthy, sem esperar aqui.
    task = asyncio.create_task(_warm_app_runtime(project_id))
    _warm_tasks.add(task)
    task.add_done_callback(_warm_tasks.discard)
    return HTMLResponse(index.read_text("utf-8"))


# Proxy da API da app: /apps/<id>/api/<path> -> backend da app em 127.0.0.1:<porta>.
# Registrado ANTES de serve_app_asset para não ser capturado pela rota de assets.
@app.api_route("/apps/{project_id}/api/{path:path}",
               methods=["GET", "POST", "PUT", "PATCH", "DELETE", "OPTIONS"],
               dependencies=[Depends(require_api_key)])
async def proxy_app_api(project_id: str, path: str, request: Request) -> Response:
    try:
        # ensure_started é síncrono/bloqueante — roda no threadpool p/ liberar o event loop.
        info = await run_in_threadpool(app_runtime.ensure_started, project_id)
    except (app_runtime.AppIncompleteError, app_runtime.RuntimeStartError) as exc:
        return JSONResponse(
            status_code=exc.status_code, media_type="application/problem+json",
            content={"type": "about:blank", "title": "App indisponível",
                     "status": exc.status_code, "detail": str(exc)})
    url = f"http://127.0.0.1:{info['port']}/{path}"
    fwd = {k: v for k, v in request.headers.items() if k.lower() not in _HOP_BY_HOP}
    body = await request.body()
    try:
        async with httpx.AsyncClient(timeout=30.0) as client:
            upstream = await client.request(
                request.method, url, params=request.query_params, headers=fwd, content=body)
    except httpx.HTTPError as exc:
        return JSONResponse(
            status_code=502, media_type="application/problem+json",
            content={"type": "about:blank", "title": "Bad Gateway", "status": 502,
                     "detail": f"falha ao contatar o backend da app: {exc}"})
    resp_headers = {k: v for k, v in upstream.headers.items() if k.lower() not in _HOP_BY_HOP}
    return Response(content=upstream.content, status_code=upstream.status_code,
                    headers=resp_headers, media_type=upstream.headers.get("content-type"))


@app.get("/apps/{project_id}/{asset:path}", dependencies=[Depends(require_api_key)])
async def serve_app_asset(project_id: str, asset: str) -> FileResponse:
    target = (workspace(project_id) / "app" / "frontend" / asset).resolve()
    root = (workspace(project_id) / "app" / "frontend").resolve()
    if root not in target.parents or not target.is_file():
        raise HTTPException(404, "asset não encontrado")
    return FileResponse(target)


# ---- Portal (frontend estático) na raiz ----
_FRONTEND = Path(__file__).resolve().parents[3] / "frontend"
if _FRONTEND.exists():
    app.mount("/", StaticFiles(directory=str(_FRONTEND), html=True), name="portal")
