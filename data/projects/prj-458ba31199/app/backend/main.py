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
      "codigo": "COL-7160",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 491.6,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-3257",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 42.57,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-4405",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 264.05,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-6227",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 182.27,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-5238",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 212.38,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-7417",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 224.17,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-5996",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 39.96,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-3619",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 146.19,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-1866",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 148.66,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199",
      "referencia": "REF-13866",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-2346",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 173.46,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199",
      "referencia": "REF-66346",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-4220",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 292.2,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199",
      "referencia": "REF-28220",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-4811",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 478.11,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199",
      "referencia": "REF-96811",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-9853",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 248.53,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199",
      "referencia": "REF-23853",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-4067",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 230.67,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199",
      "referencia": "REF-22067",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-2370",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 73.7,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199",
      "referencia": "REF-56370",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-7361",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 503.61,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199",
      "referencia": "REF-99361",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-3220",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 132.2,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199"
    },
    {
      "id": 2,
      "codigo": "APR-4084",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 440.84,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199"
    },
    {
      "id": 3,
      "codigo": "APR-7089",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 320.89,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199"
    },
    {
      "id": 4,
      "codigo": "APR-2269",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 212.69,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199"
    },
    {
      "id": 5,
      "codigo": "APR-4390",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 453.9,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199"
    },
    {
      "id": 6,
      "codigo": "APR-8112",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 471.12,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199"
    },
    {
      "id": 7,
      "codigo": "APR-6277",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 202.77,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199"
    },
    {
      "id": 8,
      "codigo": "APR-2883",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 398.83,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-4403",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 454.03,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199"
    },
    {
      "id": 2,
      "codigo": "ANE-7542",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 375.42,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199"
    },
    {
      "id": 3,
      "codigo": "ANE-8690",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 396.9,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199"
    },
    {
      "id": 4,
      "codigo": "ANE-1777",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 177.77,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199"
    },
    {
      "id": 5,
      "codigo": "ANE-8878",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 98.78,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199"
    },
    {
      "id": 6,
      "codigo": "ANE-8880",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 128.8,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199"
    },
    {
      "id": 7,
      "codigo": "ANE-7471",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 134.71,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199"
    },
    {
      "id": 8,
      "codigo": "ANE-4133",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 11.33,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-458ba31199"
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

