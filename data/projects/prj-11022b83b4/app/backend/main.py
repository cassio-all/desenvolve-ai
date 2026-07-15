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
      "codigo": "USU-6853",
      "nome": "Ana Usuario",
      "status": "pendente",
      "valor": 498.53,
      "descricao": "Registro sintético de usuario #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4",
      "email": "ana.usuario1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "USU-4299",
      "nome": "Bruno Usuario",
      "status": "cancelado",
      "valor": 322.99,
      "descricao": "Registro sintético de usuario #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4",
      "email": "bruno.usuario2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "USU-6773",
      "nome": "Carla Usuario",
      "status": "pendente",
      "valor": 327.73,
      "descricao": "Registro sintético de usuario #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4",
      "email": "carla.usuario3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "USU-1975",
      "nome": "Diego Usuario",
      "status": "cancelado",
      "valor": 219.75,
      "descricao": "Registro sintético de usuario #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4",
      "email": "diego.usuario4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "USU-8535",
      "nome": "Elena Usuario",
      "status": "cancelado",
      "valor": 435.35,
      "descricao": "Registro sintético de usuario #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4",
      "email": "elena.usuario5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "USU-4076",
      "nome": "Fábio Usuario",
      "status": "ativo",
      "valor": 200.76,
      "descricao": "Registro sintético de usuario #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4",
      "email": "fábio.usuario6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "USU-2900",
      "nome": "Gisele Usuario",
      "status": "ativo",
      "valor": 189.0,
      "descricao": "Registro sintético de usuario #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4",
      "email": "gisele.usuario7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "USU-6452",
      "nome": "Hugo Usuario",
      "status": "ativo",
      "valor": 364.52,
      "descricao": "Registro sintético de usuario #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4",
      "email": "hugo.usuario8@exemplo.local",
      "papel": "admin"
    }
  ],
  "item": [
    {
      "id": 1,
      "codigo": "ITE-1645",
      "nome": "Ana Item",
      "status": "pendente",
      "valor": 156.45,
      "descricao": "Registro sintético de item #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4"
    },
    {
      "id": 2,
      "codigo": "ITE-6187",
      "nome": "Bruno Item",
      "status": "cancelado",
      "valor": 281.87,
      "descricao": "Registro sintético de item #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4"
    },
    {
      "id": 3,
      "codigo": "ITE-6573",
      "nome": "Carla Item",
      "status": "pendente",
      "valor": 295.73,
      "descricao": "Registro sintético de item #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4"
    },
    {
      "id": 4,
      "codigo": "ITE-8524",
      "nome": "Diego Item",
      "status": "ativo",
      "valor": 95.24,
      "descricao": "Registro sintético de item #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4"
    },
    {
      "id": 5,
      "codigo": "ITE-7256",
      "nome": "Elena Item",
      "status": "ativo",
      "valor": 262.56,
      "descricao": "Registro sintético de item #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4"
    },
    {
      "id": 6,
      "codigo": "ITE-5082",
      "nome": "Fábio Item",
      "status": "concluido",
      "valor": 210.82,
      "descricao": "Registro sintético de item #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4"
    },
    {
      "id": 7,
      "codigo": "ITE-3470",
      "nome": "Gisele Item",
      "status": "concluido",
      "valor": 484.7,
      "descricao": "Registro sintético de item #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4"
    },
    {
      "id": 8,
      "codigo": "ITE-3418",
      "nome": "Hugo Item",
      "status": "concluido",
      "valor": 74.18,
      "descricao": "Registro sintético de item #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4"
    }
  ],
  "transacao": [
    {
      "id": 1,
      "codigo": "TRA-4929",
      "nome": "Ana Transacao",
      "status": "pendente",
      "valor": 349.29,
      "descricao": "Registro sintético de transacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4",
      "referencia": "REF-33929",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "TRA-6812",
      "nome": "Bruno Transacao",
      "status": "ativo",
      "valor": 398.12,
      "descricao": "Registro sintético de transacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4",
      "referencia": "REF-38812",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "TRA-7725",
      "nome": "Carla Transacao",
      "status": "pendente",
      "valor": 387.25,
      "descricao": "Registro sintético de transacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4",
      "referencia": "REF-37725",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "TRA-1578",
      "nome": "Diego Transacao",
      "status": "concluido",
      "valor": 395.78,
      "descricao": "Registro sintético de transacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4",
      "referencia": "REF-88578",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "TRA-7149",
      "nome": "Elena Transacao",
      "status": "pendente",
      "valor": 361.49,
      "descricao": "Registro sintético de transacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4",
      "referencia": "REF-85149",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "TRA-1911",
      "nome": "Fábio Transacao",
      "status": "cancelado",
      "valor": 429.11,
      "descricao": "Registro sintético de transacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4",
      "referencia": "REF-41911",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "TRA-4567",
      "nome": "Gisele Transacao",
      "status": "cancelado",
      "valor": 385.67,
      "descricao": "Registro sintético de transacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4",
      "referencia": "REF-37567",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "TRA-8196",
      "nome": "Hugo Transacao",
      "status": "ativo",
      "valor": 161.96,
      "descricao": "Registro sintético de transacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-11022b83b4",
      "referencia": "REF-15196",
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

