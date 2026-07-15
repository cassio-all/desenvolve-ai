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
      "codigo": "USU-7627",
      "nome": "Ana Usuario",
      "status": "cancelado",
      "valor": 396.27,
      "descricao": "Registro sintético de usuario #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d",
      "email": "ana.usuario1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "USU-1284",
      "nome": "Bruno Usuario",
      "status": "ativo",
      "valor": 192.84,
      "descricao": "Registro sintético de usuario #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d",
      "email": "bruno.usuario2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "USU-8215",
      "nome": "Carla Usuario",
      "status": "cancelado",
      "valor": 202.15,
      "descricao": "Registro sintético de usuario #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d",
      "email": "carla.usuario3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "USU-7968",
      "nome": "Diego Usuario",
      "status": "ativo",
      "valor": 109.68,
      "descricao": "Registro sintético de usuario #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d",
      "email": "diego.usuario4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "USU-4572",
      "nome": "Elena Usuario",
      "status": "ativo",
      "valor": 95.72,
      "descricao": "Registro sintético de usuario #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d",
      "email": "elena.usuario5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "USU-6448",
      "nome": "Fábio Usuario",
      "status": "ativo",
      "valor": 104.48,
      "descricao": "Registro sintético de usuario #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d",
      "email": "fábio.usuario6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "USU-7314",
      "nome": "Gisele Usuario",
      "status": "concluido",
      "valor": 63.14,
      "descricao": "Registro sintético de usuario #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d",
      "email": "gisele.usuario7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "USU-9590",
      "nome": "Hugo Usuario",
      "status": "concluido",
      "valor": 115.9,
      "descricao": "Registro sintético de usuario #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d",
      "email": "hugo.usuario8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "item": [
    {
      "id": 1,
      "codigo": "ITE-4637",
      "nome": "Ana Item",
      "status": "pendente",
      "valor": 356.37,
      "descricao": "Registro sintético de item #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d"
    },
    {
      "id": 2,
      "codigo": "ITE-5477",
      "nome": "Bruno Item",
      "status": "pendente",
      "valor": 454.77,
      "descricao": "Registro sintético de item #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d"
    },
    {
      "id": 3,
      "codigo": "ITE-9968",
      "nome": "Carla Item",
      "status": "ativo",
      "valor": 429.68,
      "descricao": "Registro sintético de item #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d"
    },
    {
      "id": 4,
      "codigo": "ITE-1298",
      "nome": "Diego Item",
      "status": "concluido",
      "valor": 242.98,
      "descricao": "Registro sintético de item #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d"
    },
    {
      "id": 5,
      "codigo": "ITE-5490",
      "nome": "Elena Item",
      "status": "concluido",
      "valor": 504.9,
      "descricao": "Registro sintético de item #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d"
    },
    {
      "id": 6,
      "codigo": "ITE-8843",
      "nome": "Fábio Item",
      "status": "cancelado",
      "valor": 378.43,
      "descricao": "Registro sintético de item #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d"
    },
    {
      "id": 7,
      "codigo": "ITE-1417",
      "nome": "Gisele Item",
      "status": "pendente",
      "valor": 474.17,
      "descricao": "Registro sintético de item #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d"
    },
    {
      "id": 8,
      "codigo": "ITE-3899",
      "nome": "Hugo Item",
      "status": "cancelado",
      "valor": 458.99,
      "descricao": "Registro sintético de item #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d"
    }
  ],
  "transacao": [
    {
      "id": 1,
      "codigo": "TRA-2642",
      "nome": "Ana Transacao",
      "status": "concluido",
      "valor": 416.42,
      "descricao": "Registro sintético de transacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d",
      "referencia": "REF-90642",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "TRA-5438",
      "nome": "Bruno Transacao",
      "status": "concluido",
      "valor": 24.38,
      "descricao": "Registro sintético de transacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d",
      "referencia": "REF-51438",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "TRA-3463",
      "nome": "Carla Transacao",
      "status": "cancelado",
      "valor": 494.63,
      "descricao": "Registro sintético de transacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d",
      "referencia": "REF-98463",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "TRA-2364",
      "nome": "Diego Transacao",
      "status": "ativo",
      "valor": 63.64,
      "descricao": "Registro sintético de transacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d",
      "referencia": "REF-55364",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "TRA-2754",
      "nome": "Elena Transacao",
      "status": "concluido",
      "valor": 177.54,
      "descricao": "Registro sintético de transacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d",
      "referencia": "REF-66754",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "TRA-9932",
      "nome": "Fábio Transacao",
      "status": "ativo",
      "valor": 339.32,
      "descricao": "Registro sintético de transacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d",
      "referencia": "REF-32932",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "TRA-2943",
      "nome": "Gisele Transacao",
      "status": "cancelado",
      "valor": 269.43,
      "descricao": "Registro sintético de transacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d",
      "referencia": "REF-75943",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "TRA-8724",
      "nome": "Hugo Transacao",
      "status": "ativo",
      "valor": 107.24,
      "descricao": "Registro sintético de transacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a264c16b1d",
      "referencia": "REF-59724",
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

