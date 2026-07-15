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
      "codigo": "USU-6872",
      "nome": "Ana Usuario",
      "status": "ativo",
      "valor": 68.72,
      "descricao": "Registro sintético de usuario #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca",
      "email": "ana.usuario1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "USU-5032",
      "nome": "Bruno Usuario",
      "status": "ativo",
      "valor": 340.32,
      "descricao": "Registro sintético de usuario #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca",
      "email": "bruno.usuario2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "USU-2731",
      "nome": "Carla Usuario",
      "status": "cancelado",
      "valor": 347.31,
      "descricao": "Registro sintético de usuario #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca",
      "email": "carla.usuario3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "USU-9043",
      "nome": "Diego Usuario",
      "status": "cancelado",
      "valor": 490.43,
      "descricao": "Registro sintético de usuario #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca",
      "email": "diego.usuario4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "USU-8104",
      "nome": "Elena Usuario",
      "status": "ativo",
      "valor": 471.04,
      "descricao": "Registro sintético de usuario #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca",
      "email": "elena.usuario5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "USU-5137",
      "nome": "Fábio Usuario",
      "status": "pendente",
      "valor": 31.37,
      "descricao": "Registro sintético de usuario #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca",
      "email": "fábio.usuario6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "USU-8280",
      "nome": "Gisele Usuario",
      "status": "ativo",
      "valor": 242.8,
      "descricao": "Registro sintético de usuario #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca",
      "email": "gisele.usuario7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "USU-8212",
      "nome": "Hugo Usuario",
      "status": "ativo",
      "valor": 372.12,
      "descricao": "Registro sintético de usuario #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca",
      "email": "hugo.usuario8@exemplo.local",
      "papel": "admin"
    }
  ],
  "item": [
    {
      "id": 1,
      "codigo": "ITE-1880",
      "nome": "Ana Item",
      "status": "ativo",
      "valor": 148.8,
      "descricao": "Registro sintético de item #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca"
    },
    {
      "id": 2,
      "codigo": "ITE-2185",
      "nome": "Bruno Item",
      "status": "pendente",
      "valor": 121.85,
      "descricao": "Registro sintético de item #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca"
    },
    {
      "id": 3,
      "codigo": "ITE-2696",
      "nome": "Carla Item",
      "status": "ativo",
      "valor": 456.96,
      "descricao": "Registro sintético de item #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca"
    },
    {
      "id": 4,
      "codigo": "ITE-3939",
      "nome": "Diego Item",
      "status": "cancelado",
      "valor": 429.39,
      "descricao": "Registro sintético de item #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca"
    },
    {
      "id": 5,
      "codigo": "ITE-3737",
      "nome": "Elena Item",
      "status": "pendente",
      "valor": 57.37,
      "descricao": "Registro sintético de item #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca"
    },
    {
      "id": 6,
      "codigo": "ITE-4033",
      "nome": "Fábio Item",
      "status": "pendente",
      "valor": 80.33,
      "descricao": "Registro sintético de item #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca"
    },
    {
      "id": 7,
      "codigo": "ITE-5186",
      "nome": "Gisele Item",
      "status": "concluido",
      "valor": 201.86,
      "descricao": "Registro sintético de item #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca"
    },
    {
      "id": 8,
      "codigo": "ITE-3121",
      "nome": "Hugo Item",
      "status": "pendente",
      "valor": 371.21,
      "descricao": "Registro sintético de item #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca"
    }
  ],
  "transacao": [
    {
      "id": 1,
      "codigo": "TRA-3855",
      "nome": "Ana Transacao",
      "status": "cancelado",
      "valor": 388.55,
      "descricao": "Registro sintético de transacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca",
      "referencia": "REF-87855",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "TRA-9764",
      "nome": "Bruno Transacao",
      "status": "ativo",
      "valor": 247.64,
      "descricao": "Registro sintético de transacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca",
      "referencia": "REF-23764",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "TRA-7352",
      "nome": "Carla Transacao",
      "status": "ativo",
      "valor": 213.52,
      "descricao": "Registro sintético de transacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca",
      "referencia": "REF-20352",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "TRA-2350",
      "nome": "Diego Transacao",
      "status": "concluido",
      "valor": 363.5,
      "descricao": "Registro sintético de transacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca",
      "referencia": "REF-85350",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "TRA-7606",
      "nome": "Elena Transacao",
      "status": "concluido",
      "valor": 116.06,
      "descricao": "Registro sintético de transacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca",
      "referencia": "REF-60606",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "TRA-6939",
      "nome": "Fábio Transacao",
      "status": "cancelado",
      "valor": 79.39,
      "descricao": "Registro sintético de transacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca",
      "referencia": "REF-56939",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "TRA-4013",
      "nome": "Gisele Transacao",
      "status": "pendente",
      "valor": 220.13,
      "descricao": "Registro sintético de transacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca",
      "referencia": "REF-71013",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "TRA-7998",
      "nome": "Hugo Transacao",
      "status": "concluido",
      "valor": 459.98,
      "descricao": "Registro sintético de transacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25e9d8fbca",
      "referencia": "REF-44998",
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

