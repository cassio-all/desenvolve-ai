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
      "codigo": "USU-8042",
      "nome": "Ana Usuario",
      "status": "concluido",
      "valor": 50.42,
      "descricao": "Registro sintético de usuario #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0",
      "email": "ana.usuario1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "USU-2489",
      "nome": "Bruno Usuario",
      "status": "pendente",
      "valor": 204.89,
      "descricao": "Registro sintético de usuario #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0",
      "email": "bruno.usuario2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "USU-5905",
      "nome": "Carla Usuario",
      "status": "pendente",
      "valor": 499.05,
      "descricao": "Registro sintético de usuario #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0",
      "email": "carla.usuario3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "USU-6425",
      "nome": "Diego Usuario",
      "status": "pendente",
      "valor": 364.25,
      "descricao": "Registro sintético de usuario #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0",
      "email": "diego.usuario4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "USU-3576",
      "nome": "Elena Usuario",
      "status": "ativo",
      "valor": 65.76,
      "descricao": "Registro sintético de usuario #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0",
      "email": "elena.usuario5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "USU-6130",
      "nome": "Fábio Usuario",
      "status": "concluido",
      "valor": 311.3,
      "descricao": "Registro sintético de usuario #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0",
      "email": "fábio.usuario6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "USU-3832",
      "nome": "Gisele Usuario",
      "status": "ativo",
      "valor": 28.32,
      "descricao": "Registro sintético de usuario #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0",
      "email": "gisele.usuario7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "USU-8960",
      "nome": "Hugo Usuario",
      "status": "ativo",
      "valor": 259.6,
      "descricao": "Registro sintético de usuario #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0",
      "email": "hugo.usuario8@exemplo.local",
      "papel": "admin"
    }
  ],
  "item": [
    {
      "id": 1,
      "codigo": "ITE-1120",
      "nome": "Ana Item",
      "status": "ativo",
      "valor": 11.2,
      "descricao": "Registro sintético de item #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0"
    },
    {
      "id": 2,
      "codigo": "ITE-6646",
      "nome": "Bruno Item",
      "status": "concluido",
      "valor": 286.46,
      "descricao": "Registro sintético de item #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0"
    },
    {
      "id": 3,
      "codigo": "ITE-9069",
      "nome": "Carla Item",
      "status": "pendente",
      "valor": 220.69,
      "descricao": "Registro sintético de item #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0"
    },
    {
      "id": 4,
      "codigo": "ITE-2801",
      "nome": "Diego Item",
      "status": "pendente",
      "valor": 368.01,
      "descricao": "Registro sintético de item #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0"
    },
    {
      "id": 5,
      "codigo": "ITE-9646",
      "nome": "Elena Item",
      "status": "concluido",
      "valor": 106.46,
      "descricao": "Registro sintético de item #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0"
    },
    {
      "id": 6,
      "codigo": "ITE-5920",
      "nome": "Fábio Item",
      "status": "ativo",
      "valor": 329.2,
      "descricao": "Registro sintético de item #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0"
    },
    {
      "id": 7,
      "codigo": "ITE-1508",
      "nome": "Gisele Item",
      "status": "ativo",
      "valor": 465.08,
      "descricao": "Registro sintético de item #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0"
    },
    {
      "id": 8,
      "codigo": "ITE-4286",
      "nome": "Hugo Item",
      "status": "concluido",
      "valor": 212.86,
      "descricao": "Registro sintético de item #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0"
    }
  ],
  "transacao": [
    {
      "id": 1,
      "codigo": "TRA-8270",
      "nome": "Ana Transacao",
      "status": "concluido",
      "valor": 312.7,
      "descricao": "Registro sintético de transacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0",
      "referencia": "REF-30270",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "TRA-5805",
      "nome": "Bruno Transacao",
      "status": "pendente",
      "valor": 118.05,
      "descricao": "Registro sintético de transacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0",
      "referencia": "REF-60805",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "TRA-8886",
      "nome": "Carla Transacao",
      "status": "concluido",
      "valor": 468.86,
      "descricao": "Registro sintético de transacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0",
      "referencia": "REF-45886",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "TRA-1974",
      "nome": "Diego Transacao",
      "status": "concluido",
      "valor": 249.74,
      "descricao": "Registro sintético de transacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0",
      "referencia": "REF-23974",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "TRA-8155",
      "nome": "Elena Transacao",
      "status": "cancelado",
      "valor": 371.55,
      "descricao": "Registro sintético de transacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0",
      "referencia": "REF-86155",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "TRA-1543",
      "nome": "Fábio Transacao",
      "status": "cancelado",
      "valor": 205.43,
      "descricao": "Registro sintético de transacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0",
      "referencia": "REF-19543",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "TRA-3387",
      "nome": "Gisele Transacao",
      "status": "cancelado",
      "valor": 483.87,
      "descricao": "Registro sintético de transacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0",
      "referencia": "REF-47387",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "TRA-7383",
      "nome": "Hugo Transacao",
      "status": "cancelado",
      "valor": 493.83,
      "descricao": "Registro sintético de transacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b22b6ad2a0",
      "referencia": "REF-98383",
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

