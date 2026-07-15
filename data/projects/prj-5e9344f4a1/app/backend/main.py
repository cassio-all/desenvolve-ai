"""Backend gerado pela fábrica."""
from fastapi import FastAPI

app = FastAPI(title="App gerada")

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
