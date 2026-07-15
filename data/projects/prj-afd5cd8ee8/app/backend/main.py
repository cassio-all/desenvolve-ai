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
      "codigo": "COL-9771",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 117.71,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-5377",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 223.77,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-8093",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 190.93,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-2616",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 106.16,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-8908",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 489.08,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-2322",
      "nome": "Fábio Colaborador",
      "status": "concluido",
      "valor": 313.22,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "COL-5493",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 344.93,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-9609",
      "nome": "Hugo Colaborador",
      "status": "pendente",
      "valor": 106.09,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "operador"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-9684",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 16.84,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8",
      "referencia": "REF-50684",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-7574",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 295.74,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8",
      "referencia": "REF-28574",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-3113",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 291.13,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8",
      "referencia": "REF-78113",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-3104",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 241.04,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8",
      "referencia": "REF-73104",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-6725",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 117.25,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8",
      "referencia": "REF-60725",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-4008",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 100.08,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8",
      "referencia": "REF-09008",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-4601",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 336.01,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8",
      "referencia": "REF-82601",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-8870",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 448.7,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8",
      "referencia": "REF-43870",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-7058",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 340.58,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8"
    },
    {
      "id": 2,
      "codigo": "APR-7446",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 134.46,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8"
    },
    {
      "id": 3,
      "codigo": "APR-1720",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 77.2,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8"
    },
    {
      "id": 4,
      "codigo": "APR-4446",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 464.46,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8"
    },
    {
      "id": 5,
      "codigo": "APR-5419",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 484.19,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8"
    },
    {
      "id": 6,
      "codigo": "APR-3779",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 277.79,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8"
    },
    {
      "id": 7,
      "codigo": "APR-5734",
      "nome": "Gisele Aprovacao",
      "status": "concluido",
      "valor": 67.34,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8"
    },
    {
      "id": 8,
      "codigo": "APR-2984",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 59.84,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-5921",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 59.21,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8"
    },
    {
      "id": 2,
      "codigo": "ANE-3021",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 450.21,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8"
    },
    {
      "id": 3,
      "codigo": "ANE-5078",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 460.78,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8"
    },
    {
      "id": 4,
      "codigo": "ANE-7863",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 68.63,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8"
    },
    {
      "id": 5,
      "codigo": "ANE-9833",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 468.33,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8"
    },
    {
      "id": 6,
      "codigo": "ANE-6479",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 124.79,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8"
    },
    {
      "id": 7,
      "codigo": "ANE-8654",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 326.54,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8"
    },
    {
      "id": 8,
      "codigo": "ANE-2860",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 298.6,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-afd5cd8ee8"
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

