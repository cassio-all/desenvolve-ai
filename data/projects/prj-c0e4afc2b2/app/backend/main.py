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
      "codigo": "COL-2064",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 410.64,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-3468",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 174.68,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-1361",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 13.61,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-6689",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 236.89,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-2482",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 104.82,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-3072",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 20.72,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-2327",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 103.27,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-6404",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 124.04,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-1413",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 54.13,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2",
      "referencia": "REF-54413",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-7253",
      "nome": "Bruno Solicitacao",
      "status": "pendente",
      "valor": 372.53,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2",
      "referencia": "REF-86253",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-9360",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 53.6,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2",
      "referencia": "REF-54360",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-6807",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 288.07,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2",
      "referencia": "REF-27807",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-2055",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 160.55,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2",
      "referencia": "REF-15055",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-8885",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 318.85,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2",
      "referencia": "REF-80885",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-1630",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 66.3,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2",
      "referencia": "REF-55630",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-5779",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 357.79,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2",
      "referencia": "REF-34779",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-9273",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 112.73,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2"
    },
    {
      "id": 2,
      "codigo": "APR-1454",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 164.54,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2"
    },
    {
      "id": 3,
      "codigo": "APR-1038",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 460.38,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2"
    },
    {
      "id": 4,
      "codigo": "APR-9226",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 212.26,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2"
    },
    {
      "id": 5,
      "codigo": "APR-1790",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 157.9,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2"
    },
    {
      "id": 6,
      "codigo": "APR-6021",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 200.21,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2"
    },
    {
      "id": 7,
      "codigo": "APR-6227",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 252.27,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2"
    },
    {
      "id": 8,
      "codigo": "APR-7188",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 301.88,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-8368",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 213.68,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2"
    },
    {
      "id": 2,
      "codigo": "ANE-1546",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 385.46,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2"
    },
    {
      "id": 3,
      "codigo": "ANE-4193",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 301.93,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2"
    },
    {
      "id": 4,
      "codigo": "ANE-7447",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 274.47,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2"
    },
    {
      "id": 5,
      "codigo": "ANE-1212",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 152.12,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2"
    },
    {
      "id": 6,
      "codigo": "ANE-6320",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 203.2,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2"
    },
    {
      "id": 7,
      "codigo": "ANE-2846",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 328.46,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2"
    },
    {
      "id": 8,
      "codigo": "ANE-6342",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 173.42,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c0e4afc2b2"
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

