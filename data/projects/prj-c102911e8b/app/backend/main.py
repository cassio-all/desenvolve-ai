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
      "codigo": "COL-6698",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 436.98,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-3050",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 60.5,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-5494",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 454.94,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-4560",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 425.6,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-8199",
      "nome": "Elena Colaborador",
      "status": "cancelado",
      "valor": 31.99,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "COL-2490",
      "nome": "Fábio Colaborador",
      "status": "concluido",
      "valor": 184.9,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "COL-3592",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 265.92,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-7746",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 177.46,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-2732",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 407.32,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b",
      "referencia": "REF-89732",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-1387",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 333.87,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b",
      "referencia": "REF-82387",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-9599",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 15.99,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b",
      "referencia": "REF-50599",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-3266",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 492.66,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b",
      "referencia": "REF-48266",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-4359",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 283.59,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b",
      "referencia": "REF-27359",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-8882",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 98.82,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b",
      "referencia": "REF-08882",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-1876",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 318.76,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b",
      "referencia": "REF-30876",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-4644",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 36.44,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b",
      "referencia": "REF-52644",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-1977",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 179.77,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b"
    },
    {
      "id": 2,
      "codigo": "APR-3299",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 502.99,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b"
    },
    {
      "id": 3,
      "codigo": "APR-4571",
      "nome": "Carla Aprovacao",
      "status": "cancelado",
      "valor": 365.71,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b"
    },
    {
      "id": 4,
      "codigo": "APR-3017",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 120.17,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b"
    },
    {
      "id": 5,
      "codigo": "APR-9514",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 185.14,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b"
    },
    {
      "id": 6,
      "codigo": "APR-7808",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 308.08,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b"
    },
    {
      "id": 7,
      "codigo": "APR-8113",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 381.13,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b"
    },
    {
      "id": 8,
      "codigo": "APR-5811",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 508.11,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-1008",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 340.08,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b"
    },
    {
      "id": 2,
      "codigo": "ANE-8614",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 126.14,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b"
    },
    {
      "id": 3,
      "codigo": "ANE-1231",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 32.31,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b"
    },
    {
      "id": 4,
      "codigo": "ANE-2791",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 117.91,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b"
    },
    {
      "id": 5,
      "codigo": "ANE-2216",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 312.16,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b"
    },
    {
      "id": 6,
      "codigo": "ANE-2111",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 401.11,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b"
    },
    {
      "id": 7,
      "codigo": "ANE-9939",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 299.39,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b"
    },
    {
      "id": 8,
      "codigo": "ANE-1245",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 152.45,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c102911e8b"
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

