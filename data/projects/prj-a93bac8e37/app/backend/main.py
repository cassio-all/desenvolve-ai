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
      "codigo": "COL-3144",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 121.44,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-4904",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 219.04,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-3435",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 54.35,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-3127",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 491.27,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-5109",
      "nome": "Elena Colaborador",
      "status": "pendente",
      "valor": 181.09,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "COL-1773",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 137.73,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-9534",
      "nome": "Gisele Colaborador",
      "status": "concluido",
      "valor": 215.34,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "COL-9812",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 218.12,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-2298",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 192.98,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37",
      "referencia": "REF-18298",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-4455",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 134.55,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37",
      "referencia": "REF-12455",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-7928",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 119.28,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37",
      "referencia": "REF-60928",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-4488",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 384.88,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37",
      "referencia": "REF-37488",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-3225",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 472.25,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37",
      "referencia": "REF-96225",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-2384",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 153.84,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37",
      "referencia": "REF-14384",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-2123",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 131.23,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37",
      "referencia": "REF-62123",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-1985",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 269.85,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37",
      "referencia": "REF-25985",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-4485",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 284.85,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37"
    },
    {
      "id": 2,
      "codigo": "APR-8184",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 461.84,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37"
    },
    {
      "id": 3,
      "codigo": "APR-5161",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 271.61,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37"
    },
    {
      "id": 4,
      "codigo": "APR-7105",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 211.05,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37"
    },
    {
      "id": 5,
      "codigo": "APR-6212",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 362.12,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37"
    },
    {
      "id": 6,
      "codigo": "APR-9661",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 446.61,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37"
    },
    {
      "id": 7,
      "codigo": "APR-2159",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 61.59,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37"
    },
    {
      "id": 8,
      "codigo": "APR-3791",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 497.91,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-9889",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 28.89,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37"
    },
    {
      "id": 2,
      "codigo": "ANE-6011",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 40.11,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37"
    },
    {
      "id": 3,
      "codigo": "ANE-3551",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 105.51,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37"
    },
    {
      "id": 4,
      "codigo": "ANE-3522",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 205.22,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37"
    },
    {
      "id": 5,
      "codigo": "ANE-1448",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 394.48,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37"
    },
    {
      "id": 6,
      "codigo": "ANE-7150",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 321.5,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37"
    },
    {
      "id": 7,
      "codigo": "ANE-7495",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 54.95,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37"
    },
    {
      "id": 8,
      "codigo": "ANE-4037",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 470.37,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a93bac8e37"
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

