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
      "codigo": "COL-1496",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 394.96,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-9690",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 386.9,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-1019",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 270.19,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-4990",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 239.9,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-7922",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 69.22,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-6900",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 39.0,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-6085",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 350.85,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-8656",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 236.56,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-5520",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 45.2,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa",
      "referencia": "REF-53520",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-2152",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 461.52,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa",
      "referencia": "REF-95152",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-6701",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 287.01,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa",
      "referencia": "REF-27701",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-3587",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 185.87,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa",
      "referencia": "REF-17587",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-5446",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 194.46,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa",
      "referencia": "REF-18446",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-4808",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 478.08,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa",
      "referencia": "REF-96808",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-9890",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 468.9,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa",
      "referencia": "REF-95890",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-1203",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 262.03,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa",
      "referencia": "REF-75203",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-5375",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 383.75,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa"
    },
    {
      "id": 2,
      "codigo": "APR-9471",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 64.71,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa"
    },
    {
      "id": 3,
      "codigo": "APR-3064",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 470.64,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa"
    },
    {
      "id": 4,
      "codigo": "APR-7976",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 109.76,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa"
    },
    {
      "id": 5,
      "codigo": "APR-9558",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 75.58,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa"
    },
    {
      "id": 6,
      "codigo": "APR-1567",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 405.67,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa"
    },
    {
      "id": 7,
      "codigo": "APR-2672",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 386.72,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa"
    },
    {
      "id": 8,
      "codigo": "APR-6178",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 441.78,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-5040",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 160.4,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa"
    },
    {
      "id": 2,
      "codigo": "ANE-3989",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 139.89,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa"
    },
    {
      "id": 3,
      "codigo": "ANE-1733",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 137.33,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa"
    },
    {
      "id": 4,
      "codigo": "ANE-1559",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 205.59,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa"
    },
    {
      "id": 5,
      "codigo": "ANE-6422",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 424.22,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa"
    },
    {
      "id": 6,
      "codigo": "ANE-8034",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 270.34,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa"
    },
    {
      "id": 7,
      "codigo": "ANE-3798",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 377.98,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa"
    },
    {
      "id": 8,
      "codigo": "ANE-2034",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 390.34,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6b74d877fa"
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

