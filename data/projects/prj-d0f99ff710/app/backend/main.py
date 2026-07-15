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
      "codigo": "COL-6738",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 417.38,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-3792",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 117.92,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-7836",
      "nome": "Carla Colaborador",
      "status": "ativo",
      "valor": 428.36,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 4,
      "codigo": "COL-9975",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 389.75,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-3673",
      "nome": "Elena Colaborador",
      "status": "pendente",
      "valor": 156.73,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "COL-2401",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 414.01,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-2369",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 53.69,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-2374",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 333.74,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-3451",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 384.51,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710",
      "referencia": "REF-37451",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-6652",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 66.52,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710",
      "referencia": "REF-05652",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-8707",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 417.07,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710",
      "referencia": "REF-90707",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-6471",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 444.71,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710",
      "referencia": "REF-93471",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-1282",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 62.82,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710",
      "referencia": "REF-05282",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-9385",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 413.85,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710",
      "referencia": "REF-90385",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-1720",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 77.2,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710",
      "referencia": "REF-06720",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-4579",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 395.79,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710",
      "referencia": "REF-88579",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-8526",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 55.26,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710"
    },
    {
      "id": 2,
      "codigo": "APR-5773",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 57.73,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710"
    },
    {
      "id": 3,
      "codigo": "APR-4399",
      "nome": "Carla Aprovacao",
      "status": "cancelado",
      "valor": 253.99,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710"
    },
    {
      "id": 4,
      "codigo": "APR-5422",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 224.22,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710"
    },
    {
      "id": 5,
      "codigo": "APR-4208",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 372.08,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710"
    },
    {
      "id": 6,
      "codigo": "APR-6977",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 159.77,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710"
    },
    {
      "id": 7,
      "codigo": "APR-4615",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 346.15,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710"
    },
    {
      "id": 8,
      "codigo": "APR-7623",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 16.23,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-9751",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 117.51,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710"
    },
    {
      "id": 2,
      "codigo": "ANE-1901",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 69.01,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710"
    },
    {
      "id": 3,
      "codigo": "ANE-5482",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 254.82,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710"
    },
    {
      "id": 4,
      "codigo": "ANE-7616",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 266.16,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710"
    },
    {
      "id": 5,
      "codigo": "ANE-3684",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 406.84,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710"
    },
    {
      "id": 6,
      "codigo": "ANE-5517",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 505.17,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710"
    },
    {
      "id": 7,
      "codigo": "ANE-1796",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 167.96,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710"
    },
    {
      "id": 8,
      "codigo": "ANE-7310",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 483.1,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d0f99ff710"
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

