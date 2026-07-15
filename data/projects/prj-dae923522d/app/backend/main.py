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
      "codigo": "USU-9221",
      "nome": "Ana Usuario",
      "status": "pendente",
      "valor": 312.21,
      "descricao": "Registro sintético de usuario #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d",
      "email": "ana.usuario1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "USU-3987",
      "nome": "Bruno Usuario",
      "status": "cancelado",
      "valor": 59.87,
      "descricao": "Registro sintético de usuario #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d",
      "email": "bruno.usuario2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "USU-3851",
      "nome": "Carla Usuario",
      "status": "cancelado",
      "valor": 28.51,
      "descricao": "Registro sintético de usuario #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d",
      "email": "carla.usuario3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "USU-2884",
      "nome": "Diego Usuario",
      "status": "ativo",
      "valor": 88.84,
      "descricao": "Registro sintético de usuario #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d",
      "email": "diego.usuario4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "USU-4630",
      "nome": "Elena Usuario",
      "status": "concluido",
      "valor": 286.3,
      "descricao": "Registro sintético de usuario #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d",
      "email": "elena.usuario5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "USU-5619",
      "nome": "Fábio Usuario",
      "status": "cancelado",
      "valor": 146.19,
      "descricao": "Registro sintético de usuario #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d",
      "email": "fábio.usuario6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "USU-6010",
      "nome": "Gisele Usuario",
      "status": "concluido",
      "valor": 490.1,
      "descricao": "Registro sintético de usuario #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d",
      "email": "gisele.usuario7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "USU-6894",
      "nome": "Hugo Usuario",
      "status": "concluido",
      "valor": 418.94,
      "descricao": "Registro sintético de usuario #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d",
      "email": "hugo.usuario8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "item": [
    {
      "id": 1,
      "codigo": "ITE-6709",
      "nome": "Ana Item",
      "status": "pendente",
      "valor": 237.09,
      "descricao": "Registro sintético de item #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d"
    },
    {
      "id": 2,
      "codigo": "ITE-7546",
      "nome": "Bruno Item",
      "status": "concluido",
      "valor": 355.46,
      "descricao": "Registro sintético de item #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d"
    },
    {
      "id": 3,
      "codigo": "ITE-1387",
      "nome": "Carla Item",
      "status": "cancelado",
      "valor": 103.87,
      "descricao": "Registro sintético de item #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d"
    },
    {
      "id": 4,
      "codigo": "ITE-4977",
      "nome": "Diego Item",
      "status": "pendente",
      "valor": 419.77,
      "descricao": "Registro sintético de item #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d"
    },
    {
      "id": 5,
      "codigo": "ITE-5976",
      "nome": "Elena Item",
      "status": "ativo",
      "valor": 499.76,
      "descricao": "Registro sintético de item #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d"
    },
    {
      "id": 6,
      "codigo": "ITE-5646",
      "nome": "Fábio Item",
      "status": "concluido",
      "valor": 166.46,
      "descricao": "Registro sintético de item #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d"
    },
    {
      "id": 7,
      "codigo": "ITE-8205",
      "nome": "Gisele Item",
      "status": "pendente",
      "valor": 422.05,
      "descricao": "Registro sintético de item #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d"
    },
    {
      "id": 8,
      "codigo": "ITE-8303",
      "nome": "Hugo Item",
      "status": "cancelado",
      "valor": 353.03,
      "descricao": "Registro sintético de item #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d"
    }
  ],
  "transacao": [
    {
      "id": 1,
      "codigo": "TRA-4841",
      "nome": "Ana Transacao",
      "status": "pendente",
      "valor": 308.41,
      "descricao": "Registro sintético de transacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d",
      "referencia": "REF-79841",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "TRA-5067",
      "nome": "Bruno Transacao",
      "status": "cancelado",
      "valor": 320.67,
      "descricao": "Registro sintético de transacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d",
      "referencia": "REF-81067",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "TRA-7116",
      "nome": "Carla Transacao",
      "status": "ativo",
      "valor": 491.16,
      "descricao": "Registro sintético de transacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d",
      "referencia": "REF-48116",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "TRA-4861",
      "nome": "Diego Transacao",
      "status": "pendente",
      "valor": 428.61,
      "descricao": "Registro sintético de transacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d",
      "referencia": "REF-41861",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "TRA-5287",
      "nome": "Elena Transacao",
      "status": "cancelado",
      "valor": 372.87,
      "descricao": "Registro sintético de transacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d",
      "referencia": "REF-86287",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "TRA-9715",
      "nome": "Fábio Transacao",
      "status": "cancelado",
      "valor": 487.15,
      "descricao": "Registro sintético de transacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d",
      "referencia": "REF-97715",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "TRA-8676",
      "nome": "Gisele Transacao",
      "status": "ativo",
      "valor": 286.76,
      "descricao": "Registro sintético de transacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d",
      "referencia": "REF-27676",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "TRA-5058",
      "nome": "Hugo Transacao",
      "status": "concluido",
      "valor": 300.58,
      "descricao": "Registro sintético de transacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-dae923522d",
      "referencia": "REF-79058",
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

