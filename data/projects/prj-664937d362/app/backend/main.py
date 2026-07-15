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
      "codigo": "USU-5133",
      "nome": "Ana Usuario",
      "status": "pendente",
      "valor": 321.33,
      "descricao": "Registro sintético de usuario #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362",
      "email": "ana.usuario1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "USU-5572",
      "nome": "Bruno Usuario",
      "status": "ativo",
      "valor": 445.72,
      "descricao": "Registro sintético de usuario #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362",
      "email": "bruno.usuario2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "USU-8155",
      "nome": "Carla Usuario",
      "status": "cancelado",
      "valor": 231.55,
      "descricao": "Registro sintético de usuario #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362",
      "email": "carla.usuario3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "USU-4293",
      "nome": "Diego Usuario",
      "status": "pendente",
      "valor": 262.93,
      "descricao": "Registro sintético de usuario #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362",
      "email": "diego.usuario4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "USU-2161",
      "nome": "Elena Usuario",
      "status": "pendente",
      "valor": 381.61,
      "descricao": "Registro sintético de usuario #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362",
      "email": "elena.usuario5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "USU-1607",
      "nome": "Fábio Usuario",
      "status": "cancelado",
      "valor": 266.07,
      "descricao": "Registro sintético de usuario #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362",
      "email": "fábio.usuario6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "USU-7790",
      "nome": "Gisele Usuario",
      "status": "concluido",
      "valor": 307.9,
      "descricao": "Registro sintético de usuario #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362",
      "email": "gisele.usuario7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "USU-7602",
      "nome": "Hugo Usuario",
      "status": "concluido",
      "valor": 146.02,
      "descricao": "Registro sintético de usuario #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362",
      "email": "hugo.usuario8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "item": [
    {
      "id": 1,
      "codigo": "ITE-5855",
      "nome": "Ana Item",
      "status": "cancelado",
      "valor": 178.55,
      "descricao": "Registro sintético de item #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362"
    },
    {
      "id": 2,
      "codigo": "ITE-2556",
      "nome": "Bruno Item",
      "status": "ativo",
      "valor": 325.56,
      "descricao": "Registro sintético de item #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362"
    },
    {
      "id": 3,
      "codigo": "ITE-1715",
      "nome": "Carla Item",
      "status": "cancelado",
      "valor": 47.15,
      "descricao": "Registro sintético de item #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362"
    },
    {
      "id": 4,
      "codigo": "ITE-3630",
      "nome": "Diego Item",
      "status": "concluido",
      "valor": 346.3,
      "descricao": "Registro sintético de item #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362"
    },
    {
      "id": 5,
      "codigo": "ITE-2992",
      "nome": "Elena Item",
      "status": "ativo",
      "valor": 429.92,
      "descricao": "Registro sintético de item #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362"
    },
    {
      "id": 6,
      "codigo": "ITE-1741",
      "nome": "Fábio Item",
      "status": "pendente",
      "valor": 137.41,
      "descricao": "Registro sintético de item #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362"
    },
    {
      "id": 7,
      "codigo": "ITE-9346",
      "nome": "Gisele Item",
      "status": "concluido",
      "valor": 123.46,
      "descricao": "Registro sintético de item #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362"
    },
    {
      "id": 8,
      "codigo": "ITE-9214",
      "nome": "Hugo Item",
      "status": "concluido",
      "valor": 232.14,
      "descricao": "Registro sintético de item #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362"
    }
  ],
  "transacao": [
    {
      "id": 1,
      "codigo": "TRA-7946",
      "nome": "Ana Transacao",
      "status": "concluido",
      "valor": 419.46,
      "descricao": "Registro sintético de transacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362",
      "referencia": "REF-40946",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "TRA-4321",
      "nome": "Bruno Transacao",
      "status": "pendente",
      "valor": 103.21,
      "descricao": "Registro sintético de transacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362",
      "referencia": "REF-59321",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "TRA-6243",
      "nome": "Carla Transacao",
      "status": "cancelado",
      "valor": 132.43,
      "descricao": "Registro sintético de transacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362",
      "referencia": "REF-12243",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "TRA-9694",
      "nome": "Diego Transacao",
      "status": "concluido",
      "valor": 346.94,
      "descricao": "Registro sintético de transacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362",
      "referencia": "REF-33694",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "TRA-5431",
      "nome": "Elena Transacao",
      "status": "cancelado",
      "valor": 94.31,
      "descricao": "Registro sintético de transacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362",
      "referencia": "REF-08431",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "TRA-9533",
      "nome": "Fábio Transacao",
      "status": "pendente",
      "valor": 295.33,
      "descricao": "Registro sintético de transacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362",
      "referencia": "REF-28533",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "TRA-6083",
      "nome": "Gisele Transacao",
      "status": "cancelado",
      "valor": 30.83,
      "descricao": "Registro sintético de transacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362",
      "referencia": "REF-52083",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "TRA-4170",
      "nome": "Hugo Transacao",
      "status": "concluido",
      "valor": 201.7,
      "descricao": "Registro sintético de transacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-664937d362",
      "referencia": "REF-19170",
      "prioridade": "alta"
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

