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
      "codigo": "COL-5005",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 10.05,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-1683",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 246.83,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-8582",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 155.82,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-5231",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 172.31,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-7700",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 47.0,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-3239",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 462.39,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-9670",
      "nome": "Gisele Colaborador",
      "status": "concluido",
      "valor": 106.7,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "COL-4628",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 386.28,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-2366",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 33.66,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a",
      "referencia": "REF-52366",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-7864",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 38.64,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a",
      "referencia": "REF-02864",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-8821",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 218.21,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a",
      "referencia": "REF-70821",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-8997",
      "nome": "Diego Solicitacao",
      "status": "pendente",
      "valor": 369.97,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a",
      "referencia": "REF-85997",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-5262",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 282.62,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a",
      "referencia": "REF-77262",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-2197",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 201.97,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a",
      "referencia": "REF-19197",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-9708",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 317.08,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a",
      "referencia": "REF-80708",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-1087",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 90.87,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a",
      "referencia": "REF-08087",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-8636",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 166.36,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a"
    },
    {
      "id": 2,
      "codigo": "APR-2727",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 77.27,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a"
    },
    {
      "id": 3,
      "codigo": "APR-9026",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 480.26,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a"
    },
    {
      "id": 4,
      "codigo": "APR-6761",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 337.61,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a"
    },
    {
      "id": 5,
      "codigo": "APR-3108",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 131.08,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a"
    },
    {
      "id": 6,
      "codigo": "APR-3836",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 18.36,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a"
    },
    {
      "id": 7,
      "codigo": "APR-2365",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 93.65,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a"
    },
    {
      "id": 8,
      "codigo": "APR-7321",
      "nome": "Hugo Aprovacao",
      "status": "pendente",
      "valor": 473.21,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-6519",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 45.19,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a"
    },
    {
      "id": 2,
      "codigo": "ANE-7471",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 254.71,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a"
    },
    {
      "id": 3,
      "codigo": "ANE-2677",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 106.77,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a"
    },
    {
      "id": 4,
      "codigo": "ANE-7352",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 393.52,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a"
    },
    {
      "id": 5,
      "codigo": "ANE-7562",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 375.62,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a"
    },
    {
      "id": 6,
      "codigo": "ANE-1985",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 459.85,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a"
    },
    {
      "id": 7,
      "codigo": "ANE-4885",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 138.85,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a"
    },
    {
      "id": 8,
      "codigo": "ANE-7050",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 180.5,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ee1efa0a5a"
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

