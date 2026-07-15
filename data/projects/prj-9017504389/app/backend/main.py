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
      "codigo": "COL-4604",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 156.04,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-3056",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 500.56,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-3166",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 411.66,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-8907",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 489.07,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-2224",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 402.24,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-4250",
      "nome": "Fábio Colaborador",
      "status": "concluido",
      "valor": 222.5,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "COL-8100",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 71.0,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-1939",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 449.39,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-7025",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 270.25,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389",
      "referencia": "REF-76025",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-6189",
      "nome": "Bruno Solicitacao",
      "status": "pendente",
      "valor": 411.89,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389",
      "referencia": "REF-90189",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-4999",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 139.99,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389",
      "referencia": "REF-12999",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-7359",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 83.59,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389",
      "referencia": "REF-57359",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-9736",
      "nome": "Elena Solicitacao",
      "status": "ativo",
      "valor": 107.36,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389",
      "referencia": "REF-09736",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-6286",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 132.86,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389",
      "referencia": "REF-62286",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-8682",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 286.82,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389",
      "referencia": "REF-77682",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-7919",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 19.19,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389",
      "referencia": "REF-00919",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-3448",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 214.48,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389"
    },
    {
      "id": 2,
      "codigo": "APR-3306",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 303.06,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389"
    },
    {
      "id": 3,
      "codigo": "APR-1433",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 214.33,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389"
    },
    {
      "id": 4,
      "codigo": "APR-7194",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 271.94,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389"
    },
    {
      "id": 5,
      "codigo": "APR-1911",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 459.11,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389"
    },
    {
      "id": 6,
      "codigo": "APR-2811",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 68.11,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389"
    },
    {
      "id": 7,
      "codigo": "APR-5285",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 32.85,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389"
    },
    {
      "id": 8,
      "codigo": "APR-7223",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 92.23,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-7017",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 120.17,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389"
    },
    {
      "id": 2,
      "codigo": "ANE-9743",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 37.43,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389"
    },
    {
      "id": 3,
      "codigo": "ANE-6627",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 226.27,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389"
    },
    {
      "id": 4,
      "codigo": "ANE-9489",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 464.89,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389"
    },
    {
      "id": 5,
      "codigo": "ANE-4088",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 130.88,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389"
    },
    {
      "id": 6,
      "codigo": "ANE-4033",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 450.33,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389"
    },
    {
      "id": 7,
      "codigo": "ANE-4615",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 76.15,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389"
    },
    {
      "id": 8,
      "codigo": "ANE-1832",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 238.32,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9017504389"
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

