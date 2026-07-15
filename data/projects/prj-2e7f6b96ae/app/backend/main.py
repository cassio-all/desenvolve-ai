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
      "codigo": "COL-2562",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 25.62,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-9804",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 268.04,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-5584",
      "nome": "Carla Colaborador",
      "status": "ativo",
      "valor": 425.84,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 4,
      "codigo": "COL-1764",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 377.64,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-3866",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 228.66,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-3919",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 389.19,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-5954",
      "nome": "Gisele Colaborador",
      "status": "concluido",
      "valor": 359.54,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "COL-5992",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 419.92,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-1970",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 19.7,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae",
      "referencia": "REF-00970",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-8855",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 98.55,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae",
      "referencia": "REF-08855",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-3360",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 113.6,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae",
      "referencia": "REF-10360",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-9783",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 347.83,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae",
      "referencia": "REF-83783",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-1935",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 279.35,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae",
      "referencia": "REF-26935",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-9310",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 353.1,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae",
      "referencia": "REF-84310",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-9985",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 169.85,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae",
      "referencia": "REF-65985",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-3666",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 286.66,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae",
      "referencia": "REF-77666",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-5706",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 397.06,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae"
    },
    {
      "id": 2,
      "codigo": "APR-6216",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 462.16,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae"
    },
    {
      "id": 3,
      "codigo": "APR-2487",
      "nome": "Carla Aprovacao",
      "status": "cancelado",
      "valor": 104.87,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae"
    },
    {
      "id": 4,
      "codigo": "APR-9364",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 83.64,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae"
    },
    {
      "id": 5,
      "codigo": "APR-1717",
      "nome": "Elena Aprovacao",
      "status": "pendente",
      "valor": 137.17,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae"
    },
    {
      "id": 6,
      "codigo": "APR-9231",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 452.31,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae"
    },
    {
      "id": 7,
      "codigo": "APR-4151",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 191.51,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae"
    },
    {
      "id": 8,
      "codigo": "APR-2292",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 222.92,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-6813",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 448.13,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae"
    },
    {
      "id": 2,
      "codigo": "ANE-3068",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 310.68,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae"
    },
    {
      "id": 3,
      "codigo": "ANE-6375",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 443.75,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae"
    },
    {
      "id": 4,
      "codigo": "ANE-2002",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 120.02,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae"
    },
    {
      "id": 5,
      "codigo": "ANE-8264",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 502.64,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae"
    },
    {
      "id": 6,
      "codigo": "ANE-4228",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 402.28,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae"
    },
    {
      "id": 7,
      "codigo": "ANE-2787",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 277.87,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae"
    },
    {
      "id": 8,
      "codigo": "ANE-8716",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 97.16,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2e7f6b96ae"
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

