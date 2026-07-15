"""Backend gerado pela fábrica (FastAPI).

Camadas: rota -> serviço -> repositório (em memória com seed).
Erros: RFC 9457 (application/problem+json).
Seed: carrega app/backend/seed.json se existir; senão usa dataset embutido.
"""
from __future__ import annotations

import json
from pathlib import Path

from fastapi import FastAPI, Request
from fastapi.responses import JSONResponse

app = FastAPI(title="App gerada")

_SEED_EMBEDDED = {
  "usuario": [
    {
      "id": 1,
      "codigo": "USU-5005",
      "nome": "Ana Usuario",
      "status": "pendente",
      "valor": 310.05,
      "descricao": "Registro sintético de usuario #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4",
      "email": "ana.usuario1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "USU-8872",
      "nome": "Bruno Usuario",
      "status": "ativo",
      "valor": 38.72,
      "descricao": "Registro sintético de usuario #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4",
      "email": "bruno.usuario2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "USU-1819",
      "nome": "Carla Usuario",
      "status": "cancelado",
      "valor": 508.19,
      "descricao": "Registro sintético de usuario #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4",
      "email": "carla.usuario3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "USU-2452",
      "nome": "Diego Usuario",
      "status": "ativo",
      "valor": 154.52,
      "descricao": "Registro sintético de usuario #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4",
      "email": "diego.usuario4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "USU-7926",
      "nome": "Elena Usuario",
      "status": "concluido",
      "valor": 299.26,
      "descricao": "Registro sintético de usuario #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4",
      "email": "elena.usuario5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "USU-7113",
      "nome": "Fábio Usuario",
      "status": "pendente",
      "valor": 301.13,
      "descricao": "Registro sintético de usuario #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4",
      "email": "fábio.usuario6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "USU-2351",
      "nome": "Gisele Usuario",
      "status": "cancelado",
      "valor": 293.51,
      "descricao": "Registro sintético de usuario #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4",
      "email": "gisele.usuario7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "USU-7069",
      "nome": "Hugo Usuario",
      "status": "pendente",
      "valor": 370.69,
      "descricao": "Registro sintético de usuario #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4",
      "email": "hugo.usuario8@exemplo.local",
      "papel": "operador"
    }
  ],
  "item": [
    {
      "id": 1,
      "codigo": "ITE-2519",
      "nome": "Ana Item",
      "status": "cancelado",
      "valor": 405.19,
      "descricao": "Registro sintético de item #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4"
    },
    {
      "id": 2,
      "codigo": "ITE-6957",
      "nome": "Bruno Item",
      "status": "pendente",
      "valor": 169.57,
      "descricao": "Registro sintético de item #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4"
    },
    {
      "id": 3,
      "codigo": "ITE-8950",
      "nome": "Carla Item",
      "status": "concluido",
      "valor": 399.5,
      "descricao": "Registro sintético de item #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4"
    },
    {
      "id": 4,
      "codigo": "ITE-4229",
      "nome": "Diego Item",
      "status": "pendente",
      "valor": 42.29,
      "descricao": "Registro sintético de item #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4"
    },
    {
      "id": 5,
      "codigo": "ITE-1965",
      "nome": "Elena Item",
      "status": "pendente",
      "valor": 289.65,
      "descricao": "Registro sintético de item #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4"
    },
    {
      "id": 6,
      "codigo": "ITE-3861",
      "nome": "Fábio Item",
      "status": "pendente",
      "valor": 228.61,
      "descricao": "Registro sintético de item #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4"
    },
    {
      "id": 7,
      "codigo": "ITE-1951",
      "nome": "Gisele Item",
      "status": "cancelado",
      "valor": 189.51,
      "descricao": "Registro sintético de item #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4"
    },
    {
      "id": 8,
      "codigo": "ITE-4224",
      "nome": "Hugo Item",
      "status": "ativo",
      "valor": 182.24,
      "descricao": "Registro sintético de item #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4"
    }
  ],
  "transacao": [
    {
      "id": 1,
      "codigo": "TRA-8228",
      "nome": "Ana Transacao",
      "status": "ativo",
      "valor": 362.28,
      "descricao": "Registro sintético de transacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4",
      "referencia": "REF-35228",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "TRA-2034",
      "nome": "Bruno Transacao",
      "status": "concluido",
      "valor": 380.34,
      "descricao": "Registro sintético de transacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4",
      "referencia": "REF-87034",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "TRA-9564",
      "nome": "Carla Transacao",
      "status": "ativo",
      "valor": 285.64,
      "descricao": "Registro sintético de transacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4",
      "referencia": "REF-27564",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "TRA-3190",
      "nome": "Diego Transacao",
      "status": "concluido",
      "valor": 71.9,
      "descricao": "Registro sintético de transacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4",
      "referencia": "REF-56190",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "TRA-5628",
      "nome": "Elena Transacao",
      "status": "ativo",
      "valor": 136.28,
      "descricao": "Registro sintético de transacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4",
      "referencia": "REF-12628",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "TRA-2861",
      "nome": "Fábio Transacao",
      "status": "pendente",
      "valor": 478.61,
      "descricao": "Registro sintético de transacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4",
      "referencia": "REF-96861",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "TRA-7748",
      "nome": "Gisele Transacao",
      "status": "ativo",
      "valor": 407.48,
      "descricao": "Registro sintético de transacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4",
      "referencia": "REF-39748",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "TRA-9467",
      "nome": "Hugo Transacao",
      "status": "cancelado",
      "valor": 144.67,
      "descricao": "Registro sintético de transacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-290acc4ff4",
      "referencia": "REF-63467",
      "prioridade": "media"
    }
  ]
}

