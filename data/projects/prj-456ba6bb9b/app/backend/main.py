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
  "colaborador": [
    {
      "id": 1,
      "codigo": "COL-6073",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 460.73,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-6997",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 399.97,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-1661",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 266.61,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-2283",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 492.83,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-8807",
      "nome": "Elena Colaborador",
      "status": "cancelado",
      "valor": 458.07,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "COL-6303",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 263.03,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-4125",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 141.25,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-9195",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 431.95,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-1712",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 337.12,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b",
      "referencia": "REF-32712",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-8285",
      "nome": "Bruno Solicitacao",
      "status": "pendente",
      "valor": 282.85,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b",
      "referencia": "REF-77285",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-8147",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 491.47,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b",
      "referencia": "REF-48147",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-7618",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 276.18,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b",
      "referencia": "REF-76618",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-1251",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 242.51,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b",
      "referencia": "REF-23251",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-6797",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 367.97,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b",
      "referencia": "REF-85797",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-3085",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 390.85,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b",
      "referencia": "REF-38085",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-5358",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 73.58,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b",
      "referencia": "REF-56358",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-5581",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 215.81,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b"
    },
    {
      "id": 2,
      "codigo": "APR-6799",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 487.99,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b"
    },
    {
      "id": 3,
      "codigo": "APR-8592",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 85.92,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b"
    },
    {
      "id": 4,
      "codigo": "APR-3421",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 414.21,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b"
    },
    {
      "id": 5,
      "codigo": "APR-6723",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 37.23,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b"
    },
    {
      "id": 6,
      "codigo": "APR-3442",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 164.42,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b"
    },
    {
      "id": 7,
      "codigo": "APR-3931",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 49.31,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b"
    },
    {
      "id": 8,
      "codigo": "APR-4866",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 268.66,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-9631",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 436.31,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b"
    },
    {
      "id": 2,
      "codigo": "ANE-8216",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 442.16,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b"
    },
    {
      "id": 3,
      "codigo": "ANE-8364",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 243.64,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b"
    },
    {
      "id": 4,
      "codigo": "ANE-8138",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 301.38,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b"
    },
    {
      "id": 5,
      "codigo": "ANE-2632",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 126.32,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b"
    },
    {
      "id": 6,
      "codigo": "ANE-8755",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 117.55,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b"
    },
    {
      "id": 7,
      "codigo": "ANE-3100",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 461.0,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b"
    },
    {
      "id": 8,
      "codigo": "ANE-9810",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 78.1,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-456ba6bb9b"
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

@app.get("/v1/colaboradors")
def list_colaboradors(limit: int = 50):
    rows = STORE.get("colaborador", [])
    return {"items": rows[: max(1, min(limit, 200))], "total": len(rows),
            "synthetic": True}

@app.get("/v1/colaboradors/{item_id}")
def get_colaborador(item_id: int):
    for row in STORE.get("colaborador", []):
        if int(row.get("id", -1)) == int(item_id):
            return row
    return JSONResponse(
        status_code=404, media_type="application/problem+json",
        content={"type": "about:blank", "title": "Not Found", "status": 404,
                 "instance": "/v1/colaboradors/" + str(item_id)},
    )

@app.get("/v1/solicitacaos")
def list_solicitacaos(limit: int = 50):
    rows = STORE.get("solicitacao", [])
    return {"items": rows[: max(1, min(limit, 200))], "total": len(rows),
            "synthetic": True}

@app.get("/v1/solicitacaos/{item_id}")
def get_solicitacao(item_id: int):
    for row in STORE.get("solicitacao", []):
        if int(row.get("id", -1)) == int(item_id):
            return row
    return JSONResponse(
        status_code=404, media_type="application/problem+json",
        content={"type": "about:blank", "title": "Not Found", "status": 404,
                 "instance": "/v1/solicitacaos/" + str(item_id)},
    )

@app.get("/v1/aprovacaos")
def list_aprovacaos(limit: int = 50):
    rows = STORE.get("aprovacao", [])
    return {"items": rows[: max(1, min(limit, 200))], "total": len(rows),
            "synthetic": True}

@app.get("/v1/aprovacaos/{item_id}")
def get_aprovacao(item_id: int):
    for row in STORE.get("aprovacao", []):
        if int(row.get("id", -1)) == int(item_id):
            return row
    return JSONResponse(
        status_code=404, media_type="application/problem+json",
        content={"type": "about:blank", "title": "Not Found", "status": 404,
                 "instance": "/v1/aprovacaos/" + str(item_id)},
    )

@app.get("/v1/anexos")
def list_anexos(limit: int = 50):
    rows = STORE.get("anexo", [])
    return {"items": rows[: max(1, min(limit, 200))], "total": len(rows),
            "synthetic": True}

@app.get("/v1/anexos/{item_id}")
def get_anexo(item_id: int):
    for row in STORE.get("anexo", []):
        if int(row.get("id", -1)) == int(item_id):
            return row
    return JSONResponse(
        status_code=404, media_type="application/problem+json",
        content={"type": "about:blank", "title": "Not Found", "status": 404,
                 "instance": "/v1/anexos/" + str(item_id)},
    )

