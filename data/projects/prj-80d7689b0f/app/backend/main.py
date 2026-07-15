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
      "codigo": "COL-2875",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 478.75,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-7172",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 201.72,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-2292",
      "nome": "Carla Colaborador",
      "status": "ativo",
      "valor": 262.92,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 4,
      "codigo": "COL-8231",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 502.31,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-9060",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 400.6,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-5732",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 347.32,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-4303",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 323.03,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-1344",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 183.44,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-2442",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 124.42,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f",
      "referencia": "REF-61442",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-9920",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 429.2,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f",
      "referencia": "REF-91920",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-7610",
      "nome": "Carla Solicitacao",
      "status": "concluido",
      "valor": 476.1,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f",
      "referencia": "REF-96610",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-2430",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 14.3,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f",
      "referencia": "REF-00430",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-3357",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 63.57,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f",
      "referencia": "REF-05357",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-1040",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 150.4,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f",
      "referencia": "REF-64040",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-2515",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 285.15,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f",
      "referencia": "REF-77515",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-1793",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 387.93,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f",
      "referencia": "REF-87793",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-4408",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 274.08,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f"
    },
    {
      "id": 2,
      "codigo": "APR-3835",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 128.35,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f"
    },
    {
      "id": 3,
      "codigo": "APR-6324",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 393.24,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f"
    },
    {
      "id": 4,
      "codigo": "APR-5023",
      "nome": "Diego Aprovacao",
      "status": "cancelado",
      "valor": 410.23,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f"
    },
    {
      "id": 5,
      "codigo": "APR-4919",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 169.19,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f"
    },
    {
      "id": 6,
      "codigo": "APR-7130",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 501.3,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f"
    },
    {
      "id": 7,
      "codigo": "APR-3958",
      "nome": "Gisele Aprovacao",
      "status": "concluido",
      "valor": 39.58,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f"
    },
    {
      "id": 8,
      "codigo": "APR-3118",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 341.18,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-9208",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 422.08,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f"
    },
    {
      "id": 2,
      "codigo": "ANE-8886",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 348.86,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f"
    },
    {
      "id": 3,
      "codigo": "ANE-3715",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 347.15,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f"
    },
    {
      "id": 4,
      "codigo": "ANE-8667",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 256.67,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f"
    },
    {
      "id": 5,
      "codigo": "ANE-5807",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 208.07,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f"
    },
    {
      "id": 6,
      "codigo": "ANE-4302",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 133.02,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f"
    },
    {
      "id": 7,
      "codigo": "ANE-4931",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 119.31,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f"
    },
    {
      "id": 8,
      "codigo": "ANE-4162",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 421.62,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-80d7689b0f"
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

