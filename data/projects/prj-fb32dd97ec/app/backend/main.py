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
      "codigo": "COL-9470",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 374.7,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-7311",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 453.11,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-1515",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 415.15,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-5442",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 144.42,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-9227",
      "nome": "Elena Colaborador",
      "status": "cancelado",
      "valor": 22.27,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "COL-7109",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 421.09,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-7213",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 222.13,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-5498",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 284.98,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-6359",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 373.59,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec",
      "referencia": "REF-36359",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-1300",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 393.0,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec",
      "referencia": "REF-88300",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-2167",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 431.67,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec",
      "referencia": "REF-92167",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-3505",
      "nome": "Diego Solicitacao",
      "status": "pendente",
      "valor": 155.05,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec",
      "referencia": "REF-64505",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-6574",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 125.74,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec",
      "referencia": "REF-61574",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-7541",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 295.41,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec",
      "referencia": "REF-78541",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-4318",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 503.18,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec",
      "referencia": "REF-49318",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-1515",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 355.15,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec",
      "referencia": "REF-84515",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-7443",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 124.43,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec"
    },
    {
      "id": 2,
      "codigo": "APR-6710",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 467.1,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec"
    },
    {
      "id": 3,
      "codigo": "APR-7093",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 180.93,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec"
    },
    {
      "id": 4,
      "codigo": "APR-7658",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 206.58,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec"
    },
    {
      "id": 5,
      "codigo": "APR-7903",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 469.03,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec"
    },
    {
      "id": 6,
      "codigo": "APR-3111",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 501.11,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec"
    },
    {
      "id": 7,
      "codigo": "APR-3570",
      "nome": "Gisele Aprovacao",
      "status": "concluido",
      "valor": 165.7,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec"
    },
    {
      "id": 8,
      "codigo": "APR-5978",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 349.78,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-5989",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 49.89,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec"
    },
    {
      "id": 2,
      "codigo": "ANE-9522",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 325.22,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec"
    },
    {
      "id": 3,
      "codigo": "ANE-8820",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 98.2,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec"
    },
    {
      "id": 4,
      "codigo": "ANE-3300",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 343.0,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec"
    },
    {
      "id": 5,
      "codigo": "ANE-6073",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 80.73,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec"
    },
    {
      "id": 6,
      "codigo": "ANE-3473",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 84.73,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec"
    },
    {
      "id": 7,
      "codigo": "ANE-5632",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 146.32,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec"
    },
    {
      "id": 8,
      "codigo": "ANE-7380",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 333.8,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fb32dd97ec"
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

