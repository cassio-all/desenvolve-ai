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
      "codigo": "COL-8059",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 440.59,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-1760",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 37.6,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-4141",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 11.41,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-5390",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 473.9,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-6982",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 419.82,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-4249",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 382.49,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-5280",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 232.8,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-4804",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 138.04,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-6479",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 214.79,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39",
      "referencia": "REF-70479",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-9335",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 343.35,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39",
      "referencia": "REF-33335",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-1174",
      "nome": "Carla Solicitacao",
      "status": "concluido",
      "valor": 91.74,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39",
      "referencia": "REF-58174",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-2684",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 246.84,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39",
      "referencia": "REF-23684",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-2644",
      "nome": "Elena Solicitacao",
      "status": "ativo",
      "valor": 26.44,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39",
      "referencia": "REF-51644",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-7246",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 22.46,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39",
      "referencia": "REF-51246",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-5025",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 20.25,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39",
      "referencia": "REF-51025",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-4139",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 421.39,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39",
      "referencia": "REF-91139",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-9761",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 257.61,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39"
    },
    {
      "id": 2,
      "codigo": "APR-4734",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 87.34,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39"
    },
    {
      "id": 3,
      "codigo": "APR-7921",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 219.21,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39"
    },
    {
      "id": 4,
      "codigo": "APR-7423",
      "nome": "Diego Aprovacao",
      "status": "cancelado",
      "valor": 364.23,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39"
    },
    {
      "id": 5,
      "codigo": "APR-4468",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 304.68,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39"
    },
    {
      "id": 6,
      "codigo": "APR-4822",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 308.22,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39"
    },
    {
      "id": 7,
      "codigo": "APR-9531",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 115.31,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39"
    },
    {
      "id": 8,
      "codigo": "APR-9502",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 445.02,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-3344",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 373.44,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39"
    },
    {
      "id": 2,
      "codigo": "ANE-2002",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 500.02,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39"
    },
    {
      "id": 3,
      "codigo": "ANE-7479",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 164.79,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39"
    },
    {
      "id": 4,
      "codigo": "ANE-7396",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 353.96,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39"
    },
    {
      "id": 5,
      "codigo": "ANE-5665",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 376.65,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39"
    },
    {
      "id": 6,
      "codigo": "ANE-5569",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 145.69,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39"
    },
    {
      "id": 7,
      "codigo": "ANE-9896",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 388.96,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39"
    },
    {
      "id": 8,
      "codigo": "ANE-8873",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 188.73,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-13d1a26d39"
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

