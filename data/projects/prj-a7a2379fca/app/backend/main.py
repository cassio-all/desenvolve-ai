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
      "codigo": "COL-5020",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 110.2,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-8475",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 494.75,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-5778",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 497.78,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-7075",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 430.75,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-6566",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 385.66,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-6203",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 242.03,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-8493",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 354.93,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-5254",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 112.54,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-6823",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 308.23,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca",
      "referencia": "REF-29823",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-7241",
      "nome": "Bruno Solicitacao",
      "status": "pendente",
      "valor": 182.41,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca",
      "referencia": "REF-17241",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-8022",
      "nome": "Carla Solicitacao",
      "status": "concluido",
      "valor": 60.22,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca",
      "referencia": "REF-05022",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-9773",
      "nome": "Diego Solicitacao",
      "status": "pendente",
      "valor": 97.73,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca",
      "referencia": "REF-58773",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-3262",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 272.62,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca",
      "referencia": "REF-26262",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-3168",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 131.68,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca",
      "referencia": "REF-12168",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-1432",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 154.32,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca",
      "referencia": "REF-64432",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-7129",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 231.29,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca",
      "referencia": "REF-22129",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-3893",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 498.93,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca"
    },
    {
      "id": 2,
      "codigo": "APR-3878",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 108.78,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca"
    },
    {
      "id": 3,
      "codigo": "APR-5116",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 381.16,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca"
    },
    {
      "id": 4,
      "codigo": "APR-3326",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 303.26,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca"
    },
    {
      "id": 5,
      "codigo": "APR-6358",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 53.58,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca"
    },
    {
      "id": 6,
      "codigo": "APR-8696",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 166.96,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca"
    },
    {
      "id": 7,
      "codigo": "APR-9728",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 417.28,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca"
    },
    {
      "id": 8,
      "codigo": "APR-9782",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 207.82,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-9617",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 76.17,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca"
    },
    {
      "id": 2,
      "codigo": "ANE-5285",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 242.85,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca"
    },
    {
      "id": 3,
      "codigo": "ANE-6810",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 428.1,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca"
    },
    {
      "id": 4,
      "codigo": "ANE-2699",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 56.99,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca"
    },
    {
      "id": 5,
      "codigo": "ANE-8700",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 387.0,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca"
    },
    {
      "id": 6,
      "codigo": "ANE-2249",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 102.49,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca"
    },
    {
      "id": 7,
      "codigo": "ANE-3888",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 338.88,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca"
    },
    {
      "id": 8,
      "codigo": "ANE-1074",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 150.74,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a7a2379fca"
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

