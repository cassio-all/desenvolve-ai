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
      "codigo": "USU-8385",
      "nome": "Ana Usuario",
      "status": "pendente",
      "valor": 383.85,
      "descricao": "Registro sintético de usuario #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee",
      "email": "ana.usuario1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "USU-6014",
      "nome": "Bruno Usuario",
      "status": "concluido",
      "valor": 60.14,
      "descricao": "Registro sintético de usuario #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee",
      "email": "bruno.usuario2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "USU-1483",
      "nome": "Carla Usuario",
      "status": "cancelado",
      "valor": 194.83,
      "descricao": "Registro sintético de usuario #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee",
      "email": "carla.usuario3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "USU-1549",
      "nome": "Diego Usuario",
      "status": "pendente",
      "valor": 25.49,
      "descricao": "Registro sintético de usuario #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee",
      "email": "diego.usuario4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "USU-4457",
      "nome": "Elena Usuario",
      "status": "pendente",
      "valor": 44.57,
      "descricao": "Registro sintético de usuario #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee",
      "email": "elena.usuario5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "USU-6907",
      "nome": "Fábio Usuario",
      "status": "cancelado",
      "valor": 59.07,
      "descricao": "Registro sintético de usuario #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee",
      "email": "fábio.usuario6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "USU-4259",
      "nome": "Gisele Usuario",
      "status": "cancelado",
      "valor": 142.59,
      "descricao": "Registro sintético de usuario #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee",
      "email": "gisele.usuario7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "USU-1398",
      "nome": "Hugo Usuario",
      "status": "concluido",
      "valor": 193.98,
      "descricao": "Registro sintético de usuario #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee",
      "email": "hugo.usuario8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "item": [
    {
      "id": 1,
      "codigo": "ITE-6276",
      "nome": "Ana Item",
      "status": "ativo",
      "valor": 362.76,
      "descricao": "Registro sintético de item #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee"
    },
    {
      "id": 2,
      "codigo": "ITE-1275",
      "nome": "Bruno Item",
      "status": "cancelado",
      "valor": 122.75,
      "descricao": "Registro sintético de item #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee"
    },
    {
      "id": 3,
      "codigo": "ITE-2999",
      "nome": "Carla Item",
      "status": "cancelado",
      "valor": 289.99,
      "descricao": "Registro sintético de item #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee"
    },
    {
      "id": 4,
      "codigo": "ITE-7985",
      "nome": "Diego Item",
      "status": "pendente",
      "valor": 59.85,
      "descricao": "Registro sintético de item #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee"
    },
    {
      "id": 5,
      "codigo": "ITE-3819",
      "nome": "Elena Item",
      "status": "cancelado",
      "valor": 148.19,
      "descricao": "Registro sintético de item #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee"
    },
    {
      "id": 6,
      "codigo": "ITE-7582",
      "nome": "Fábio Item",
      "status": "concluido",
      "valor": 475.82,
      "descricao": "Registro sintético de item #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee"
    },
    {
      "id": 7,
      "codigo": "ITE-7564",
      "nome": "Gisele Item",
      "status": "ativo",
      "valor": 165.64,
      "descricao": "Registro sintético de item #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee"
    },
    {
      "id": 8,
      "codigo": "ITE-9824",
      "nome": "Hugo Item",
      "status": "ativo",
      "valor": 158.24,
      "descricao": "Registro sintético de item #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee"
    }
  ],
  "transacao": [
    {
      "id": 1,
      "codigo": "TRA-5466",
      "nome": "Ana Transacao",
      "status": "concluido",
      "valor": 364.66,
      "descricao": "Registro sintético de transacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee",
      "referencia": "REF-85466",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "TRA-8585",
      "nome": "Bruno Transacao",
      "status": "pendente",
      "valor": 305.85,
      "descricao": "Registro sintético de transacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee",
      "referencia": "REF-79585",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "TRA-8446",
      "nome": "Carla Transacao",
      "status": "concluido",
      "valor": 324.46,
      "descricao": "Registro sintético de transacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee",
      "referencia": "REF-81446",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "TRA-5823",
      "nome": "Diego Transacao",
      "status": "cancelado",
      "valor": 338.23,
      "descricao": "Registro sintético de transacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee",
      "referencia": "REF-32823",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "TRA-4564",
      "nome": "Elena Transacao",
      "status": "ativo",
      "valor": 55.64,
      "descricao": "Registro sintético de transacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee",
      "referencia": "REF-04564",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "TRA-5625",
      "nome": "Fábio Transacao",
      "status": "pendente",
      "valor": 496.25,
      "descricao": "Registro sintético de transacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee",
      "referencia": "REF-98625",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "TRA-4986",
      "nome": "Gisele Transacao",
      "status": "concluido",
      "valor": 329.86,
      "descricao": "Registro sintético de transacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee",
      "referencia": "REF-31986",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "TRA-6893",
      "nome": "Hugo Transacao",
      "status": "pendente",
      "valor": 238.93,
      "descricao": "Registro sintético de transacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-931cff31ee",
      "referencia": "REF-22893",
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

