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
      "codigo": "USU-1207",
      "nome": "Ana Usuario",
      "status": "cancelado",
      "valor": 62.07,
      "descricao": "Registro sintético de usuario #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4",
      "email": "ana.usuario1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "USU-1472",
      "nome": "Bruno Usuario",
      "status": "ativo",
      "valor": 134.72,
      "descricao": "Registro sintético de usuario #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4",
      "email": "bruno.usuario2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "USU-4809",
      "nome": "Carla Usuario",
      "status": "pendente",
      "valor": 388.09,
      "descricao": "Registro sintético de usuario #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4",
      "email": "carla.usuario3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "USU-8813",
      "nome": "Diego Usuario",
      "status": "pendente",
      "valor": 88.13,
      "descricao": "Registro sintético de usuario #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4",
      "email": "diego.usuario4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "USU-2703",
      "nome": "Elena Usuario",
      "status": "cancelado",
      "valor": 17.03,
      "descricao": "Registro sintético de usuario #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4",
      "email": "elena.usuario5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "USU-1332",
      "nome": "Fábio Usuario",
      "status": "ativo",
      "valor": 123.32,
      "descricao": "Registro sintético de usuario #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4",
      "email": "fábio.usuario6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "USU-8886",
      "nome": "Gisele Usuario",
      "status": "concluido",
      "valor": 448.86,
      "descricao": "Registro sintético de usuario #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4",
      "email": "gisele.usuario7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "USU-3882",
      "nome": "Hugo Usuario",
      "status": "concluido",
      "valor": 88.82,
      "descricao": "Registro sintético de usuario #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4",
      "email": "hugo.usuario8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "item": [
    {
      "id": 1,
      "codigo": "ITE-7080",
      "nome": "Ana Item",
      "status": "ativo",
      "valor": 110.8,
      "descricao": "Registro sintético de item #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4"
    },
    {
      "id": 2,
      "codigo": "ITE-3273",
      "nome": "Bruno Item",
      "status": "pendente",
      "valor": 172.73,
      "descricao": "Registro sintético de item #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4"
    },
    {
      "id": 3,
      "codigo": "ITE-3113",
      "nome": "Carla Item",
      "status": "pendente",
      "valor": 241.13,
      "descricao": "Registro sintético de item #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4"
    },
    {
      "id": 4,
      "codigo": "ITE-4437",
      "nome": "Diego Item",
      "status": "pendente",
      "valor": 174.37,
      "descricao": "Registro sintético de item #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4"
    },
    {
      "id": 5,
      "codigo": "ITE-1290",
      "nome": "Elena Item",
      "status": "concluido",
      "valor": 52.9,
      "descricao": "Registro sintético de item #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4"
    },
    {
      "id": 6,
      "codigo": "ITE-6413",
      "nome": "Fábio Item",
      "status": "pendente",
      "valor": 374.13,
      "descricao": "Registro sintético de item #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4"
    },
    {
      "id": 7,
      "codigo": "ITE-1884",
      "nome": "Gisele Item",
      "status": "ativo",
      "valor": 48.84,
      "descricao": "Registro sintético de item #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4"
    },
    {
      "id": 8,
      "codigo": "ITE-9356",
      "nome": "Hugo Item",
      "status": "ativo",
      "valor": 313.56,
      "descricao": "Registro sintético de item #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4"
    }
  ],
  "transacao": [
    {
      "id": 1,
      "codigo": "TRA-6523",
      "nome": "Ana Transacao",
      "status": "cancelado",
      "valor": 505.23,
      "descricao": "Registro sintético de transacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4",
      "referencia": "REF-99523",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "TRA-3762",
      "nome": "Bruno Transacao",
      "status": "concluido",
      "valor": 317.62,
      "descricao": "Registro sintético de transacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4",
      "referencia": "REF-30762",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "TRA-1796",
      "nome": "Carla Transacao",
      "status": "ativo",
      "valor": 127.96,
      "descricao": "Registro sintético de transacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4",
      "referencia": "REF-61796",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "TRA-7588",
      "nome": "Diego Transacao",
      "status": "ativo",
      "valor": 185.88,
      "descricao": "Registro sintético de transacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4",
      "referencia": "REF-67588",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "TRA-4467",
      "nome": "Elena Transacao",
      "status": "cancelado",
      "valor": 314.67,
      "descricao": "Registro sintético de transacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4",
      "referencia": "REF-80467",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "TRA-1944",
      "nome": "Fábio Transacao",
      "status": "ativo",
      "valor": 419.44,
      "descricao": "Registro sintético de transacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4",
      "referencia": "REF-40944",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "TRA-7522",
      "nome": "Gisele Transacao",
      "status": "concluido",
      "valor": 175.22,
      "descricao": "Registro sintético de transacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4",
      "referencia": "REF-66522",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "TRA-1257",
      "nome": "Hugo Transacao",
      "status": "pendente",
      "valor": 142.57,
      "descricao": "Registro sintético de transacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bbb1a6b2b4",
      "referencia": "REF-13257",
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

