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
      "codigo": "COL-8732",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 137.32,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-4052",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 70.52,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-5099",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 440.99,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-2645",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 486.45,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-3606",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 56.06,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-2695",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 356.95,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-4381",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 13.81,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-1273",
      "nome": "Hugo Colaborador",
      "status": "pendente",
      "valor": 222.73,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "operador"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-9768",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 147.68,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635",
      "referencia": "REF-13768",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-1272",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 152.72,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635",
      "referencia": "REF-14272",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-2215",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 302.15,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635",
      "referencia": "REF-29215",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-7466",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 364.66,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635",
      "referencia": "REF-35466",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-9332",
      "nome": "Elena Solicitacao",
      "status": "ativo",
      "valor": 433.32,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635",
      "referencia": "REF-42332",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-9614",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 206.14,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635",
      "referencia": "REF-69614",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-3379",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 303.79,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635",
      "referencia": "REF-29379",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-4152",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 71.52,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635",
      "referencia": "REF-06152",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-7333",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 403.33,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635"
    },
    {
      "id": 2,
      "codigo": "APR-8694",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 246.94,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635"
    },
    {
      "id": 3,
      "codigo": "APR-8096",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 170.96,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635"
    },
    {
      "id": 4,
      "codigo": "APR-9141",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 351.41,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635"
    },
    {
      "id": 5,
      "codigo": "APR-2592",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 105.92,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635"
    },
    {
      "id": 6,
      "codigo": "APR-1350",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 343.5,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635"
    },
    {
      "id": 7,
      "codigo": "APR-7220",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 182.2,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635"
    },
    {
      "id": 8,
      "codigo": "APR-8895",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 448.95,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-6727",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 287.27,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635"
    },
    {
      "id": 2,
      "codigo": "ANE-5344",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 93.44,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635"
    },
    {
      "id": 3,
      "codigo": "ANE-1997",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 329.97,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635"
    },
    {
      "id": 4,
      "codigo": "ANE-4624",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 426.24,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635"
    },
    {
      "id": 5,
      "codigo": "ANE-2825",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 228.25,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635"
    },
    {
      "id": 6,
      "codigo": "ANE-3512",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 455.12,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635"
    },
    {
      "id": 7,
      "codigo": "ANE-2959",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 419.59,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635"
    },
    {
      "id": 8,
      "codigo": "ANE-5408",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 234.08,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9cd52bd635"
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

