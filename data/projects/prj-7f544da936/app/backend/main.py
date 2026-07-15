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
      "codigo": "COL-4171",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 291.71,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-6418",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 84.18,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-8028",
      "nome": "Carla Colaborador",
      "status": "ativo",
      "valor": 420.28,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 4,
      "codigo": "COL-1322",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 63.22,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-8948",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 239.48,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-3060",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 30.6,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-6775",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 467.75,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-1803",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 248.03,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-1901",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 499.01,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936",
      "referencia": "REF-98901",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-8124",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 271.24,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936",
      "referencia": "REF-26124",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-8329",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 273.29,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936",
      "referencia": "REF-26329",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-8610",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 426.1,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936",
      "referencia": "REF-91610",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-7802",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 88.02,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936",
      "referencia": "REF-57802",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-5696",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 286.96,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936",
      "referencia": "REF-27696",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-8551",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 325.51,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936",
      "referencia": "REF-81551",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-2285",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 272.85,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936",
      "referencia": "REF-76285",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-6867",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 318.67,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936"
    },
    {
      "id": 2,
      "codigo": "APR-5341",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 33.41,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936"
    },
    {
      "id": 3,
      "codigo": "APR-1354",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 323.54,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936"
    },
    {
      "id": 4,
      "codigo": "APR-5117",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 291.17,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936"
    },
    {
      "id": 5,
      "codigo": "APR-9318",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 343.18,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936"
    },
    {
      "id": 6,
      "codigo": "APR-3891",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 148.91,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936"
    },
    {
      "id": 7,
      "codigo": "APR-9291",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 162.91,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936"
    },
    {
      "id": 8,
      "codigo": "APR-3323",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 453.23,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-8007",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 410.07,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936"
    },
    {
      "id": 2,
      "codigo": "ANE-8871",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 48.71,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936"
    },
    {
      "id": 3,
      "codigo": "ANE-8683",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 386.83,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936"
    },
    {
      "id": 4,
      "codigo": "ANE-6993",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 249.93,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936"
    },
    {
      "id": 5,
      "codigo": "ANE-1392",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 483.92,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936"
    },
    {
      "id": 6,
      "codigo": "ANE-7962",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 19.62,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936"
    },
    {
      "id": 7,
      "codigo": "ANE-3149",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 171.49,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936"
    },
    {
      "id": 8,
      "codigo": "ANE-2998",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 49.98,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f544da936"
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

