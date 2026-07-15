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
      "codigo": "USU-5014",
      "nome": "Ana Usuario",
      "status": "concluido",
      "valor": 120.14,
      "descricao": "Registro sintético de usuario #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9",
      "email": "ana.usuario1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "USU-8527",
      "nome": "Bruno Usuario",
      "status": "cancelado",
      "valor": 415.27,
      "descricao": "Registro sintético de usuario #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9",
      "email": "bruno.usuario2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "USU-6220",
      "nome": "Carla Usuario",
      "status": "ativo",
      "valor": 352.2,
      "descricao": "Registro sintético de usuario #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9",
      "email": "carla.usuario3@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 4,
      "codigo": "USU-5874",
      "nome": "Diego Usuario",
      "status": "concluido",
      "valor": 338.74,
      "descricao": "Registro sintético de usuario #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9",
      "email": "diego.usuario4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "USU-4547",
      "nome": "Elena Usuario",
      "status": "cancelado",
      "valor": 165.47,
      "descricao": "Registro sintético de usuario #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9",
      "email": "elena.usuario5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "USU-5974",
      "nome": "Fábio Usuario",
      "status": "concluido",
      "valor": 109.74,
      "descricao": "Registro sintético de usuario #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9",
      "email": "fábio.usuario6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "USU-7178",
      "nome": "Gisele Usuario",
      "status": "concluido",
      "valor": 131.78,
      "descricao": "Registro sintético de usuario #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9",
      "email": "gisele.usuario7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "USU-9064",
      "nome": "Hugo Usuario",
      "status": "ativo",
      "valor": 40.64,
      "descricao": "Registro sintético de usuario #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9",
      "email": "hugo.usuario8@exemplo.local",
      "papel": "admin"
    }
  ],
  "item": [
    {
      "id": 1,
      "codigo": "ITE-8072",
      "nome": "Ana Item",
      "status": "ativo",
      "valor": 150.72,
      "descricao": "Registro sintético de item #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9"
    },
    {
      "id": 2,
      "codigo": "ITE-8275",
      "nome": "Bruno Item",
      "status": "cancelado",
      "valor": 282.75,
      "descricao": "Registro sintético de item #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9"
    },
    {
      "id": 3,
      "codigo": "ITE-6565",
      "nome": "Carla Item",
      "status": "pendente",
      "valor": 245.65,
      "descricao": "Registro sintético de item #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9"
    },
    {
      "id": 4,
      "codigo": "ITE-5025",
      "nome": "Diego Item",
      "status": "pendente",
      "valor": 150.25,
      "descricao": "Registro sintético de item #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9"
    },
    {
      "id": 5,
      "codigo": "ITE-2475",
      "nome": "Elena Item",
      "status": "cancelado",
      "valor": 14.75,
      "descricao": "Registro sintético de item #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9"
    },
    {
      "id": 6,
      "codigo": "ITE-1779",
      "nome": "Fábio Item",
      "status": "cancelado",
      "valor": 167.79,
      "descricao": "Registro sintético de item #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9"
    },
    {
      "id": 7,
      "codigo": "ITE-5843",
      "nome": "Gisele Item",
      "status": "cancelado",
      "valor": 338.43,
      "descricao": "Registro sintético de item #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9"
    },
    {
      "id": 8,
      "codigo": "ITE-1480",
      "nome": "Hugo Item",
      "status": "ativo",
      "valor": 104.8,
      "descricao": "Registro sintético de item #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9"
    }
  ],
  "transacao": [
    {
      "id": 1,
      "codigo": "TRA-3222",
      "nome": "Ana Transacao",
      "status": "concluido",
      "valor": 452.22,
      "descricao": "Registro sintético de transacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9",
      "referencia": "REF-44222",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "TRA-8660",
      "nome": "Bruno Transacao",
      "status": "ativo",
      "valor": 136.6,
      "descricao": "Registro sintético de transacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9",
      "referencia": "REF-62660",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "TRA-2809",
      "nome": "Carla Transacao",
      "status": "pendente",
      "valor": 238.09,
      "descricao": "Registro sintético de transacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9",
      "referencia": "REF-22809",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "TRA-6563",
      "nome": "Diego Transacao",
      "status": "cancelado",
      "valor": 55.63,
      "descricao": "Registro sintético de transacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9",
      "referencia": "REF-54563",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "TRA-3581",
      "nome": "Elena Transacao",
      "status": "pendente",
      "valor": 135.81,
      "descricao": "Registro sintético de transacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9",
      "referencia": "REF-12581",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "TRA-3603",
      "nome": "Fábio Transacao",
      "status": "cancelado",
      "valor": 106.03,
      "descricao": "Registro sintético de transacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9",
      "referencia": "REF-09603",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "TRA-4392",
      "nome": "Gisele Transacao",
      "status": "ativo",
      "valor": 153.92,
      "descricao": "Registro sintético de transacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9",
      "referencia": "REF-14392",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "TRA-6119",
      "nome": "Hugo Transacao",
      "status": "cancelado",
      "valor": 501.19,
      "descricao": "Registro sintético de transacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11e4015da9",
      "referencia": "REF-99119",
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

