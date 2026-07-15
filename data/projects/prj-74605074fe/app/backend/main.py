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
      "codigo": "COL-4240",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 22.4,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-2516",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 455.16,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-9353",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 153.53,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-8474",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 374.74,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-5470",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 364.7,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-8037",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 280.37,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-9220",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 162.2,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-9112",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 431.12,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-3544",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 345.44,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe",
      "referencia": "REF-83544",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-4235",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 42.35,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe",
      "referencia": "REF-53235",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-1613",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 406.13,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe",
      "referencia": "REF-89613",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-7770",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 497.7,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe",
      "referencia": "REF-98770",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-1989",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 419.89,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe",
      "referencia": "REF-90989",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-4839",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 238.39,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe",
      "referencia": "REF-22839",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-3572",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 465.72,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe",
      "referencia": "REF-95572",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-6122",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 41.22,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe",
      "referencia": "REF-53122",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-8572",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 435.72,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe"
    },
    {
      "id": 2,
      "codigo": "APR-7318",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 353.18,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe"
    },
    {
      "id": 3,
      "codigo": "APR-7740",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 497.4,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe"
    },
    {
      "id": 4,
      "codigo": "APR-9975",
      "nome": "Diego Aprovacao",
      "status": "cancelado",
      "valor": 409.75,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe"
    },
    {
      "id": 5,
      "codigo": "APR-2040",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 40.4,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe"
    },
    {
      "id": 6,
      "codigo": "APR-3772",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 157.72,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe"
    },
    {
      "id": 7,
      "codigo": "APR-2107",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 371.07,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe"
    },
    {
      "id": 8,
      "codigo": "APR-6316",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 233.16,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-1848",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 38.48,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe"
    },
    {
      "id": 2,
      "codigo": "ANE-7545",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 465.45,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe"
    },
    {
      "id": 3,
      "codigo": "ANE-2696",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 406.96,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe"
    },
    {
      "id": 4,
      "codigo": "ANE-9736",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 97.36,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe"
    },
    {
      "id": 5,
      "codigo": "ANE-5857",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 328.57,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe"
    },
    {
      "id": 6,
      "codigo": "ANE-5398",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 133.98,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe"
    },
    {
      "id": 7,
      "codigo": "ANE-3010",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 100.1,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe"
    },
    {
      "id": 8,
      "codigo": "ANE-7924",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 259.24,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-74605074fe"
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

