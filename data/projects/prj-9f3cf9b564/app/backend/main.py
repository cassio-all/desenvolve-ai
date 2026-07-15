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
      "codigo": "COL-6280",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 482.8,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-9347",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 433.47,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-3242",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 162.42,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-6311",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 223.11,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-7238",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 332.38,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-4867",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 378.67,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-6827",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 468.27,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-4634",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 396.34,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-3834",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 508.34,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564",
      "referencia": "REF-49834",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-5663",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 176.63,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564",
      "referencia": "REF-16663",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-3378",
      "nome": "Carla Solicitacao",
      "status": "concluido",
      "valor": 203.78,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564",
      "referencia": "REF-19378",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-4180",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 221.8,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564",
      "referencia": "REF-71180",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-1726",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 307.26,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564",
      "referencia": "REF-29726",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-2913",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 409.13,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564",
      "referencia": "REF-89913",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-7880",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 28.8,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564",
      "referencia": "REF-51880",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-7951",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 309.51,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564",
      "referencia": "REF-79951",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-3062",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 450.62,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564"
    },
    {
      "id": 2,
      "codigo": "APR-6421",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 454.21,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564"
    },
    {
      "id": 3,
      "codigo": "APR-3876",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 308.76,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564"
    },
    {
      "id": 4,
      "codigo": "APR-8533",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 75.33,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564"
    },
    {
      "id": 5,
      "codigo": "APR-9889",
      "nome": "Elena Aprovacao",
      "status": "pendente",
      "valor": 348.89,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564"
    },
    {
      "id": 6,
      "codigo": "APR-2835",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 408.35,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564"
    },
    {
      "id": 7,
      "codigo": "APR-7912",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 39.12,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564"
    },
    {
      "id": 8,
      "codigo": "APR-7860",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 178.6,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-6078",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 390.78,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564"
    },
    {
      "id": 2,
      "codigo": "ANE-9687",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 106.87,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564"
    },
    {
      "id": 3,
      "codigo": "ANE-6023",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 430.23,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564"
    },
    {
      "id": 4,
      "codigo": "ANE-6133",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 91.33,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564"
    },
    {
      "id": 5,
      "codigo": "ANE-2929",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 499.29,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564"
    },
    {
      "id": 6,
      "codigo": "ANE-4149",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 421.49,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564"
    },
    {
      "id": 7,
      "codigo": "ANE-5627",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 206.27,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564"
    },
    {
      "id": 8,
      "codigo": "ANE-7142",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 401.42,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9f3cf9b564"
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

