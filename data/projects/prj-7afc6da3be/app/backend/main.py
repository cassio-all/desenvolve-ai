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
      "codigo": "COL-5270",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 372.7,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-5231",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 442.31,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-2123",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 201.23,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-4705",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 287.05,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-8906",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 179.06,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-8231",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 182.31,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-3825",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 268.25,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-6848",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 418.48,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-8963",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 209.63,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be",
      "referencia": "REF-19963",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-5496",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 474.96,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be",
      "referencia": "REF-46496",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-7247",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 92.47,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be",
      "referencia": "REF-08247",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-6098",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 200.98,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be",
      "referencia": "REF-19098",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-4870",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 158.7,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be",
      "referencia": "REF-14870",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-9460",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 274.6,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be",
      "referencia": "REF-76460",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-3409",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 394.09,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be",
      "referencia": "REF-88409",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-4707",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 167.07,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be",
      "referencia": "REF-15707",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-2682",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 166.82,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be"
    },
    {
      "id": 2,
      "codigo": "APR-9892",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 368.92,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be"
    },
    {
      "id": 3,
      "codigo": "APR-5715",
      "nome": "Carla Aprovacao",
      "status": "cancelado",
      "valor": 227.15,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be"
    },
    {
      "id": 4,
      "codigo": "APR-2881",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 338.81,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be"
    },
    {
      "id": 5,
      "codigo": "APR-3191",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 381.91,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be"
    },
    {
      "id": 6,
      "codigo": "APR-1872",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 398.72,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be"
    },
    {
      "id": 7,
      "codigo": "APR-9172",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 331.72,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be"
    },
    {
      "id": 8,
      "codigo": "APR-7038",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 170.38,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-6024",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 480.24,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be"
    },
    {
      "id": 2,
      "codigo": "ANE-4300",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 483.0,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be"
    },
    {
      "id": 3,
      "codigo": "ANE-4204",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 272.04,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be"
    },
    {
      "id": 4,
      "codigo": "ANE-1202",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 432.02,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be"
    },
    {
      "id": 5,
      "codigo": "ANE-2429",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 334.29,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be"
    },
    {
      "id": 6,
      "codigo": "ANE-4092",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 350.92,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be"
    },
    {
      "id": 7,
      "codigo": "ANE-2620",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 216.2,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be"
    },
    {
      "id": 8,
      "codigo": "ANE-9431",
      "nome": "Hugo Anexo",
      "status": "cancelado",
      "valor": 504.31,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7afc6da3be"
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

