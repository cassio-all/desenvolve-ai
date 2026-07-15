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
      "codigo": "COL-6820",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 488.2,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-3567",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 85.67,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-7423",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 24.23,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-8057",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 330.57,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-9569",
      "nome": "Elena Colaborador",
      "status": "pendente",
      "valor": 155.69,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "COL-8091",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 420.91,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-4536",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 85.36,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-3278",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 372.78,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-4644",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 56.44,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935",
      "referencia": "REF-04644",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-5544",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 255.44,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935",
      "referencia": "REF-24544",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-7464",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 314.64,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935",
      "referencia": "REF-80464",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-4908",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 419.08,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935",
      "referencia": "REF-90908",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-2250",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 392.5,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935",
      "referencia": "REF-38250",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-9128",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 221.28,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935",
      "referencia": "REF-71128",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-1432",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 434.32,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935",
      "referencia": "REF-42432",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-9777",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 57.77,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935",
      "referencia": "REF-04777",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-9255",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 52.55,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935"
    },
    {
      "id": 2,
      "codigo": "APR-5679",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 476.79,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935"
    },
    {
      "id": 3,
      "codigo": "APR-4614",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 356.14,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935"
    },
    {
      "id": 4,
      "codigo": "APR-3624",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 456.24,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935"
    },
    {
      "id": 5,
      "codigo": "APR-8263",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 462.63,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935"
    },
    {
      "id": 6,
      "codigo": "APR-3392",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 293.92,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935"
    },
    {
      "id": 7,
      "codigo": "APR-8688",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 186.88,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935"
    },
    {
      "id": 8,
      "codigo": "APR-8504",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 175.04,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-6876",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 48.76,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935"
    },
    {
      "id": 2,
      "codigo": "ANE-3192",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 161.92,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935"
    },
    {
      "id": 3,
      "codigo": "ANE-4349",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 63.49,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935"
    },
    {
      "id": 4,
      "codigo": "ANE-5926",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 429.26,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935"
    },
    {
      "id": 5,
      "codigo": "ANE-8426",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 444.26,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935"
    },
    {
      "id": 6,
      "codigo": "ANE-1591",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 45.91,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935"
    },
    {
      "id": 7,
      "codigo": "ANE-1525",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 175.25,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935"
    },
    {
      "id": 8,
      "codigo": "ANE-1353",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 203.53,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e4b0562935"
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

