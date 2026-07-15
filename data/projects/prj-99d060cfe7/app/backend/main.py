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
      "codigo": "COL-1843",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 48.43,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-8527",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 105.27,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-5729",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 117.29,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-6596",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 115.96,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-9577",
      "nome": "Elena Colaborador",
      "status": "pendente",
      "valor": 455.77,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "COL-9241",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 122.41,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-2434",
      "nome": "Gisele Colaborador",
      "status": "concluido",
      "valor": 494.34,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "COL-8825",
      "nome": "Hugo Colaborador",
      "status": "pendente",
      "valor": 288.25,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "operador"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-3578",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 265.78,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7",
      "referencia": "REF-75578",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-4669",
      "nome": "Bruno Solicitacao",
      "status": "pendente",
      "valor": 106.69,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7",
      "referencia": "REF-09669",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-5385",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 293.85,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7",
      "referencia": "REF-28385",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-9834",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 428.34,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7",
      "referencia": "REF-91834",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-3729",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 277.29,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7",
      "referencia": "REF-76729",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-6660",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 226.6,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7",
      "referencia": "REF-21660",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-3535",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 225.35,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7",
      "referencia": "REF-21535",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-5774",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 427.74,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7",
      "referencia": "REF-41774",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-8422",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 414.22,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7"
    },
    {
      "id": 2,
      "codigo": "APR-6305",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 353.05,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7"
    },
    {
      "id": 3,
      "codigo": "APR-2119",
      "nome": "Carla Aprovacao",
      "status": "cancelado",
      "valor": 111.19,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7"
    },
    {
      "id": 4,
      "codigo": "APR-4949",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 39.49,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7"
    },
    {
      "id": 5,
      "codigo": "APR-1550",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 255.5,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7"
    },
    {
      "id": 6,
      "codigo": "APR-6499",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 144.99,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7"
    },
    {
      "id": 7,
      "codigo": "APR-6570",
      "nome": "Gisele Aprovacao",
      "status": "concluido",
      "valor": 405.7,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7"
    },
    {
      "id": 8,
      "codigo": "APR-1449",
      "nome": "Hugo Aprovacao",
      "status": "pendente",
      "valor": 314.49,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-6474",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 344.74,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7"
    },
    {
      "id": 2,
      "codigo": "ANE-7266",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 32.66,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7"
    },
    {
      "id": 3,
      "codigo": "ANE-7068",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 30.68,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7"
    },
    {
      "id": 4,
      "codigo": "ANE-2905",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 109.05,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7"
    },
    {
      "id": 5,
      "codigo": "ANE-3598",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 155.98,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7"
    },
    {
      "id": 6,
      "codigo": "ANE-9115",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 401.15,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7"
    },
    {
      "id": 7,
      "codigo": "ANE-6970",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 59.7,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7"
    },
    {
      "id": 8,
      "codigo": "ANE-6556",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 475.56,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-99d060cfe7"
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

