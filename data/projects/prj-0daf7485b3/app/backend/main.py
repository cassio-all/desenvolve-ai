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
      "codigo": "COL-2497",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 254.97,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-6754",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 327.54,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-6823",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 398.23,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-5437",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 334.37,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-1230",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 312.3,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-2484",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 224.84,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-3169",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 441.69,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-7963",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 89.63,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-3573",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 505.73,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3",
      "referencia": "REF-49573",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-4321",
      "nome": "Bruno Solicitacao",
      "status": "pendente",
      "valor": 233.21,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3",
      "referencia": "REF-22321",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-4291",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 82.91,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3",
      "referencia": "REF-57291",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-9853",
      "nome": "Diego Solicitacao",
      "status": "pendente",
      "valor": 288.53,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3",
      "referencia": "REF-27853",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-1136",
      "nome": "Elena Solicitacao",
      "status": "ativo",
      "valor": 131.36,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3",
      "referencia": "REF-62136",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-8251",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 152.51,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3",
      "referencia": "REF-64251",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-3363",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 343.63,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3",
      "referencia": "REF-83363",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-4973",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 459.73,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3",
      "referencia": "REF-94973",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-4354",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 213.54,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3"
    },
    {
      "id": 2,
      "codigo": "APR-5336",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 223.36,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3"
    },
    {
      "id": 3,
      "codigo": "APR-2538",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 115.38,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3"
    },
    {
      "id": 4,
      "codigo": "APR-2634",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 356.34,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3"
    },
    {
      "id": 5,
      "codigo": "APR-5791",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 157.91,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3"
    },
    {
      "id": 6,
      "codigo": "APR-6921",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 49.21,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3"
    },
    {
      "id": 7,
      "codigo": "APR-3592",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 505.92,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3"
    },
    {
      "id": 8,
      "codigo": "APR-1243",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 72.43,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-3698",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 156.98,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3"
    },
    {
      "id": 2,
      "codigo": "ANE-4853",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 268.53,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3"
    },
    {
      "id": 3,
      "codigo": "ANE-4932",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 59.32,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3"
    },
    {
      "id": 4,
      "codigo": "ANE-1059",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 100.59,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3"
    },
    {
      "id": 5,
      "codigo": "ANE-1096",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 70.96,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3"
    },
    {
      "id": 6,
      "codigo": "ANE-2648",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 446.48,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3"
    },
    {
      "id": 7,
      "codigo": "ANE-4376",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 33.76,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3"
    },
    {
      "id": 8,
      "codigo": "ANE-7187",
      "nome": "Hugo Anexo",
      "status": "cancelado",
      "valor": 151.87,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0daf7485b3"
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

