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
      "codigo": "COL-8668",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 416.68,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-1213",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 262.13,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-7541",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 205.41,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-9964",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 399.64,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-5241",
      "nome": "Elena Colaborador",
      "status": "pendente",
      "valor": 102.41,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "COL-4107",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 431.07,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-7141",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 121.41,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-7875",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 108.75,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-4443",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 354.43,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600",
      "referencia": "REF-34443",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-3985",
      "nome": "Bruno Solicitacao",
      "status": "pendente",
      "valor": 319.85,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600",
      "referencia": "REF-30985",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-8905",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 359.05,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600",
      "referencia": "REF-84905",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-5876",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 28.76,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600",
      "referencia": "REF-01876",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-9732",
      "nome": "Elena Solicitacao",
      "status": "ativo",
      "valor": 507.32,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600",
      "referencia": "REF-49732",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-9596",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 245.96,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600",
      "referencia": "REF-23596",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-8559",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 155.59,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600",
      "referencia": "REF-64559",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-5301",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 313.01,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600",
      "referencia": "REF-80301",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-7160",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 101.6,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600"
    },
    {
      "id": 2,
      "codigo": "APR-9978",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 49.78,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600"
    },
    {
      "id": 3,
      "codigo": "APR-2213",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 32.13,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600"
    },
    {
      "id": 4,
      "codigo": "APR-8345",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 473.45,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600"
    },
    {
      "id": 5,
      "codigo": "APR-9926",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 459.26,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600"
    },
    {
      "id": 6,
      "codigo": "APR-9090",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 230.9,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600"
    },
    {
      "id": 7,
      "codigo": "APR-7895",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 38.95,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600"
    },
    {
      "id": 8,
      "codigo": "APR-4926",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 259.26,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-2347",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 193.47,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600"
    },
    {
      "id": 2,
      "codigo": "ANE-2407",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 314.07,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600"
    },
    {
      "id": 3,
      "codigo": "ANE-2057",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 120.57,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600"
    },
    {
      "id": 4,
      "codigo": "ANE-4852",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 58.52,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600"
    },
    {
      "id": 5,
      "codigo": "ANE-2461",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 274.61,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600"
    },
    {
      "id": 6,
      "codigo": "ANE-1317",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 63.17,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600"
    },
    {
      "id": 7,
      "codigo": "ANE-3424",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 124.24,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600"
    },
    {
      "id": 8,
      "codigo": "ANE-7980",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 449.8,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-66bfcc1600"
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

