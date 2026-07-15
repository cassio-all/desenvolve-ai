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
      "codigo": "USU-2547",
      "nome": "Ana Usuario",
      "status": "cancelado",
      "valor": 155.47,
      "descricao": "Registro sintético de usuario #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528",
      "email": "ana.usuario1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "USU-5287",
      "nome": "Bruno Usuario",
      "status": "cancelado",
      "valor": 462.87,
      "descricao": "Registro sintético de usuario #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528",
      "email": "bruno.usuario2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "USU-8486",
      "nome": "Carla Usuario",
      "status": "concluido",
      "valor": 234.86,
      "descricao": "Registro sintético de usuario #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528",
      "email": "carla.usuario3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "USU-5967",
      "nome": "Diego Usuario",
      "status": "cancelado",
      "valor": 509.67,
      "descricao": "Registro sintético de usuario #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528",
      "email": "diego.usuario4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "USU-1678",
      "nome": "Elena Usuario",
      "status": "concluido",
      "valor": 316.78,
      "descricao": "Registro sintético de usuario #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528",
      "email": "elena.usuario5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "USU-5360",
      "nome": "Fábio Usuario",
      "status": "ativo",
      "valor": 353.6,
      "descricao": "Registro sintético de usuario #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528",
      "email": "fábio.usuario6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "USU-3360",
      "nome": "Gisele Usuario",
      "status": "ativo",
      "valor": 343.6,
      "descricao": "Registro sintético de usuario #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528",
      "email": "gisele.usuario7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "USU-5357",
      "nome": "Hugo Usuario",
      "status": "pendente",
      "valor": 53.57,
      "descricao": "Registro sintético de usuario #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528",
      "email": "hugo.usuario8@exemplo.local",
      "papel": "operador"
    }
  ],
  "item": [
    {
      "id": 1,
      "codigo": "ITE-4310",
      "nome": "Ana Item",
      "status": "concluido",
      "valor": 353.1,
      "descricao": "Registro sintético de item #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528"
    },
    {
      "id": 2,
      "codigo": "ITE-6717",
      "nome": "Bruno Item",
      "status": "pendente",
      "valor": 87.17,
      "descricao": "Registro sintético de item #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528"
    },
    {
      "id": 3,
      "codigo": "ITE-3744",
      "nome": "Carla Item",
      "status": "ativo",
      "valor": 47.44,
      "descricao": "Registro sintético de item #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528"
    },
    {
      "id": 4,
      "codigo": "ITE-3253",
      "nome": "Diego Item",
      "status": "pendente",
      "valor": 352.53,
      "descricao": "Registro sintético de item #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528"
    },
    {
      "id": 5,
      "codigo": "ITE-2606",
      "nome": "Elena Item",
      "status": "concluido",
      "valor": 66.06,
      "descricao": "Registro sintético de item #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528"
    },
    {
      "id": 6,
      "codigo": "ITE-4310",
      "nome": "Fábio Item",
      "status": "concluido",
      "valor": 313.1,
      "descricao": "Registro sintético de item #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528"
    },
    {
      "id": 7,
      "codigo": "ITE-7051",
      "nome": "Gisele Item",
      "status": "cancelado",
      "valor": 420.51,
      "descricao": "Registro sintético de item #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528"
    },
    {
      "id": 8,
      "codigo": "ITE-2007",
      "nome": "Hugo Item",
      "status": "cancelado",
      "valor": 460.07,
      "descricao": "Registro sintético de item #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528"
    }
  ],
  "transacao": [
    {
      "id": 1,
      "codigo": "TRA-1791",
      "nome": "Ana Transacao",
      "status": "cancelado",
      "valor": 97.91,
      "descricao": "Registro sintético de transacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528",
      "referencia": "REF-58791",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "TRA-1530",
      "nome": "Bruno Transacao",
      "status": "concluido",
      "valor": 335.3,
      "descricao": "Registro sintético de transacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528",
      "referencia": "REF-32530",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "TRA-4969",
      "nome": "Carla Transacao",
      "status": "pendente",
      "valor": 179.69,
      "descricao": "Registro sintético de transacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528",
      "referencia": "REF-16969",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "TRA-7396",
      "nome": "Diego Transacao",
      "status": "ativo",
      "valor": 203.96,
      "descricao": "Registro sintético de transacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528",
      "referencia": "REF-19396",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "TRA-9315",
      "nome": "Elena Transacao",
      "status": "cancelado",
      "valor": 93.15,
      "descricao": "Registro sintético de transacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528",
      "referencia": "REF-58315",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "TRA-7303",
      "nome": "Fábio Transacao",
      "status": "cancelado",
      "valor": 123.03,
      "descricao": "Registro sintético de transacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528",
      "referencia": "REF-11303",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "TRA-6778",
      "nome": "Gisele Transacao",
      "status": "concluido",
      "valor": 337.78,
      "descricao": "Registro sintético de transacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528",
      "referencia": "REF-82778",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "TRA-2044",
      "nome": "Hugo Transacao",
      "status": "ativo",
      "valor": 130.44,
      "descricao": "Registro sintético de transacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fc6e50528",
      "referencia": "REF-62044",
      "prioridade": "baixa"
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

