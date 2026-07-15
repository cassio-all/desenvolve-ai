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
      "codigo": "COL-3362",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 73.62,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-1444",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 354.44,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-3217",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 362.17,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-1290",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 352.9,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-1003",
      "nome": "Elena Colaborador",
      "status": "cancelado",
      "valor": 360.03,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "COL-3228",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 222.28,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-3585",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 405.85,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-2053",
      "nome": "Hugo Colaborador",
      "status": "pendente",
      "valor": 80.53,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "operador"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-4766",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 377.66,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852",
      "referencia": "REF-36766",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-3896",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 448.96,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852",
      "referencia": "REF-43896",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-7750",
      "nome": "Carla Solicitacao",
      "status": "concluido",
      "valor": 497.5,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852",
      "referencia": "REF-48750",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-7229",
      "nome": "Diego Solicitacao",
      "status": "pendente",
      "valor": 272.29,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852",
      "referencia": "REF-76229",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-7323",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 173.23,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852",
      "referencia": "REF-16323",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-6510",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 165.1,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852",
      "referencia": "REF-65510",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-6927",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 39.27,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852",
      "referencia": "REF-52927",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-4759",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 157.59,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852",
      "referencia": "REF-64759",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-8891",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 148.91,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852"
    },
    {
      "id": 2,
      "codigo": "APR-9279",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 362.79,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852"
    },
    {
      "id": 3,
      "codigo": "APR-9753",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 287.53,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852"
    },
    {
      "id": 4,
      "codigo": "APR-6193",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 21.93,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852"
    },
    {
      "id": 5,
      "codigo": "APR-6864",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 338.64,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852"
    },
    {
      "id": 6,
      "codigo": "APR-9630",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 166.3,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852"
    },
    {
      "id": 7,
      "codigo": "APR-5234",
      "nome": "Gisele Aprovacao",
      "status": "concluido",
      "valor": 482.34,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852"
    },
    {
      "id": 8,
      "codigo": "APR-1776",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 467.76,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-3317",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 153.17,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852"
    },
    {
      "id": 2,
      "codigo": "ANE-7499",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 454.99,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852"
    },
    {
      "id": 3,
      "codigo": "ANE-1155",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 171.55,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852"
    },
    {
      "id": 4,
      "codigo": "ANE-7885",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 88.85,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852"
    },
    {
      "id": 5,
      "codigo": "ANE-4037",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 480.37,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852"
    },
    {
      "id": 6,
      "codigo": "ANE-7962",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 409.62,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852"
    },
    {
      "id": 7,
      "codigo": "ANE-4518",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 75.18,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852"
    },
    {
      "id": 8,
      "codigo": "ANE-4892",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 398.92,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eb6a3ac852"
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

