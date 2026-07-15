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
      "codigo": "USU-1144",
      "nome": "Ana Usuario",
      "status": "ativo",
      "valor": 231.44,
      "descricao": "Registro sintético de usuario #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2",
      "email": "ana.usuario1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "USU-6653",
      "nome": "Bruno Usuario",
      "status": "pendente",
      "valor": 46.53,
      "descricao": "Registro sintético de usuario #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2",
      "email": "bruno.usuario2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "USU-1315",
      "nome": "Carla Usuario",
      "status": "cancelado",
      "valor": 13.15,
      "descricao": "Registro sintético de usuario #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2",
      "email": "carla.usuario3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "USU-5037",
      "nome": "Diego Usuario",
      "status": "pendente",
      "valor": 220.37,
      "descricao": "Registro sintético de usuario #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2",
      "email": "diego.usuario4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "USU-2285",
      "nome": "Elena Usuario",
      "status": "pendente",
      "valor": 502.85,
      "descricao": "Registro sintético de usuario #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2",
      "email": "elena.usuario5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "USU-6982",
      "nome": "Fábio Usuario",
      "status": "concluido",
      "valor": 59.82,
      "descricao": "Registro sintético de usuario #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2",
      "email": "fábio.usuario6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "USU-7964",
      "nome": "Gisele Usuario",
      "status": "ativo",
      "valor": 429.64,
      "descricao": "Registro sintético de usuario #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2",
      "email": "gisele.usuario7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "USU-6014",
      "nome": "Hugo Usuario",
      "status": "concluido",
      "valor": 310.14,
      "descricao": "Registro sintético de usuario #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2",
      "email": "hugo.usuario8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "item": [
    {
      "id": 1,
      "codigo": "ITE-7801",
      "nome": "Ana Item",
      "status": "pendente",
      "valor": 358.01,
      "descricao": "Registro sintético de item #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2"
    },
    {
      "id": 2,
      "codigo": "ITE-4181",
      "nome": "Bruno Item",
      "status": "pendente",
      "valor": 261.81,
      "descricao": "Registro sintético de item #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2"
    },
    {
      "id": 3,
      "codigo": "ITE-5939",
      "nome": "Carla Item",
      "status": "cancelado",
      "valor": 349.39,
      "descricao": "Registro sintético de item #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2"
    },
    {
      "id": 4,
      "codigo": "ITE-2189",
      "nome": "Diego Item",
      "status": "pendente",
      "valor": 451.89,
      "descricao": "Registro sintético de item #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2"
    },
    {
      "id": 5,
      "codigo": "ITE-6902",
      "nome": "Elena Item",
      "status": "concluido",
      "valor": 19.02,
      "descricao": "Registro sintético de item #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2"
    },
    {
      "id": 6,
      "codigo": "ITE-1880",
      "nome": "Fábio Item",
      "status": "ativo",
      "valor": 498.8,
      "descricao": "Registro sintético de item #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2"
    },
    {
      "id": 7,
      "codigo": "ITE-5441",
      "nome": "Gisele Item",
      "status": "pendente",
      "valor": 14.41,
      "descricao": "Registro sintético de item #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2"
    },
    {
      "id": 8,
      "codigo": "ITE-5297",
      "nome": "Hugo Item",
      "status": "pendente",
      "valor": 52.97,
      "descricao": "Registro sintético de item #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2"
    }
  ],
  "transacao": [
    {
      "id": 1,
      "codigo": "TRA-5556",
      "nome": "Ana Transacao",
      "status": "ativo",
      "valor": 35.56,
      "descricao": "Registro sintético de transacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2",
      "referencia": "REF-52556",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "TRA-2526",
      "nome": "Bruno Transacao",
      "status": "concluido",
      "valor": 495.26,
      "descricao": "Registro sintético de transacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2",
      "referencia": "REF-98526",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "TRA-2006",
      "nome": "Carla Transacao",
      "status": "concluido",
      "valor": 450.06,
      "descricao": "Registro sintético de transacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2",
      "referencia": "REF-94006",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "TRA-5197",
      "nome": "Diego Transacao",
      "status": "pendente",
      "valor": 261.97,
      "descricao": "Registro sintético de transacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2",
      "referencia": "REF-75197",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "TRA-6657",
      "nome": "Elena Transacao",
      "status": "pendente",
      "valor": 46.57,
      "descricao": "Registro sintético de transacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2",
      "referencia": "REF-53657",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "TRA-9920",
      "nome": "Fábio Transacao",
      "status": "ativo",
      "valor": 219.2,
      "descricao": "Registro sintético de transacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2",
      "referencia": "REF-20920",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "TRA-5752",
      "nome": "Gisele Transacao",
      "status": "ativo",
      "valor": 457.52,
      "descricao": "Registro sintético de transacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2",
      "referencia": "REF-44752",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "TRA-4425",
      "nome": "Hugo Transacao",
      "status": "pendente",
      "valor": 494.25,
      "descricao": "Registro sintético de transacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-97c1477ce2",
      "referencia": "REF-98425",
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

