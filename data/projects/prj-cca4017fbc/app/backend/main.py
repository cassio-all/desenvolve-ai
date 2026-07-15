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
      "codigo": "COL-9971",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 119.71,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-7905",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 489.05,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-1468",
      "nome": "Carla Colaborador",
      "status": "ativo",
      "valor": 134.68,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 4,
      "codigo": "COL-3181",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 501.81,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-4737",
      "nome": "Elena Colaborador",
      "status": "pendente",
      "valor": 287.37,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "COL-6085",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 170.85,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-3203",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 362.03,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-5444",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 224.44,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-1704",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 277.04,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc",
      "referencia": "REF-26704",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-2000",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 130.0,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc",
      "referencia": "REF-62000",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-1024",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 220.24,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc",
      "referencia": "REF-71024",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-2280",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 12.8,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc",
      "referencia": "REF-50280",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-5122",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 341.22,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc",
      "referencia": "REF-83122",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-7903",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 449.03,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc",
      "referencia": "REF-43903",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-5278",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 292.78,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc",
      "referencia": "REF-78278",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-2541",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 345.41,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc",
      "referencia": "REF-83541",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-3722",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 457.22,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc"
    },
    {
      "id": 2,
      "codigo": "APR-5334",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 353.34,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc"
    },
    {
      "id": 3,
      "codigo": "APR-6461",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 174.61,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc"
    },
    {
      "id": 4,
      "codigo": "APR-6281",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 12.81,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc"
    },
    {
      "id": 5,
      "codigo": "APR-2166",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 121.66,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc"
    },
    {
      "id": 6,
      "codigo": "APR-2934",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 459.34,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc"
    },
    {
      "id": 7,
      "codigo": "APR-7112",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 491.12,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc"
    },
    {
      "id": 8,
      "codigo": "APR-4473",
      "nome": "Hugo Aprovacao",
      "status": "pendente",
      "valor": 334.73,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-2898",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 148.98,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc"
    },
    {
      "id": 2,
      "codigo": "ANE-8586",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 335.86,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc"
    },
    {
      "id": 3,
      "codigo": "ANE-3466",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 54.66,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc"
    },
    {
      "id": 4,
      "codigo": "ANE-6815",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 158.15,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc"
    },
    {
      "id": 5,
      "codigo": "ANE-3581",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 255.81,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc"
    },
    {
      "id": 6,
      "codigo": "ANE-6158",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 201.58,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc"
    },
    {
      "id": 7,
      "codigo": "ANE-2114",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 441.14,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc"
    },
    {
      "id": 8,
      "codigo": "ANE-1885",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 218.85,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cca4017fbc"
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

