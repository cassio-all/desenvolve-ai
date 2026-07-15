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
      "codigo": "COL-5093",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 190.93,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-3735",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 137.35,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-2200",
      "nome": "Carla Colaborador",
      "status": "ativo",
      "valor": 312.0,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 4,
      "codigo": "COL-8233",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 222.33,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-7976",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 249.76,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-4414",
      "nome": "Fábio Colaborador",
      "status": "concluido",
      "valor": 134.14,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "COL-6261",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 82.61,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-2891",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 68.91,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-5428",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 404.28,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd",
      "referencia": "REF-89428",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-3962",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 279.62,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd",
      "referencia": "REF-76962",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-4143",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 201.43,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd",
      "referencia": "REF-69143",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-2716",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 267.16,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd",
      "referencia": "REF-75716",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-6268",
      "nome": "Elena Solicitacao",
      "status": "ativo",
      "valor": 122.68,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd",
      "referencia": "REF-11268",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-5054",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 450.54,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd",
      "referencia": "REF-94054",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-4607",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 16.07,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd",
      "referencia": "REF-50607",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-8789",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 497.89,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd",
      "referencia": "REF-48789",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-4211",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 402.11,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd"
    },
    {
      "id": 2,
      "codigo": "APR-1513",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 145.13,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd"
    },
    {
      "id": 3,
      "codigo": "APR-1107",
      "nome": "Carla Aprovacao",
      "status": "cancelado",
      "valor": 391.07,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd"
    },
    {
      "id": 4,
      "codigo": "APR-4435",
      "nome": "Diego Aprovacao",
      "status": "cancelado",
      "valor": 174.35,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd"
    },
    {
      "id": 5,
      "codigo": "APR-5018",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 300.18,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd"
    },
    {
      "id": 6,
      "codigo": "APR-9213",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 202.13,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd"
    },
    {
      "id": 7,
      "codigo": "APR-2085",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 290.85,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd"
    },
    {
      "id": 8,
      "codigo": "APR-5221",
      "nome": "Hugo Aprovacao",
      "status": "pendente",
      "valor": 22.21,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-7616",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 226.16,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd"
    },
    {
      "id": 2,
      "codigo": "ANE-6640",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 206.4,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd"
    },
    {
      "id": 3,
      "codigo": "ANE-5106",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 311.06,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd"
    },
    {
      "id": 4,
      "codigo": "ANE-7366",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 263.66,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd"
    },
    {
      "id": 5,
      "codigo": "ANE-2339",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 413.39,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd"
    },
    {
      "id": 6,
      "codigo": "ANE-4672",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 16.72,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd"
    },
    {
      "id": 7,
      "codigo": "ANE-8268",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 92.68,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd"
    },
    {
      "id": 8,
      "codigo": "ANE-9687",
      "nome": "Hugo Anexo",
      "status": "cancelado",
      "valor": 476.87,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ee9a83fd"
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

