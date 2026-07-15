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
      "codigo": "USU-9413",
      "nome": "Ana Usuario",
      "status": "pendente",
      "valor": 474.13,
      "descricao": "Registro sintético de usuario #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c",
      "email": "ana.usuario1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "USU-5114",
      "nome": "Bruno Usuario",
      "status": "concluido",
      "valor": 61.14,
      "descricao": "Registro sintético de usuario #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c",
      "email": "bruno.usuario2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "USU-2213",
      "nome": "Carla Usuario",
      "status": "pendente",
      "valor": 62.13,
      "descricao": "Registro sintético de usuario #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c",
      "email": "carla.usuario3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "USU-1273",
      "nome": "Diego Usuario",
      "status": "pendente",
      "valor": 362.73,
      "descricao": "Registro sintético de usuario #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c",
      "email": "diego.usuario4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "USU-4076",
      "nome": "Elena Usuario",
      "status": "ativo",
      "valor": 440.76,
      "descricao": "Registro sintético de usuario #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c",
      "email": "elena.usuario5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "USU-2488",
      "nome": "Fábio Usuario",
      "status": "ativo",
      "valor": 484.88,
      "descricao": "Registro sintético de usuario #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c",
      "email": "fábio.usuario6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "USU-7704",
      "nome": "Gisele Usuario",
      "status": "ativo",
      "valor": 447.04,
      "descricao": "Registro sintético de usuario #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c",
      "email": "gisele.usuario7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "USU-6676",
      "nome": "Hugo Usuario",
      "status": "ativo",
      "valor": 296.76,
      "descricao": "Registro sintético de usuario #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c",
      "email": "hugo.usuario8@exemplo.local",
      "papel": "admin"
    }
  ],
  "item": [
    {
      "id": 1,
      "codigo": "ITE-2440",
      "nome": "Ana Item",
      "status": "ativo",
      "valor": 224.4,
      "descricao": "Registro sintético de item #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c"
    },
    {
      "id": 2,
      "codigo": "ITE-6884",
      "nome": "Bruno Item",
      "status": "ativo",
      "valor": 208.84,
      "descricao": "Registro sintético de item #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c"
    },
    {
      "id": 3,
      "codigo": "ITE-8014",
      "nome": "Carla Item",
      "status": "concluido",
      "valor": 370.14,
      "descricao": "Registro sintético de item #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c"
    },
    {
      "id": 4,
      "codigo": "ITE-3319",
      "nome": "Diego Item",
      "status": "cancelado",
      "valor": 63.19,
      "descricao": "Registro sintético de item #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c"
    },
    {
      "id": 5,
      "codigo": "ITE-2040",
      "nome": "Elena Item",
      "status": "ativo",
      "valor": 470.4,
      "descricao": "Registro sintético de item #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c"
    },
    {
      "id": 6,
      "codigo": "ITE-4232",
      "nome": "Fábio Item",
      "status": "ativo",
      "valor": 72.32,
      "descricao": "Registro sintético de item #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c"
    },
    {
      "id": 7,
      "codigo": "ITE-4663",
      "nome": "Gisele Item",
      "status": "cancelado",
      "valor": 156.63,
      "descricao": "Registro sintético de item #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c"
    },
    {
      "id": 8,
      "codigo": "ITE-6759",
      "nome": "Hugo Item",
      "status": "cancelado",
      "valor": 237.59,
      "descricao": "Registro sintético de item #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c"
    }
  ],
  "transacao": [
    {
      "id": 1,
      "codigo": "TRA-7581",
      "nome": "Ana Transacao",
      "status": "pendente",
      "valor": 65.81,
      "descricao": "Registro sintético de transacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c",
      "referencia": "REF-55581",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "TRA-6898",
      "nome": "Bruno Transacao",
      "status": "concluido",
      "valor": 58.98,
      "descricao": "Registro sintético de transacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c",
      "referencia": "REF-54898",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "TRA-3569",
      "nome": "Carla Transacao",
      "status": "pendente",
      "valor": 505.69,
      "descricao": "Registro sintético de transacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c",
      "referencia": "REF-49569",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "TRA-9012",
      "nome": "Diego Transacao",
      "status": "ativo",
      "valor": 90.12,
      "descricao": "Registro sintético de transacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c",
      "referencia": "REF-58012",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "TRA-9267",
      "nome": "Elena Transacao",
      "status": "cancelado",
      "valor": 362.67,
      "descricao": "Registro sintético de transacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c",
      "referencia": "REF-35267",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "TRA-3446",
      "nome": "Fábio Transacao",
      "status": "concluido",
      "valor": 434.46,
      "descricao": "Registro sintético de transacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c",
      "referencia": "REF-92446",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "TRA-6222",
      "nome": "Gisele Transacao",
      "status": "concluido",
      "valor": 342.22,
      "descricao": "Registro sintético de transacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c",
      "referencia": "REF-83222",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "TRA-9900",
      "nome": "Hugo Transacao",
      "status": "ativo",
      "valor": 139.0,
      "descricao": "Registro sintético de transacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0e0065b34c",
      "referencia": "REF-12900",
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

