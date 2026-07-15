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
      "codigo": "COL-2885",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 338.85,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-1222",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 112.22,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-9390",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 203.9,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-6453",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 284.53,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-2646",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 26.46,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-8373",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 213.73,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-2488",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 164.88,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-7028",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 110.28,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-2344",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 83.44,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286",
      "referencia": "REF-07344",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-5775",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 257.75,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286",
      "referencia": "REF-74775",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-9951",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 79.51,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286",
      "referencia": "REF-06951",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-6079",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 380.79,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286",
      "referencia": "REF-37079",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-7976",
      "nome": "Elena Solicitacao",
      "status": "ativo",
      "valor": 89.76,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286",
      "referencia": "REF-57976",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-6704",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 17.04,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286",
      "referencia": "REF-50704",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-7563",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 185.63,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286",
      "referencia": "REF-17563",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-9223",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 222.23,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286",
      "referencia": "REF-21223",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-2584",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 475.84,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286"
    },
    {
      "id": 2,
      "codigo": "APR-9658",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 216.58,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286"
    },
    {
      "id": 3,
      "codigo": "APR-7473",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 454.73,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286"
    },
    {
      "id": 4,
      "codigo": "APR-6042",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 50.42,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286"
    },
    {
      "id": 5,
      "codigo": "APR-2939",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 369.39,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286"
    },
    {
      "id": 6,
      "codigo": "APR-2643",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 286.43,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286"
    },
    {
      "id": 7,
      "codigo": "APR-2164",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 191.64,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286"
    },
    {
      "id": 8,
      "codigo": "APR-1157",
      "nome": "Hugo Aprovacao",
      "status": "pendente",
      "valor": 401.57,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-8326",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 53.26,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286"
    },
    {
      "id": 2,
      "codigo": "ANE-5978",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 409.78,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286"
    },
    {
      "id": 3,
      "codigo": "ANE-7605",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 196.05,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286"
    },
    {
      "id": 4,
      "codigo": "ANE-7173",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 111.73,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286"
    },
    {
      "id": 5,
      "codigo": "ANE-4394",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 293.94,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286"
    },
    {
      "id": 6,
      "codigo": "ANE-8546",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 185.46,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286"
    },
    {
      "id": 7,
      "codigo": "ANE-5658",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 136.58,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286"
    },
    {
      "id": 8,
      "codigo": "ANE-5560",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 215.6,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e27718c286"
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

