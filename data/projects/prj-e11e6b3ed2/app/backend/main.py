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
      "codigo": "COL-2486",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 274.86,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-8707",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 17.07,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-4816",
      "nome": "Carla Colaborador",
      "status": "ativo",
      "valor": 498.16,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 4,
      "codigo": "COL-3614",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 356.14,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-8398",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 293.98,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-3137",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 321.37,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-6795",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 277.95,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-7096",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 390.96,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-6006",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 320.06,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2",
      "referencia": "REF-81006",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-4104",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 431.04,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2",
      "referencia": "REF-42104",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-4342",
      "nome": "Carla Solicitacao",
      "status": "concluido",
      "valor": 263.42,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2",
      "referencia": "REF-75342",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-2244",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 212.44,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2",
      "referencia": "REF-20244",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-1961",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 499.61,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2",
      "referencia": "REF-48961",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-9356",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 253.56,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2",
      "referencia": "REF-24356",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-4308",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 163.08,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2",
      "referencia": "REF-65308",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-9648",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 276.48,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2",
      "referencia": "REF-26648",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-5574",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 55.74,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2"
    },
    {
      "id": 2,
      "codigo": "APR-2638",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 416.38,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2"
    },
    {
      "id": 3,
      "codigo": "APR-5616",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 206.16,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2"
    },
    {
      "id": 4,
      "codigo": "APR-5234",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 122.34,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2"
    },
    {
      "id": 5,
      "codigo": "APR-8678",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 196.78,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2"
    },
    {
      "id": 6,
      "codigo": "APR-2233",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 42.33,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2"
    },
    {
      "id": 7,
      "codigo": "APR-3600",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 176.0,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2"
    },
    {
      "id": 8,
      "codigo": "APR-1231",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 92.31,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-7802",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 78.02,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2"
    },
    {
      "id": 2,
      "codigo": "ANE-4551",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 55.51,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2"
    },
    {
      "id": 3,
      "codigo": "ANE-1499",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 294.99,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2"
    },
    {
      "id": 4,
      "codigo": "ANE-1835",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 358.35,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2"
    },
    {
      "id": 5,
      "codigo": "ANE-1361",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 383.61,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2"
    },
    {
      "id": 6,
      "codigo": "ANE-8950",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 389.5,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2"
    },
    {
      "id": 7,
      "codigo": "ANE-2604",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 316.04,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2"
    },
    {
      "id": 8,
      "codigo": "ANE-3267",
      "nome": "Hugo Anexo",
      "status": "cancelado",
      "valor": 222.67,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e11e6b3ed2"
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

