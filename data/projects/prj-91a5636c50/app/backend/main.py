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
      "codigo": "USU-9387",
      "nome": "Ana Usuario",
      "status": "cancelado",
      "valor": 393.87,
      "descricao": "Registro sintético de usuario #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50",
      "email": "ana.usuario1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "USU-4051",
      "nome": "Bruno Usuario",
      "status": "cancelado",
      "valor": 130.51,
      "descricao": "Registro sintético de usuario #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50",
      "email": "bruno.usuario2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "USU-3289",
      "nome": "Carla Usuario",
      "status": "pendente",
      "valor": 452.89,
      "descricao": "Registro sintético de usuario #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50",
      "email": "carla.usuario3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "USU-6673",
      "nome": "Diego Usuario",
      "status": "pendente",
      "valor": 386.73,
      "descricao": "Registro sintético de usuario #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50",
      "email": "diego.usuario4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "USU-6400",
      "nome": "Elena Usuario",
      "status": "ativo",
      "valor": 474.0,
      "descricao": "Registro sintético de usuario #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50",
      "email": "elena.usuario5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "USU-1674",
      "nome": "Fábio Usuario",
      "status": "concluido",
      "valor": 206.74,
      "descricao": "Registro sintético de usuario #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50",
      "email": "fábio.usuario6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "USU-4684",
      "nome": "Gisele Usuario",
      "status": "ativo",
      "valor": 466.84,
      "descricao": "Registro sintético de usuario #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50",
      "email": "gisele.usuario7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "USU-4782",
      "nome": "Hugo Usuario",
      "status": "concluido",
      "valor": 407.82,
      "descricao": "Registro sintético de usuario #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50",
      "email": "hugo.usuario8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "item": [
    {
      "id": 1,
      "codigo": "ITE-1435",
      "nome": "Ana Item",
      "status": "cancelado",
      "valor": 314.35,
      "descricao": "Registro sintético de item #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50"
    },
    {
      "id": 2,
      "codigo": "ITE-1977",
      "nome": "Bruno Item",
      "status": "pendente",
      "valor": 69.77,
      "descricao": "Registro sintético de item #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50"
    },
    {
      "id": 3,
      "codigo": "ITE-9676",
      "nome": "Carla Item",
      "status": "ativo",
      "valor": 226.76,
      "descricao": "Registro sintético de item #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50"
    },
    {
      "id": 4,
      "codigo": "ITE-3322",
      "nome": "Diego Item",
      "status": "concluido",
      "valor": 373.22,
      "descricao": "Registro sintético de item #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50"
    },
    {
      "id": 5,
      "codigo": "ITE-1974",
      "nome": "Elena Item",
      "status": "concluido",
      "valor": 219.74,
      "descricao": "Registro sintético de item #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50"
    },
    {
      "id": 6,
      "codigo": "ITE-9125",
      "nome": "Fábio Item",
      "status": "pendente",
      "valor": 11.25,
      "descricao": "Registro sintético de item #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50"
    },
    {
      "id": 7,
      "codigo": "ITE-8654",
      "nome": "Gisele Item",
      "status": "concluido",
      "valor": 366.54,
      "descricao": "Registro sintético de item #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50"
    },
    {
      "id": 8,
      "codigo": "ITE-4852",
      "nome": "Hugo Item",
      "status": "ativo",
      "valor": 278.52,
      "descricao": "Registro sintético de item #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50"
    }
  ],
  "transacao": [
    {
      "id": 1,
      "codigo": "TRA-7691",
      "nome": "Ana Transacao",
      "status": "cancelado",
      "valor": 56.91,
      "descricao": "Registro sintético de transacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50",
      "referencia": "REF-04691",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "TRA-8860",
      "nome": "Bruno Transacao",
      "status": "ativo",
      "valor": 168.6,
      "descricao": "Registro sintético de transacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50",
      "referencia": "REF-15860",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "TRA-5958",
      "nome": "Carla Transacao",
      "status": "concluido",
      "valor": 289.58,
      "descricao": "Registro sintético de transacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50",
      "referencia": "REF-77958",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "TRA-1267",
      "nome": "Diego Transacao",
      "status": "cancelado",
      "valor": 72.67,
      "descricao": "Registro sintético de transacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50",
      "referencia": "REF-56267",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "TRA-9243",
      "nome": "Elena Transacao",
      "status": "cancelado",
      "valor": 322.43,
      "descricao": "Registro sintético de transacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50",
      "referencia": "REF-31243",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "TRA-6183",
      "nome": "Fábio Transacao",
      "status": "cancelado",
      "valor": 211.83,
      "descricao": "Registro sintético de transacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50",
      "referencia": "REF-70183",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "TRA-4638",
      "nome": "Gisele Transacao",
      "status": "concluido",
      "valor": 166.38,
      "descricao": "Registro sintético de transacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50",
      "referencia": "REF-15638",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "TRA-6936",
      "nome": "Hugo Transacao",
      "status": "ativo",
      "valor": 199.36,
      "descricao": "Registro sintético de transacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-91a5636c50",
      "referencia": "REF-68936",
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

