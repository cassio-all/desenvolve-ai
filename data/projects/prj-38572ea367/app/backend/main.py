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
      "codigo": "COL-3669",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 346.69,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-1290",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 32.9,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-2362",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 373.62,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-6819",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 98.19,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-2792",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 257.92,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-3763",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 347.63,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-6067",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 50.67,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-1896",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 358.96,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-6923",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 139.23,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367",
      "referencia": "REF-62923",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-8503",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 15.03,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367",
      "referencia": "REF-00503",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-2448",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 254.48,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367",
      "referencia": "REF-24448",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-1853",
      "nome": "Diego Solicitacao",
      "status": "pendente",
      "valor": 358.53,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367",
      "referencia": "REF-34853",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-3357",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 193.57,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367",
      "referencia": "REF-68357",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-6834",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 448.34,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367",
      "referencia": "REF-93834",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-6569",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 475.69,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367",
      "referencia": "REF-96569",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-8295",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 182.95,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367",
      "referencia": "REF-67295",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-8849",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 148.49,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367"
    },
    {
      "id": 2,
      "codigo": "APR-1874",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 348.74,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367"
    },
    {
      "id": 3,
      "codigo": "APR-4958",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 39.58,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367"
    },
    {
      "id": 4,
      "codigo": "APR-2146",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 161.46,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367"
    },
    {
      "id": 5,
      "codigo": "APR-4023",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 10.23,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367"
    },
    {
      "id": 6,
      "codigo": "APR-7809",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 488.09,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367"
    },
    {
      "id": 7,
      "codigo": "APR-8927",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 259.27,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367"
    },
    {
      "id": 8,
      "codigo": "APR-3391",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 23.91,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-4905",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 49.05,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367"
    },
    {
      "id": 2,
      "codigo": "ANE-4276",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 132.76,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367"
    },
    {
      "id": 3,
      "codigo": "ANE-9240",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 242.4,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367"
    },
    {
      "id": 4,
      "codigo": "ANE-1623",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 496.23,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367"
    },
    {
      "id": 5,
      "codigo": "ANE-9281",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 452.81,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367"
    },
    {
      "id": 6,
      "codigo": "ANE-2697",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 286.97,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367"
    },
    {
      "id": 7,
      "codigo": "ANE-3888",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 418.88,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367"
    },
    {
      "id": 8,
      "codigo": "ANE-3015",
      "nome": "Hugo Anexo",
      "status": "cancelado",
      "valor": 70.15,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-38572ea367"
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

