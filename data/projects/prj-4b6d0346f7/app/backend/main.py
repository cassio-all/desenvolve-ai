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
      "codigo": "COL-6406",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 264.06,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-3235",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 42.35,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-8067",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 30.67,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-3587",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 85.87,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-9612",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 376.12,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-2334",
      "nome": "Fábio Colaborador",
      "status": "concluido",
      "valor": 343.34,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "COL-9161",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 241.61,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-5812",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 378.12,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-5176",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 471.76,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7",
      "referencia": "REF-46176",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-6942",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 189.42,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7",
      "referencia": "REF-67942",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-6721",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 217.21,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7",
      "referencia": "REF-70721",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-9753",
      "nome": "Diego Solicitacao",
      "status": "pendente",
      "valor": 97.53,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7",
      "referencia": "REF-08753",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-2352",
      "nome": "Elena Solicitacao",
      "status": "ativo",
      "valor": 63.52,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7",
      "referencia": "REF-05352",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-7819",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 108.19,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7",
      "referencia": "REF-09819",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-5646",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 266.46,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7",
      "referencia": "REF-25646",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-3770",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 267.7,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7",
      "referencia": "REF-75770",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-5260",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 502.6,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7"
    },
    {
      "id": 2,
      "codigo": "APR-9163",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 221.63,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7"
    },
    {
      "id": 3,
      "codigo": "APR-1511",
      "nome": "Carla Aprovacao",
      "status": "cancelado",
      "valor": 505.11,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7"
    },
    {
      "id": 4,
      "codigo": "APR-3758",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 67.58,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7"
    },
    {
      "id": 5,
      "codigo": "APR-8785",
      "nome": "Elena Aprovacao",
      "status": "pendente",
      "valor": 407.85,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7"
    },
    {
      "id": 6,
      "codigo": "APR-6207",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 332.07,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7"
    },
    {
      "id": 7,
      "codigo": "APR-4527",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 315.27,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7"
    },
    {
      "id": 8,
      "codigo": "APR-7358",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 433.58,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-9494",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 74.94,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7"
    },
    {
      "id": 2,
      "codigo": "ANE-6852",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 88.52,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7"
    },
    {
      "id": 3,
      "codigo": "ANE-8322",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 393.22,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7"
    },
    {
      "id": 4,
      "codigo": "ANE-7890",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 438.9,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7"
    },
    {
      "id": 5,
      "codigo": "ANE-5823",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 508.23,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7"
    },
    {
      "id": 6,
      "codigo": "ANE-3400",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 74.0,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7"
    },
    {
      "id": 7,
      "codigo": "ANE-6434",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 454.34,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7"
    },
    {
      "id": 8,
      "codigo": "ANE-3828",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 48.28,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4b6d0346f7"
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

