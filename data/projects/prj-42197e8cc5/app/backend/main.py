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
      "codigo": "COL-6994",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 369.94,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-8488",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 494.88,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-9162",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 311.62,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-5230",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 402.3,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-7618",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 436.18,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-3882",
      "nome": "Fábio Colaborador",
      "status": "concluido",
      "valor": 78.82,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "COL-1311",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 473.11,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-1527",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 445.27,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-8308",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 63.08,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5",
      "referencia": "REF-05308",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-4531",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 305.31,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5",
      "referencia": "REF-79531",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-9173",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 31.73,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5",
      "referencia": "REF-52173",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-4079",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 410.79,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5",
      "referencia": "REF-40079",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-6982",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 329.82,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5",
      "referencia": "REF-81982",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-7015",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 480.15,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5",
      "referencia": "REF-97015",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-4785",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 27.85,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5",
      "referencia": "REF-51785",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-9884",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 248.84,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5",
      "referencia": "REF-23884",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-3362",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 323.62,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5"
    },
    {
      "id": 2,
      "codigo": "APR-1314",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 473.14,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5"
    },
    {
      "id": 3,
      "codigo": "APR-7408",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 124.08,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5"
    },
    {
      "id": 4,
      "codigo": "APR-1837",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 308.37,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5"
    },
    {
      "id": 5,
      "codigo": "APR-3392",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 283.92,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5"
    },
    {
      "id": 6,
      "codigo": "APR-6027",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 170.27,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5"
    },
    {
      "id": 7,
      "codigo": "APR-7594",
      "nome": "Gisele Aprovacao",
      "status": "concluido",
      "valor": 265.94,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5"
    },
    {
      "id": 8,
      "codigo": "APR-3920",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 259.2,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-4065",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 20.65,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5"
    },
    {
      "id": 2,
      "codigo": "ANE-6759",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 277.59,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5"
    },
    {
      "id": 3,
      "codigo": "ANE-6075",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 200.75,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5"
    },
    {
      "id": 4,
      "codigo": "ANE-1499",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 14.99,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5"
    },
    {
      "id": 5,
      "codigo": "ANE-7550",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 155.5,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5"
    },
    {
      "id": 6,
      "codigo": "ANE-4389",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 323.89,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5"
    },
    {
      "id": 7,
      "codigo": "ANE-5470",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 214.7,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5"
    },
    {
      "id": 8,
      "codigo": "ANE-6888",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 248.88,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-42197e8cc5"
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

