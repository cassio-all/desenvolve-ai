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
      "codigo": "COL-8214",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 202.14,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-4295",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 422.95,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-4258",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 342.58,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-7602",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 306.02,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-9797",
      "nome": "Elena Colaborador",
      "status": "pendente",
      "valor": 307.97,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "COL-2344",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 393.44,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-9721",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 97.21,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-3717",
      "nome": "Hugo Colaborador",
      "status": "pendente",
      "valor": 197.17,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "operador"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-4505",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 15.05,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d",
      "referencia": "REF-50505",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-7983",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 339.83,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d",
      "referencia": "REF-82983",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-8283",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 352.83,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d",
      "referencia": "REF-84283",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-8392",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 263.92,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d",
      "referencia": "REF-75392",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-6530",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 175.3,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d",
      "referencia": "REF-66530",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-7663",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 316.63,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d",
      "referencia": "REF-80663",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-4138",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 51.38,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d",
      "referencia": "REF-04138",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-8791",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 17.91,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d",
      "referencia": "REF-50791",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-5019",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 470.19,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d"
    },
    {
      "id": 2,
      "codigo": "APR-1340",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 143.4,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d"
    },
    {
      "id": 3,
      "codigo": "APR-5749",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 307.49,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d"
    },
    {
      "id": 4,
      "codigo": "APR-1182",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 11.82,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d"
    },
    {
      "id": 5,
      "codigo": "APR-3819",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 208.19,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d"
    },
    {
      "id": 6,
      "codigo": "APR-9105",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 201.05,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d"
    },
    {
      "id": 7,
      "codigo": "APR-1372",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 173.72,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d"
    },
    {
      "id": 8,
      "codigo": "APR-9386",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 323.86,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-3566",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 165.66,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d"
    },
    {
      "id": 2,
      "codigo": "ANE-9196",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 81.96,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d"
    },
    {
      "id": 3,
      "codigo": "ANE-8224",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 382.24,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d"
    },
    {
      "id": 4,
      "codigo": "ANE-8916",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 509.16,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d"
    },
    {
      "id": 5,
      "codigo": "ANE-6540",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 465.4,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d"
    },
    {
      "id": 6,
      "codigo": "ANE-5420",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 414.2,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d"
    },
    {
      "id": 7,
      "codigo": "ANE-3299",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 222.99,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d"
    },
    {
      "id": 8,
      "codigo": "ANE-9139",
      "nome": "Hugo Anexo",
      "status": "cancelado",
      "valor": 151.39,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2afc4d4a0d"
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

