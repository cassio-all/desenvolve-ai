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
      "codigo": "COL-8214",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 432.14,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-9375",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 123.75,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-3626",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 16.26,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-8023",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 190.23,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-2793",
      "nome": "Elena Colaborador",
      "status": "pendente",
      "valor": 207.93,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "COL-2397",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 353.97,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-7961",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 399.61,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-8191",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 421.91,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-1894",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 428.94,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea",
      "referencia": "REF-91894",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-8971",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 219.71,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea",
      "referencia": "REF-20971",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-2589",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 395.89,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea",
      "referencia": "REF-88589",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-4894",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 28.94,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea",
      "referencia": "REF-01894",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-8745",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 177.45,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea",
      "referencia": "REF-66745",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-6852",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 38.52,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea",
      "referencia": "REF-52852",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-1011",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 170.11,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea",
      "referencia": "REF-66011",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-9368",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 83.68,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea",
      "referencia": "REF-07368",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-5974",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 429.74,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea"
    },
    {
      "id": 2,
      "codigo": "APR-8024",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 450.24,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea"
    },
    {
      "id": 3,
      "codigo": "APR-7669",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 146.69,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea"
    },
    {
      "id": 4,
      "codigo": "APR-9936",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 229.36,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea"
    },
    {
      "id": 5,
      "codigo": "APR-4582",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 375.82,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea"
    },
    {
      "id": 6,
      "codigo": "APR-2749",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 197.49,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea"
    },
    {
      "id": 7,
      "codigo": "APR-9932",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 469.32,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea"
    },
    {
      "id": 8,
      "codigo": "APR-3697",
      "nome": "Hugo Aprovacao",
      "status": "pendente",
      "valor": 466.97,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-1592",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 415.92,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea"
    },
    {
      "id": 2,
      "codigo": "ANE-2174",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 31.74,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea"
    },
    {
      "id": 3,
      "codigo": "ANE-2491",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 254.91,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea"
    },
    {
      "id": 4,
      "codigo": "ANE-6751",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 327.51,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea"
    },
    {
      "id": 5,
      "codigo": "ANE-3706",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 187.06,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea"
    },
    {
      "id": 6,
      "codigo": "ANE-6081",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 210.81,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea"
    },
    {
      "id": 7,
      "codigo": "ANE-2064",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 110.64,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea"
    },
    {
      "id": 8,
      "codigo": "ANE-4457",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 284.57,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e0b02819ea"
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

