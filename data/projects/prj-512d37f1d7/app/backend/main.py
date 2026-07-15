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
      "codigo": "COL-1626",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 46.26,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-3821",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 178.21,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-9037",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 100.37,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-6160",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 411.6,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-5179",
      "nome": "Elena Colaborador",
      "status": "cancelado",
      "valor": 281.79,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "COL-3790",
      "nome": "Fábio Colaborador",
      "status": "concluido",
      "valor": 327.9,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "COL-1404",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 294.04,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-9435",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 374.35,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-4589",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 155.89,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7",
      "referencia": "REF-14589",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-2543",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 55.43,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7",
      "referencia": "REF-54543",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-8246",
      "nome": "Carla Solicitacao",
      "status": "concluido",
      "valor": 392.46,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7",
      "referencia": "REF-88246",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-5097",
      "nome": "Diego Solicitacao",
      "status": "pendente",
      "valor": 330.97,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7",
      "referencia": "REF-82097",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-3961",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 99.61,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7",
      "referencia": "REF-08961",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-7735",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 327.35,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7",
      "referencia": "REF-31735",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-5743",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 127.43,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7",
      "referencia": "REF-11743",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-3404",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 124.04,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7",
      "referencia": "REF-11404",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-7513",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 465.13,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7"
    },
    {
      "id": 2,
      "codigo": "APR-4092",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 150.92,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7"
    },
    {
      "id": 3,
      "codigo": "APR-3837",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 358.37,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7"
    },
    {
      "id": 4,
      "codigo": "APR-4277",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 112.77,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7"
    },
    {
      "id": 5,
      "codigo": "APR-8896",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 68.96,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7"
    },
    {
      "id": 6,
      "codigo": "APR-2600",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 96.0,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7"
    },
    {
      "id": 7,
      "codigo": "APR-3079",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 430.79,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7"
    },
    {
      "id": 8,
      "codigo": "APR-2009",
      "nome": "Hugo Aprovacao",
      "status": "pendente",
      "valor": 140.09,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-9896",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 68.96,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7"
    },
    {
      "id": 2,
      "codigo": "ANE-3729",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 397.29,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7"
    },
    {
      "id": 3,
      "codigo": "ANE-5442",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 254.42,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7"
    },
    {
      "id": 4,
      "codigo": "ANE-7878",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 78.78,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7"
    },
    {
      "id": 5,
      "codigo": "ANE-5179",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 51.79,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7"
    },
    {
      "id": 6,
      "codigo": "ANE-4343",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 133.43,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7"
    },
    {
      "id": 7,
      "codigo": "ANE-7260",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 62.6,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7"
    },
    {
      "id": 8,
      "codigo": "ANE-1166",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 441.66,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-512d37f1d7"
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