def _load_store() -> dict:
    path = Path(__file__).with_name("seed.json")
    if path.is_file():
        try:
            payload = json.loads(path.read_text(encoding="utf-8"))
            data = payload.get("data") or payload
            if isinstance(data, dict):
                return data
        except Exception:
            pass
    return dict(_SEED_EMBEDDED)


STORE = _load_store()


@app.exception_handler(Exception)
async def problem_handler(request: Request, exc: Exception):
    return JSONResponse(
        status_code=500,
        media_type="application/problem+json",
        content={"type": "about:blank", "title": "Internal Server Error",
                 "status": 500, "instance": str(request.url.path)},
    )


@app.get("/health")
def health():
    return {"status": "ok", "entities": list(STORE.keys()),
            "records": sum(len(v) for v in STORE.values())}


@app.get("/v1/seed/catalog")
def seed_catalog():
    path = Path(__file__).with_name("data_catalog.json")
    if path.is_file():
        return json.loads(path.read_text(encoding="utf-8"))
    return {"synthetic": True, "entities": list(STORE.keys()),
            "total_records": sum(len(v) for v in STORE.values())}

@app.get("/v1/usuarios")
def list_usuarios(limit: int = 50):
    rows = STORE.get("usuario", [])
    return {"items": rows[: max(1, min(limit, 200))], "total": len(rows),
            "synthetic": True}

@app.get("/v1/usuarios/{item_id}")
def get_usuario(item_id: int):
    for row in STORE.get("usuario", []):
        if int(row.get("id", -1)) == int(item_id):
            return row
    return JSONResponse(
        status_code=404, media_type="application/problem+json",
        content={"type": "about:blank", "title": "Not Found", "status": 404,
                 "instance": "/v1/usuarios/" + str(item_id)},
    )

@app.get("/v1/items")
def list_items(limit: int = 50):
    rows = STORE.get("item", [])
    return {"items": rows[: max(1, min(limit, 200))], "total": len(rows),
            "synthetic": True}

@app.get("/v1/items/{item_id}")
def get_item(item_id: int):
    for row in STORE.get("item", []):
        if int(row.get("id", -1)) == int(item_id):
            return row
    return JSONResponse(
        status_code=404, media_type="application/problem+json",
        content={"type": "about:blank", "title": "Not Found", "status": 404,
                 "instance": "/v1/items/" + str(item_id)},
    )

@app.get("/v1/transacaos")
def list_transacaos(limit: int = 50):
    rows = STORE.get("transacao", [])
    return {"items": rows[: max(1, min(limit, 200))], "total": len(rows),
            "synthetic": True}

@app.get("/v1/transacaos/{item_id}")
def get_transacao(item_id: int):
    for row in STORE.get("transacao", []):
        if int(row.get("id", -1)) == int(item_id):
            return row
    return JSONResponse(
        status_code=404, media_type="application/problem+json",
        content={"type": "about:blank", "title": "Not Found", "status": 404,
                 "instance": "/v1/transacaos/" + str(item_id)},
    )

