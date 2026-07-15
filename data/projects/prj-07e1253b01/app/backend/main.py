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
      "codigo": "COL-6376",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 473.76,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-6416",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 454.16,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-2251",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 12.51,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-5500",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 105.0,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-8288",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 142.88,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-9216",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 132.16,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-4621",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 406.21,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-1030",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 210.3,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-2695",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 446.95,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01",
      "referencia": "REF-93695",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-1164",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 311.64,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01",
      "referencia": "REF-30164",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-1583",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 155.83,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01",
      "referencia": "REF-14583",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-9558",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 505.58,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01",
      "referencia": "REF-99558",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-3782",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 107.82,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01",
      "referencia": "REF-59782",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-7631",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 426.31,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01",
      "referencia": "REF-91631",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-2785",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 267.85,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01",
      "referencia": "REF-75785",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-5769",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 327.69,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01",
      "referencia": "REF-81769",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-6882",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 328.82,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01"
    },
    {
      "id": 2,
      "codigo": "APR-8408",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 84.08,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01"
    },
    {
      "id": 3,
      "codigo": "APR-3056",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 480.56,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01"
    },
    {
      "id": 4,
      "codigo": "APR-7813",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 68.13,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01"
    },
    {
      "id": 5,
      "codigo": "APR-3563",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 445.63,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01"
    },
    {
      "id": 6,
      "codigo": "APR-8673",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 296.73,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01"
    },
    {
      "id": 7,
      "codigo": "APR-6332",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 123.32,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01"
    },
    {
      "id": 8,
      "codigo": "APR-7994",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 379.94,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-8740",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 97.4,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01"
    },
    {
      "id": 2,
      "codigo": "ANE-7199",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 441.99,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01"
    },
    {
      "id": 3,
      "codigo": "ANE-4191",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 71.91,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01"
    },
    {
      "id": 4,
      "codigo": "ANE-2942",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 329.42,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01"
    },
    {
      "id": 5,
      "codigo": "ANE-4018",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 230.18,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01"
    },
    {
      "id": 6,
      "codigo": "ANE-7662",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 66.62,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01"
    },
    {
      "id": 7,
      "codigo": "ANE-8884",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 138.84,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01"
    },
    {
      "id": 8,
      "codigo": "ANE-6164",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 461.64,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-07e1253b01"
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

