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
      "codigo": "USU-9995",
      "nome": "Ana Usuario",
      "status": "cancelado",
      "valor": 229.95,
      "descricao": "Registro sintético de usuario #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f",
      "email": "ana.usuario1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "USU-2825",
      "nome": "Bruno Usuario",
      "status": "pendente",
      "valor": 98.25,
      "descricao": "Registro sintético de usuario #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f",
      "email": "bruno.usuario2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "USU-9869",
      "nome": "Carla Usuario",
      "status": "pendente",
      "valor": 238.69,
      "descricao": "Registro sintético de usuario #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f",
      "email": "carla.usuario3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "USU-7949",
      "nome": "Diego Usuario",
      "status": "pendente",
      "valor": 349.49,
      "descricao": "Registro sintético de usuario #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f",
      "email": "diego.usuario4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "USU-5824",
      "nome": "Elena Usuario",
      "status": "ativo",
      "valor": 108.24,
      "descricao": "Registro sintético de usuario #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f",
      "email": "elena.usuario5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "USU-8117",
      "nome": "Fábio Usuario",
      "status": "pendente",
      "valor": 341.17,
      "descricao": "Registro sintético de usuario #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f",
      "email": "fábio.usuario6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "USU-8312",
      "nome": "Gisele Usuario",
      "status": "ativo",
      "valor": 163.12,
      "descricao": "Registro sintético de usuario #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f",
      "email": "gisele.usuario7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "USU-5990",
      "nome": "Hugo Usuario",
      "status": "concluido",
      "valor": 199.9,
      "descricao": "Registro sintético de usuario #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f",
      "email": "hugo.usuario8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "item": [
    {
      "id": 1,
      "codigo": "ITE-4337",
      "nome": "Ana Item",
      "status": "pendente",
      "valor": 123.37,
      "descricao": "Registro sintético de item #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f"
    },
    {
      "id": 2,
      "codigo": "ITE-9877",
      "nome": "Bruno Item",
      "status": "pendente",
      "valor": 188.77,
      "descricao": "Registro sintético de item #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f"
    },
    {
      "id": 3,
      "codigo": "ITE-7721",
      "nome": "Carla Item",
      "status": "pendente",
      "valor": 177.21,
      "descricao": "Registro sintético de item #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f"
    },
    {
      "id": 4,
      "codigo": "ITE-8716",
      "nome": "Diego Item",
      "status": "ativo",
      "valor": 157.16,
      "descricao": "Registro sintético de item #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f"
    },
    {
      "id": 5,
      "codigo": "ITE-2672",
      "nome": "Elena Item",
      "status": "ativo",
      "valor": 316.72,
      "descricao": "Registro sintético de item #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f"
    },
    {
      "id": 6,
      "codigo": "ITE-6290",
      "nome": "Fábio Item",
      "status": "concluido",
      "valor": 502.9,
      "descricao": "Registro sintético de item #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f"
    },
    {
      "id": 7,
      "codigo": "ITE-2743",
      "nome": "Gisele Item",
      "status": "cancelado",
      "valor": 507.43,
      "descricao": "Registro sintético de item #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f"
    },
    {
      "id": 8,
      "codigo": "ITE-4139",
      "nome": "Hugo Item",
      "status": "cancelado",
      "valor": 191.39,
      "descricao": "Registro sintético de item #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f"
    }
  ],
  "transacao": [
    {
      "id": 1,
      "codigo": "TRA-7484",
      "nome": "Ana Transacao",
      "status": "ativo",
      "valor": 164.84,
      "descricao": "Registro sintético de transacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f",
      "referencia": "REF-65484",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "TRA-2544",
      "nome": "Bruno Transacao",
      "status": "ativo",
      "valor": 115.44,
      "descricao": "Registro sintético de transacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f",
      "referencia": "REF-60544",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "TRA-7453",
      "nome": "Carla Transacao",
      "status": "pendente",
      "valor": 224.53,
      "descricao": "Registro sintético de transacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f",
      "referencia": "REF-71453",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "TRA-9733",
      "nome": "Diego Transacao",
      "status": "pendente",
      "valor": 267.33,
      "descricao": "Registro sintético de transacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f",
      "referencia": "REF-25733",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "TRA-1021",
      "nome": "Elena Transacao",
      "status": "pendente",
      "valor": 250.21,
      "descricao": "Registro sintético de transacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f",
      "referencia": "REF-74021",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "TRA-5913",
      "nome": "Fábio Transacao",
      "status": "pendente",
      "valor": 509.13,
      "descricao": "Registro sintético de transacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f",
      "referencia": "REF-99913",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "TRA-3661",
      "nome": "Gisele Transacao",
      "status": "pendente",
      "valor": 506.61,
      "descricao": "Registro sintético de transacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f",
      "referencia": "REF-99661",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "TRA-2280",
      "nome": "Hugo Transacao",
      "status": "ativo",
      "valor": 152.8,
      "descricao": "Registro sintético de transacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c2e32a577f",
      "referencia": "REF-64280",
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

