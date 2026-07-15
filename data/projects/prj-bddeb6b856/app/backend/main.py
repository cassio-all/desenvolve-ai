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
      "codigo": "COL-9376",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 223.76,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-5645",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 206.45,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-1960",
      "nome": "Carla Colaborador",
      "status": "ativo",
      "valor": 79.6,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 4,
      "codigo": "COL-3373",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 473.73,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-1965",
      "nome": "Elena Colaborador",
      "status": "pendente",
      "valor": 89.65,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "COL-4333",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 263.33,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-3677",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 486.77,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-8467",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 154.67,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-9374",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 93.74,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856",
      "referencia": "REF-58374",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-6579",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 65.79,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856",
      "referencia": "REF-05579",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-5320",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 413.2,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856",
      "referencia": "REF-90320",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-3288",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 272.88,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856",
      "referencia": "REF-26288",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-8007",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 160.07,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856",
      "referencia": "REF-65007",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-2873",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 298.73,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856",
      "referencia": "REF-78873",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-2786",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 217.86,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856",
      "referencia": "REF-20786",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-7908",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 479.08,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856",
      "referencia": "REF-96908",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-1823",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 168.23,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856"
    },
    {
      "id": 2,
      "codigo": "APR-7993",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 29.93,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856"
    },
    {
      "id": 3,
      "codigo": "APR-6533",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 405.33,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856"
    },
    {
      "id": 4,
      "codigo": "APR-5919",
      "nome": "Diego Aprovacao",
      "status": "cancelado",
      "valor": 189.19,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856"
    },
    {
      "id": 5,
      "codigo": "APR-8087",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 160.87,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856"
    },
    {
      "id": 6,
      "codigo": "APR-8447",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 184.47,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856"
    },
    {
      "id": 7,
      "codigo": "APR-6738",
      "nome": "Gisele Aprovacao",
      "status": "concluido",
      "valor": 27.38,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856"
    },
    {
      "id": 8,
      "codigo": "APR-8820",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 258.2,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-5120",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 381.2,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856"
    },
    {
      "id": 2,
      "codigo": "ANE-5957",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 199.57,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856"
    },
    {
      "id": 3,
      "codigo": "ANE-1926",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 289.26,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856"
    },
    {
      "id": 4,
      "codigo": "ANE-7534",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 395.34,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856"
    },
    {
      "id": 5,
      "codigo": "ANE-9217",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 292.17,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856"
    },
    {
      "id": 6,
      "codigo": "ANE-8653",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 296.53,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856"
    },
    {
      "id": 7,
      "codigo": "ANE-3424",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 144.24,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856"
    },
    {
      "id": 8,
      "codigo": "ANE-6826",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 428.26,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bddeb6b856"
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

