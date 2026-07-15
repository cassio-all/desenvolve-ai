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
      "codigo": "COL-5866",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 488.66,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-4569",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 125.69,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-1879",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 78.79,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-8472",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 94.72,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-8426",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 344.26,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-2607",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 316.07,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-6285",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 102.85,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-5655",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 456.55,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-9321",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 163.21,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886",
      "referencia": "REF-65321",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-6694",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 66.94,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886",
      "referencia": "REF-05694",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-3958",
      "nome": "Carla Solicitacao",
      "status": "concluido",
      "valor": 19.58,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886",
      "referencia": "REF-00958",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-1666",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 456.66,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886",
      "referencia": "REF-94666",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-4558",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 305.58,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886",
      "referencia": "REF-79558",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-5490",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 14.9,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886",
      "referencia": "REF-00490",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-7781",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 297.81,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886",
      "referencia": "REF-28781",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-4190",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 281.9,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886",
      "referencia": "REF-77190",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-1554",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 265.54,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886"
    },
    {
      "id": 2,
      "codigo": "APR-5831",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 478.31,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886"
    },
    {
      "id": 3,
      "codigo": "APR-5247",
      "nome": "Carla Aprovacao",
      "status": "cancelado",
      "valor": 472.47,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886"
    },
    {
      "id": 4,
      "codigo": "APR-6793",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 507.93,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886"
    },
    {
      "id": 5,
      "codigo": "APR-5760",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 267.6,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886"
    },
    {
      "id": 6,
      "codigo": "APR-4522",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 85.22,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886"
    },
    {
      "id": 7,
      "codigo": "APR-8051",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 110.51,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886"
    },
    {
      "id": 8,
      "codigo": "APR-8202",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 182.02,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-6423",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 224.23,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886"
    },
    {
      "id": 2,
      "codigo": "ANE-6935",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 479.35,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886"
    },
    {
      "id": 3,
      "codigo": "ANE-4732",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 137.32,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886"
    },
    {
      "id": 4,
      "codigo": "ANE-4120",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 251.2,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886"
    },
    {
      "id": 5,
      "codigo": "ANE-9080",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 490.8,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886"
    },
    {
      "id": 6,
      "codigo": "ANE-9010",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 210.1,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886"
    },
    {
      "id": 7,
      "codigo": "ANE-4340",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 253.4,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886"
    },
    {
      "id": 8,
      "codigo": "ANE-8150",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 381.5,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a703553886"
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

