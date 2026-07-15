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
      "codigo": "USU-8534",
      "nome": "Ana Usuario",
      "status": "concluido",
      "valor": 385.34,
      "descricao": "Registro sintético de usuario #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa",
      "email": "ana.usuario1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "USU-9940",
      "nome": "Bruno Usuario",
      "status": "ativo",
      "valor": 379.4,
      "descricao": "Registro sintético de usuario #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa",
      "email": "bruno.usuario2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "USU-6352",
      "nome": "Carla Usuario",
      "status": "ativo",
      "valor": 243.52,
      "descricao": "Registro sintético de usuario #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa",
      "email": "carla.usuario3@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 4,
      "codigo": "USU-3229",
      "nome": "Diego Usuario",
      "status": "pendente",
      "valor": 252.29,
      "descricao": "Registro sintético de usuario #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa",
      "email": "diego.usuario4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "USU-2814",
      "nome": "Elena Usuario",
      "status": "concluido",
      "valor": 288.14,
      "descricao": "Registro sintético de usuario #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa",
      "email": "elena.usuario5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "USU-4724",
      "nome": "Fábio Usuario",
      "status": "ativo",
      "valor": 227.24,
      "descricao": "Registro sintético de usuario #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa",
      "email": "fábio.usuario6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "USU-6839",
      "nome": "Gisele Usuario",
      "status": "cancelado",
      "valor": 308.39,
      "descricao": "Registro sintético de usuario #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa",
      "email": "gisele.usuario7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "USU-8670",
      "nome": "Hugo Usuario",
      "status": "concluido",
      "valor": 466.7,
      "descricao": "Registro sintético de usuario #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa",
      "email": "hugo.usuario8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "item": [
    {
      "id": 1,
      "codigo": "ITE-7530",
      "nome": "Ana Item",
      "status": "concluido",
      "valor": 445.3,
      "descricao": "Registro sintético de item #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa"
    },
    {
      "id": 2,
      "codigo": "ITE-6240",
      "nome": "Bruno Item",
      "status": "ativo",
      "valor": 362.4,
      "descricao": "Registro sintético de item #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa"
    },
    {
      "id": 3,
      "codigo": "ITE-8025",
      "nome": "Carla Item",
      "status": "pendente",
      "valor": 420.25,
      "descricao": "Registro sintético de item #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa"
    },
    {
      "id": 4,
      "codigo": "ITE-2702",
      "nome": "Diego Item",
      "status": "concluido",
      "valor": 277.02,
      "descricao": "Registro sintético de item #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa"
    },
    {
      "id": 5,
      "codigo": "ITE-5288",
      "nome": "Elena Item",
      "status": "ativo",
      "valor": 272.88,
      "descricao": "Registro sintético de item #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa"
    },
    {
      "id": 6,
      "codigo": "ITE-5380",
      "nome": "Fábio Item",
      "status": "ativo",
      "valor": 113.8,
      "descricao": "Registro sintético de item #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa"
    },
    {
      "id": 7,
      "codigo": "ITE-3385",
      "nome": "Gisele Item",
      "status": "pendente",
      "valor": 353.85,
      "descricao": "Registro sintético de item #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa"
    },
    {
      "id": 8,
      "codigo": "ITE-6396",
      "nome": "Hugo Item",
      "status": "ativo",
      "valor": 273.96,
      "descricao": "Registro sintético de item #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa"
    }
  ],
  "transacao": [
    {
      "id": 1,
      "codigo": "TRA-5631",
      "nome": "Ana Transacao",
      "status": "cancelado",
      "valor": 256.31,
      "descricao": "Registro sintético de transacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa",
      "referencia": "REF-24631",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "TRA-5796",
      "nome": "Bruno Transacao",
      "status": "ativo",
      "valor": 497.96,
      "descricao": "Registro sintético de transacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa",
      "referencia": "REF-98796",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "TRA-7495",
      "nome": "Carla Transacao",
      "status": "cancelado",
      "valor": 464.95,
      "descricao": "Registro sintético de transacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa",
      "referencia": "REF-95495",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "TRA-1179",
      "nome": "Diego Transacao",
      "status": "cancelado",
      "valor": 361.79,
      "descricao": "Registro sintético de transacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa",
      "referencia": "REF-35179",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "TRA-7497",
      "nome": "Elena Transacao",
      "status": "pendente",
      "valor": 354.97,
      "descricao": "Registro sintético de transacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa",
      "referencia": "REF-34497",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "TRA-6456",
      "nome": "Fábio Transacao",
      "status": "ativo",
      "valor": 154.56,
      "descricao": "Registro sintético de transacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa",
      "referencia": "REF-64456",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "TRA-2694",
      "nome": "Gisele Transacao",
      "status": "concluido",
      "valor": 286.94,
      "descricao": "Registro sintético de transacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa",
      "referencia": "REF-77694",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "TRA-3584",
      "nome": "Hugo Transacao",
      "status": "ativo",
      "valor": 265.84,
      "descricao": "Registro sintético de transacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7884ba0fa",
      "referencia": "REF-25584",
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

