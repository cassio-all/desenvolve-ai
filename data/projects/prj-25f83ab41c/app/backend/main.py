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
      "codigo": "COL-4264",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 272.64,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-8310",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 163.1,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-2285",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 212.85,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-2145",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 171.45,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-7012",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 40.12,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-9492",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 394.92,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-6036",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 10.36,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-3422",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 304.22,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-2335",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 53.35,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c",
      "referencia": "REF-04335",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-6554",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 505.54,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c",
      "referencia": "REF-49554",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-1570",
      "nome": "Carla Solicitacao",
      "status": "concluido",
      "valor": 385.7,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c",
      "referencia": "REF-87570",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-2258",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 32.58,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c",
      "referencia": "REF-02258",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-6569",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 385.69,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c",
      "referencia": "REF-87569",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-3287",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 12.87,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c",
      "referencia": "REF-00287",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-9038",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 310.38,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c",
      "referencia": "REF-80038",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-9662",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 386.62,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c",
      "referencia": "REF-37662",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-1553",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 125.53,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c"
    },
    {
      "id": 2,
      "codigo": "APR-7071",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 110.71,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c"
    },
    {
      "id": 3,
      "codigo": "APR-6517",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 505.17,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c"
    },
    {
      "id": 4,
      "codigo": "APR-6093",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 350.93,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c"
    },
    {
      "id": 5,
      "codigo": "APR-9548",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 15.48,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c"
    },
    {
      "id": 6,
      "codigo": "APR-2948",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 319.48,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c"
    },
    {
      "id": 7,
      "codigo": "APR-5266",
      "nome": "Gisele Aprovacao",
      "status": "concluido",
      "valor": 322.66,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c"
    },
    {
      "id": 8,
      "codigo": "APR-2733",
      "nome": "Hugo Aprovacao",
      "status": "pendente",
      "valor": 117.33,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-7668",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 26.68,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c"
    },
    {
      "id": 2,
      "codigo": "ANE-7995",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 59.95,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c"
    },
    {
      "id": 3,
      "codigo": "ANE-5703",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 217.03,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c"
    },
    {
      "id": 4,
      "codigo": "ANE-3251",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 262.51,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c"
    },
    {
      "id": 5,
      "codigo": "ANE-1162",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 321.62,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c"
    },
    {
      "id": 6,
      "codigo": "ANE-4579",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 165.79,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c"
    },
    {
      "id": 7,
      "codigo": "ANE-5377",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 313.77,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c"
    },
    {
      "id": 8,
      "codigo": "ANE-6916",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 279.16,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-25f83ab41c"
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

