"""Backend gerado pela fábrica (FastAPI). Camadas: rota -> serviço -> repositório.

Erros seguem RFC 9457 (application/problem+json). Este esqueleto é ponto de partida:
a lógica de negócio vai na camada de serviço e a persistência no repositório.
"""
from fastapi import FastAPI, Request
from fastapi.responses import JSONResponse

app = FastAPI(title="App gerada")


@app.exception_handler(Exception)
async def problem_handler(request: Request, exc: Exception):
    """Resposta de erro padronizada (problem+json), sem vazar internos."""
    return JSONResponse(
        status_code=500,
        media_type="application/problem+json",
        content={"type": "about:blank", "title": "Internal Server Error",
                 "status": 500, "instance": str(request.url.path)},
    )


@app.get("/health")
def health():
    return {"status": "ok"}

@app.get("/v1/usuarios")
def get_v1-usuarios():
    return {"ok": True, "path": "/v1/usuarios"}

@app.get("/v1/usuarios/{usuarioId}")
def get_v1-usuarios-usuarioid():
    return {"ok": True, "path": "/v1/usuarios/{usuarioId}"}

@app.get("/v1/transacaos")
def get_v1-transacaos():
    return {"ok": True, "path": "/v1/transacaos"}

@app.get("/v1/transacaos/{transacaoId}")
def get_v1-transacaos-transacaoid():
    return {"ok": True, "path": "/v1/transacaos/{transacaoId}"}

@app.get("/v1/produtos")
def get_v1-produtos():
    return {"ok": True, "path": "/v1/produtos"}

@app.get("/v1/produtos/{produtoId}")
def get_v1-produtos-produtoid():
    return {"ok": True, "path": "/v1/produtos/{produtoId}"}
