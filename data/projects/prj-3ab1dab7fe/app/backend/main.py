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
      "codigo": "COL-3471",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 504.71,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-5065",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 80.65,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-6547",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 365.47,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-9403",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 254.03,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-8122",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 91.22,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-3335",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 483.35,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-3545",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 305.45,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-4886",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 248.86,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-8532",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 235.32,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe",
      "referencia": "REF-22532",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-2557",
      "nome": "Bruno Solicitacao",
      "status": "pendente",
      "valor": 335.57,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe",
      "referencia": "REF-82557",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-3315",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 53.15,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe",
      "referencia": "REF-54315",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-4671",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 366.71,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe",
      "referencia": "REF-35671",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-5361",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 283.61,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe",
      "referencia": "REF-77361",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-6993",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 439.93,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe",
      "referencia": "REF-92993",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-8255",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 362.55,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe",
      "referencia": "REF-85255",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-7725",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 47.25,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe",
      "referencia": "REF-53725",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-9083",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 120.83,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe"
    },
    {
      "id": 2,
      "codigo": "APR-1011",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 500.11,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe"
    },
    {
      "id": 3,
      "codigo": "APR-3105",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 111.05,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe"
    },
    {
      "id": 4,
      "codigo": "APR-1806",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 468.06,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe"
    },
    {
      "id": 5,
      "codigo": "APR-8880",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 128.8,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe"
    },
    {
      "id": 6,
      "codigo": "APR-4914",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 419.14,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe"
    },
    {
      "id": 7,
      "codigo": "APR-5145",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 71.45,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe"
    },
    {
      "id": 8,
      "codigo": "APR-4594",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 65.94,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-8632",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 96.32,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe"
    },
    {
      "id": 2,
      "codigo": "ANE-4770",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 17.7,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe"
    },
    {
      "id": 3,
      "codigo": "ANE-5602",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 46.02,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe"
    },
    {
      "id": 4,
      "codigo": "ANE-4512",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 345.12,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe"
    },
    {
      "id": 5,
      "codigo": "ANE-4151",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 461.51,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe"
    },
    {
      "id": 6,
      "codigo": "ANE-7604",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 496.04,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe"
    },
    {
      "id": 7,
      "codigo": "ANE-7555",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 205.55,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe"
    },
    {
      "id": 8,
      "codigo": "ANE-2365",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 113.65,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ab1dab7fe"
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

