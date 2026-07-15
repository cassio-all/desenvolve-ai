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
      "codigo": "COL-7203",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 352.03,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-4508",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 115.08,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-1891",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 328.91,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-7808",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 328.08,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-4230",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 492.3,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-8536",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 465.36,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-1953",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 159.53,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-1088",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 410.88,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-6678",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 16.78,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b",
      "referencia": "REF-50678",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-8872",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 438.72,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b",
      "referencia": "REF-92872",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-8054",
      "nome": "Carla Solicitacao",
      "status": "concluido",
      "valor": 240.54,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b",
      "referencia": "REF-23054",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-6713",
      "nome": "Diego Solicitacao",
      "status": "pendente",
      "valor": 277.13,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b",
      "referencia": "REF-26713",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-5823",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 78.23,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b",
      "referencia": "REF-06823",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-1253",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 192.53,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b",
      "referencia": "REF-18253",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-7104",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 211.04,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b",
      "referencia": "REF-20104",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-2087",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 230.87,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b",
      "referencia": "REF-72087",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-3569",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 445.69,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b"
    },
    {
      "id": 2,
      "codigo": "APR-9520",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 175.2,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b"
    },
    {
      "id": 3,
      "codigo": "APR-3105",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 461.05,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b"
    },
    {
      "id": 4,
      "codigo": "APR-7681",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 116.81,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b"
    },
    {
      "id": 5,
      "codigo": "APR-3080",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 150.8,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b"
    },
    {
      "id": 6,
      "codigo": "APR-1461",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 434.61,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b"
    },
    {
      "id": 7,
      "codigo": "APR-1485",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 114.85,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b"
    },
    {
      "id": 8,
      "codigo": "APR-2987",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 189.87,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-3269",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 232.69,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b"
    },
    {
      "id": 2,
      "codigo": "ANE-8684",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 116.84,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b"
    },
    {
      "id": 3,
      "codigo": "ANE-6128",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 71.28,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b"
    },
    {
      "id": 4,
      "codigo": "ANE-2939",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 319.39,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b"
    },
    {
      "id": 5,
      "codigo": "ANE-7568",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 305.68,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b"
    },
    {
      "id": 6,
      "codigo": "ANE-6313",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 123.13,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b"
    },
    {
      "id": 7,
      "codigo": "ANE-2232",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 502.32,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b"
    },
    {
      "id": 8,
      "codigo": "ANE-6218",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 382.18,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3cb017771b"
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

