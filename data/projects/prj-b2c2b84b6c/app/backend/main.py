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
      "codigo": "COL-2562",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 425.62,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-3117",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 21.17,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-7737",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 277.37,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-3187",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 461.87,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-7308",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 123.08,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-6054",
      "nome": "Fábio Colaborador",
      "status": "concluido",
      "valor": 380.54,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "COL-3424",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 134.24,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-3874",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 238.74,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-1153",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 51.53,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c",
      "referencia": "REF-54153",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-4943",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 369.43,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c",
      "referencia": "REF-85943",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-4695",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 336.95,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c",
      "referencia": "REF-32695",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-8303",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 93.03,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c",
      "referencia": "REF-58303",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-8621",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 16.21,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c",
      "referencia": "REF-00621",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-2524",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 495.24,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c",
      "referencia": "REF-98524",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-1712",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 177.12,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c",
      "referencia": "REF-16712",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-4578",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 505.78,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c",
      "referencia": "REF-49578",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-8234",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 412.34,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c"
    },
    {
      "id": 2,
      "codigo": "APR-1044",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 130.44,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c"
    },
    {
      "id": 3,
      "codigo": "APR-8420",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 14.2,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c"
    },
    {
      "id": 4,
      "codigo": "APR-6467",
      "nome": "Diego Aprovacao",
      "status": "cancelado",
      "valor": 64.67,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c"
    },
    {
      "id": 5,
      "codigo": "APR-8175",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 251.75,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c"
    },
    {
      "id": 6,
      "codigo": "APR-6341",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 153.41,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c"
    },
    {
      "id": 7,
      "codigo": "APR-3080",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 440.8,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c"
    },
    {
      "id": 8,
      "codigo": "APR-9260",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 452.6,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-1273",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 182.73,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c"
    },
    {
      "id": 2,
      "codigo": "ANE-6899",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 68.99,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c"
    },
    {
      "id": 3,
      "codigo": "ANE-9304",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 173.04,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c"
    },
    {
      "id": 4,
      "codigo": "ANE-2472",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 364.72,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c"
    },
    {
      "id": 5,
      "codigo": "ANE-4033",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 320.33,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c"
    },
    {
      "id": 6,
      "codigo": "ANE-1988",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 359.88,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c"
    },
    {
      "id": 7,
      "codigo": "ANE-3653",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 206.53,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c"
    },
    {
      "id": 8,
      "codigo": "ANE-5703",
      "nome": "Hugo Anexo",
      "status": "cancelado",
      "valor": 147.03,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b2c2b84b6c"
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

