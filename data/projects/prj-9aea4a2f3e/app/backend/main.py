"""Backend gerado pela fábrica."""
from fastapi import FastAPI

app = FastAPI(title="App gerada")

@app.get("/health")
def health():
    return {"status": "ok"}

@app.get("/usuario")
def get_usuario():
    return {"ok": True, "path": "/usuario"}

@app.get("/transacao")
def get_transacao():
    return {"ok": True, "path": "/transacao"}

@app.get("/produto")
def get_produto():
    return {"ok": True, "path": "/produto"}
