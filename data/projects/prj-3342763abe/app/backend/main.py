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
      "codigo": "COL-6198",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 231.98,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-6266",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 192.66,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-1081",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 100.81,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-3850",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 228.5,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-4482",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 84.82,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-2262",
      "nome": "Fábio Colaborador",
      "status": "concluido",
      "valor": 422.62,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "COL-4196",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 191.96,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-4074",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 310.74,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-3242",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 222.42,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe",
      "referencia": "REF-71242",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-7496",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 54.96,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe",
      "referencia": "REF-04496",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-5954",
      "nome": "Carla Solicitacao",
      "status": "concluido",
      "valor": 309.54,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe",
      "referencia": "REF-29954",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-8388",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 33.88,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe",
      "referencia": "REF-02388",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-6385",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 273.85,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe",
      "referencia": "REF-76385",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-5921",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 229.21,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe",
      "referencia": "REF-21921",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-3096",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 30.96,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe",
      "referencia": "REF-52096",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-4493",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 124.93,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe",
      "referencia": "REF-61493",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-5235",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 382.35,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe"
    },
    {
      "id": 2,
      "codigo": "APR-8778",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 307.78,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe"
    },
    {
      "id": 3,
      "codigo": "APR-2656",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 36.56,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe"
    },
    {
      "id": 4,
      "codigo": "APR-8345",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 293.45,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe"
    },
    {
      "id": 5,
      "codigo": "APR-2844",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 148.44,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe"
    },
    {
      "id": 6,
      "codigo": "APR-5746",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 177.46,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe"
    },
    {
      "id": 7,
      "codigo": "APR-9389",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 153.89,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe"
    },
    {
      "id": 8,
      "codigo": "APR-3218",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 322.18,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-8460",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 114.6,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe"
    },
    {
      "id": 2,
      "codigo": "ANE-8767",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 127.67,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe"
    },
    {
      "id": 3,
      "codigo": "ANE-4585",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 35.85,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe"
    },
    {
      "id": 4,
      "codigo": "ANE-5653",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 226.53,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe"
    },
    {
      "id": 5,
      "codigo": "ANE-3037",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 40.37,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe"
    },
    {
      "id": 6,
      "codigo": "ANE-2826",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 158.26,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe"
    },
    {
      "id": 7,
      "codigo": "ANE-4890",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 358.9,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe"
    },
    {
      "id": 8,
      "codigo": "ANE-2275",
      "nome": "Hugo Anexo",
      "status": "cancelado",
      "valor": 82.75,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3342763abe"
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

