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
      "codigo": "COL-4434",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 484.34,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-8250",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 142.5,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-6592",
      "nome": "Carla Colaborador",
      "status": "ativo",
      "valor": 175.92,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 4,
      "codigo": "COL-4690",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 226.9,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-3688",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 216.88,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-8870",
      "nome": "Fábio Colaborador",
      "status": "concluido",
      "valor": 268.7,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "COL-9091",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 220.91,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-4878",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 48.78,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-4680",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 426.8,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee",
      "referencia": "REF-41680",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-5903",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 339.03,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee",
      "referencia": "REF-82903",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-1879",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 258.79,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee",
      "referencia": "REF-24879",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-5700",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 477.0,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee",
      "referencia": "REF-96700",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-3373",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 53.73,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee",
      "referencia": "REF-54373",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-1221",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 22.21,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee",
      "referencia": "REF-01221",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-8859",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 68.59,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee",
      "referencia": "REF-55859",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-3055",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 10.55,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee",
      "referencia": "REF-50055",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-9106",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 131.06,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee"
    },
    {
      "id": 2,
      "codigo": "APR-2584",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 275.84,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee"
    },
    {
      "id": 3,
      "codigo": "APR-4945",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 359.45,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee"
    },
    {
      "id": 4,
      "codigo": "APR-9028",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 180.28,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee"
    },
    {
      "id": 5,
      "codigo": "APR-2010",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 160.1,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee"
    },
    {
      "id": 6,
      "codigo": "APR-4016",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 210.16,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee"
    },
    {
      "id": 7,
      "codigo": "APR-5168",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 391.68,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee"
    },
    {
      "id": 8,
      "codigo": "APR-7853",
      "nome": "Hugo Aprovacao",
      "status": "pendente",
      "valor": 58.53,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-1345",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 73.45,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee"
    },
    {
      "id": 2,
      "codigo": "ANE-4568",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 255.68,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee"
    },
    {
      "id": 3,
      "codigo": "ANE-3445",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 284.45,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee"
    },
    {
      "id": 4,
      "codigo": "ANE-4105",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 451.05,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee"
    },
    {
      "id": 5,
      "codigo": "ANE-2826",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 88.26,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee"
    },
    {
      "id": 6,
      "codigo": "ANE-4682",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 476.82,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee"
    },
    {
      "id": 7,
      "codigo": "ANE-7840",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 398.4,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee"
    },
    {
      "id": 8,
      "codigo": "ANE-1470",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 174.7,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2eeac444ee"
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

