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
      "codigo": "COL-5552",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 375.52,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-4818",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 178.18,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-9000",
      "nome": "Carla Colaborador",
      "status": "ativo",
      "valor": 400.0,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 4,
      "codigo": "COL-4085",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 360.85,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-7364",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 143.64,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-7748",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 217.48,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-1696",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 176.96,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-8628",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 446.28,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-6287",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 152.87,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75",
      "referencia": "REF-14287",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-4035",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 390.35,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75",
      "referencia": "REF-88035",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-3464",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 304.64,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75",
      "referencia": "REF-29464",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-4567",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 245.67,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75",
      "referencia": "REF-23567",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-2632",
      "nome": "Elena Solicitacao",
      "status": "ativo",
      "valor": 376.32,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75",
      "referencia": "REF-86632",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-4306",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 233.06,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75",
      "referencia": "REF-72306",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-1682",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 346.82,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75",
      "referencia": "REF-33682",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-5907",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 289.07,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75",
      "referencia": "REF-27907",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-5389",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 423.89,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75"
    },
    {
      "id": 2,
      "codigo": "APR-4440",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 384.4,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75"
    },
    {
      "id": 3,
      "codigo": "APR-2203",
      "nome": "Carla Aprovacao",
      "status": "cancelado",
      "valor": 162.03,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75"
    },
    {
      "id": 4,
      "codigo": "APR-9373",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 433.73,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75"
    },
    {
      "id": 5,
      "codigo": "APR-4279",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 432.79,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75"
    },
    {
      "id": 6,
      "codigo": "APR-6466",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 94.66,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75"
    },
    {
      "id": 7,
      "codigo": "APR-1852",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 328.52,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75"
    },
    {
      "id": 8,
      "codigo": "APR-1472",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 184.72,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-3936",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 39.36,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75"
    },
    {
      "id": 2,
      "codigo": "ANE-5778",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 337.78,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75"
    },
    {
      "id": 3,
      "codigo": "ANE-8121",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 51.21,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75"
    },
    {
      "id": 4,
      "codigo": "ANE-7167",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 91.67,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75"
    },
    {
      "id": 5,
      "codigo": "ANE-8921",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 299.21,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75"
    },
    {
      "id": 6,
      "codigo": "ANE-7315",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 83.15,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75"
    },
    {
      "id": 7,
      "codigo": "ANE-5383",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 203.83,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75"
    },
    {
      "id": 8,
      "codigo": "ANE-7094",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 270.94,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d890cffe75"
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

