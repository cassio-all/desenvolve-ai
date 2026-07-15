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
      "codigo": "COL-2201",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 302.01,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-5317",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 333.17,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-3590",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 165.9,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-1872",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 358.72,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-8524",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 45.24,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-2543",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 285.43,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-7921",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 259.21,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-6683",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 476.83,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-5301",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 13.01,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7",
      "referencia": "REF-50301",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-3899",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 428.99,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7",
      "referencia": "REF-41899",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-6888",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 318.88,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7",
      "referencia": "REF-30888",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-8379",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 23.79,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7",
      "referencia": "REF-51379",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-5427",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 14.27,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7",
      "referencia": "REF-00427",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-9534",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 165.34,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7",
      "referencia": "REF-15534",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-6024",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 180.24,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7",
      "referencia": "REF-67024",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-7885",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 268.85,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7",
      "referencia": "REF-75885",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-3214",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 232.14,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7"
    },
    {
      "id": 2,
      "codigo": "APR-6816",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 68.16,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7"
    },
    {
      "id": 3,
      "codigo": "APR-3158",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 371.58,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7"
    },
    {
      "id": 4,
      "codigo": "APR-9888",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 178.88,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7"
    },
    {
      "id": 5,
      "codigo": "APR-9563",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 205.63,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7"
    },
    {
      "id": 6,
      "codigo": "APR-9815",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 408.15,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7"
    },
    {
      "id": 7,
      "codigo": "APR-4157",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 141.57,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7"
    },
    {
      "id": 8,
      "codigo": "APR-9467",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 444.67,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-1467",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 494.67,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7"
    },
    {
      "id": 2,
      "codigo": "ANE-1783",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 237.83,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7"
    },
    {
      "id": 3,
      "codigo": "ANE-3674",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 286.74,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7"
    },
    {
      "id": 4,
      "codigo": "ANE-8669",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 326.69,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7"
    },
    {
      "id": 5,
      "codigo": "ANE-5482",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 334.82,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7"
    },
    {
      "id": 6,
      "codigo": "ANE-9778",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 407.78,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7"
    },
    {
      "id": 7,
      "codigo": "ANE-6334",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 13.34,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7"
    },
    {
      "id": 8,
      "codigo": "ANE-7085",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 390.85,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f8b5abba7"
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

