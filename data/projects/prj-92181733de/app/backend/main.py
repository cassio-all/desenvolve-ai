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
      "codigo": "COL-7803",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 78.03,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-9908",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 259.08,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-7987",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 459.87,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-8582",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 85.82,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-9414",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 164.14,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-4285",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 452.85,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-9572",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 395.72,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-1725",
      "nome": "Hugo Colaborador",
      "status": "pendente",
      "valor": 187.25,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "operador"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-9333",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 73.33,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de",
      "referencia": "REF-06333",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-3615",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 196.15,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de",
      "referencia": "REF-68615",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-5354",
      "nome": "Carla Solicitacao",
      "status": "concluido",
      "valor": 343.54,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de",
      "referencia": "REF-83354",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-6342",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 223.42,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de",
      "referencia": "REF-71342",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-4649",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 236.49,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de",
      "referencia": "REF-72649",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-1097",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 400.97,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de",
      "referencia": "REF-39097",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-4678",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 416.78,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de",
      "referencia": "REF-90678",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-8834",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 208.34,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de",
      "referencia": "REF-69834",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-1784",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 347.84,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de"
    },
    {
      "id": 2,
      "codigo": "APR-1707",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 307.07,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de"
    },
    {
      "id": 3,
      "codigo": "APR-1530",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 15.3,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de"
    },
    {
      "id": 4,
      "codigo": "APR-5139",
      "nome": "Diego Aprovacao",
      "status": "cancelado",
      "valor": 341.39,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de"
    },
    {
      "id": 5,
      "codigo": "APR-8149",
      "nome": "Elena Aprovacao",
      "status": "pendente",
      "valor": 181.49,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de"
    },
    {
      "id": 6,
      "codigo": "APR-7163",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 201.63,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de"
    },
    {
      "id": 7,
      "codigo": "APR-2597",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 275.97,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de"
    },
    {
      "id": 8,
      "codigo": "APR-9396",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 323.96,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-8727",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 467.27,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de"
    },
    {
      "id": 2,
      "codigo": "ANE-7355",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 273.55,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de"
    },
    {
      "id": 3,
      "codigo": "ANE-5551",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 505.51,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de"
    },
    {
      "id": 4,
      "codigo": "ANE-1072",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 340.72,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de"
    },
    {
      "id": 5,
      "codigo": "ANE-1546",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 325.46,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de"
    },
    {
      "id": 6,
      "codigo": "ANE-4530",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 275.3,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de"
    },
    {
      "id": 7,
      "codigo": "ANE-7855",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 418.55,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de"
    },
    {
      "id": 8,
      "codigo": "ANE-8666",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 166.66,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92181733de"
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

