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
      "codigo": "COL-7413",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 84.13,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-7761",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 197.61,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-6663",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 96.63,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-2420",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 234.2,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-1622",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 56.22,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-3715",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 127.15,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-9286",
      "nome": "Gisele Colaborador",
      "status": "concluido",
      "valor": 412.86,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "COL-2936",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 489.36,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-2705",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 437.05,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4",
      "referencia": "REF-42705",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-5190",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 41.9,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4",
      "referencia": "REF-03190",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-9400",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 224.0,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4",
      "referencia": "REF-21400",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-9653",
      "nome": "Diego Solicitacao",
      "status": "pendente",
      "valor": 156.53,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4",
      "referencia": "REF-64653",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-5578",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 45.78,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4",
      "referencia": "REF-03578",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-9257",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 482.57,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4",
      "referencia": "REF-47257",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-7667",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 106.67,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4",
      "referencia": "REF-59667",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-2735",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 17.35,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4",
      "referencia": "REF-00735",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-2445",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 94.45,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4"
    },
    {
      "id": 2,
      "codigo": "APR-3264",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 372.64,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4"
    },
    {
      "id": 3,
      "codigo": "APR-6465",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 24.65,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4"
    },
    {
      "id": 4,
      "codigo": "APR-1911",
      "nome": "Diego Aprovacao",
      "status": "cancelado",
      "valor": 439.11,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4"
    },
    {
      "id": 5,
      "codigo": "APR-9202",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 502.02,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4"
    },
    {
      "id": 6,
      "codigo": "APR-3814",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 258.14,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4"
    },
    {
      "id": 7,
      "codigo": "APR-5620",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 366.2,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4"
    },
    {
      "id": 8,
      "codigo": "APR-9871",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 48.71,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-1860",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 498.6,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4"
    },
    {
      "id": 2,
      "codigo": "ANE-7050",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 380.5,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4"
    },
    {
      "id": 3,
      "codigo": "ANE-4826",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 308.26,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4"
    },
    {
      "id": 4,
      "codigo": "ANE-3821",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 258.21,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4"
    },
    {
      "id": 5,
      "codigo": "ANE-7827",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 138.27,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4"
    },
    {
      "id": 6,
      "codigo": "ANE-7263",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 332.63,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4"
    },
    {
      "id": 7,
      "codigo": "ANE-1813",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 298.13,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4"
    },
    {
      "id": 8,
      "codigo": "ANE-7189",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 61.89,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8c666f45f4"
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

