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
      "codigo": "USU-3054",
      "nome": "Ana Usuario",
      "status": "concluido",
      "valor": 380.54,
      "descricao": "Registro sintético de usuario #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8",
      "email": "ana.usuario1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "USU-2876",
      "nome": "Bruno Usuario",
      "status": "ativo",
      "valor": 38.76,
      "descricao": "Registro sintético de usuario #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8",
      "email": "bruno.usuario2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "USU-9445",
      "nome": "Carla Usuario",
      "status": "pendente",
      "valor": 454.45,
      "descricao": "Registro sintético de usuario #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8",
      "email": "carla.usuario3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "USU-1919",
      "nome": "Diego Usuario",
      "status": "cancelado",
      "valor": 299.19,
      "descricao": "Registro sintético de usuario #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8",
      "email": "diego.usuario4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "USU-1178",
      "nome": "Elena Usuario",
      "status": "concluido",
      "valor": 191.78,
      "descricao": "Registro sintético de usuario #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8",
      "email": "elena.usuario5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "USU-6155",
      "nome": "Fábio Usuario",
      "status": "cancelado",
      "valor": 251.55,
      "descricao": "Registro sintético de usuario #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8",
      "email": "fábio.usuario6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "USU-3177",
      "nome": "Gisele Usuario",
      "status": "pendente",
      "valor": 171.77,
      "descricao": "Registro sintético de usuario #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8",
      "email": "gisele.usuario7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "USU-4668",
      "nome": "Hugo Usuario",
      "status": "ativo",
      "valor": 426.68,
      "descricao": "Registro sintético de usuario #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8",
      "email": "hugo.usuario8@exemplo.local",
      "papel": "admin"
    }
  ],
  "item": [
    {
      "id": 1,
      "codigo": "ITE-3852",
      "nome": "Ana Item",
      "status": "ativo",
      "valor": 178.52,
      "descricao": "Registro sintético de item #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8"
    },
    {
      "id": 2,
      "codigo": "ITE-3315",
      "nome": "Bruno Item",
      "status": "cancelado",
      "valor": 193.15,
      "descricao": "Registro sintético de item #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8"
    },
    {
      "id": 3,
      "codigo": "ITE-6586",
      "nome": "Carla Item",
      "status": "concluido",
      "valor": 125.86,
      "descricao": "Registro sintético de item #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8"
    },
    {
      "id": 4,
      "codigo": "ITE-4089",
      "nome": "Diego Item",
      "status": "pendente",
      "valor": 360.89,
      "descricao": "Registro sintético de item #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8"
    },
    {
      "id": 5,
      "codigo": "ITE-2519",
      "nome": "Elena Item",
      "status": "cancelado",
      "valor": 175.19,
      "descricao": "Registro sintético de item #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8"
    },
    {
      "id": 6,
      "codigo": "ITE-9652",
      "nome": "Fábio Item",
      "status": "ativo",
      "valor": 206.52,
      "descricao": "Registro sintético de item #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8"
    },
    {
      "id": 7,
      "codigo": "ITE-8098",
      "nome": "Gisele Item",
      "status": "concluido",
      "valor": 100.98,
      "descricao": "Registro sintético de item #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8"
    },
    {
      "id": 8,
      "codigo": "ITE-2558",
      "nome": "Hugo Item",
      "status": "concluido",
      "valor": 165.58,
      "descricao": "Registro sintético de item #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8"
    }
  ],
  "transacao": [
    {
      "id": 1,
      "codigo": "TRA-1963",
      "nome": "Ana Transacao",
      "status": "cancelado",
      "valor": 499.63,
      "descricao": "Registro sintético de transacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8",
      "referencia": "REF-48963",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "TRA-5002",
      "nome": "Bruno Transacao",
      "status": "concluido",
      "valor": 130.02,
      "descricao": "Registro sintético de transacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8",
      "referencia": "REF-62002",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "TRA-1601",
      "nome": "Carla Transacao",
      "status": "pendente",
      "valor": 456.01,
      "descricao": "Registro sintético de transacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8",
      "referencia": "REF-94601",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "TRA-1883",
      "nome": "Diego Transacao",
      "status": "cancelado",
      "valor": 418.83,
      "descricao": "Registro sintético de transacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8",
      "referencia": "REF-40883",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "TRA-6716",
      "nome": "Elena Transacao",
      "status": "ativo",
      "valor": 487.16,
      "descricao": "Registro sintético de transacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8",
      "referencia": "REF-97716",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "TRA-9867",
      "nome": "Fábio Transacao",
      "status": "cancelado",
      "valor": 128.67,
      "descricao": "Registro sintético de transacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8",
      "referencia": "REF-61867",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "TRA-7728",
      "nome": "Gisele Transacao",
      "status": "ativo",
      "valor": 457.28,
      "descricao": "Registro sintético de transacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8",
      "referencia": "REF-94728",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "TRA-1536",
      "nome": "Hugo Transacao",
      "status": "ativo",
      "valor": 285.36,
      "descricao": "Registro sintético de transacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a61ca188a8",
      "referencia": "REF-27536",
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

