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
      "codigo": "COL-9266",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 252.66,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-4456",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 114.56,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-5558",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 485.58,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-3272",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 72.72,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-4296",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 252.96,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-2225",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 362.25,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-2640",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 76.4,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-3283",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 92.83,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-1793",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 507.93,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859",
      "referencia": "REF-99793",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-3484",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 14.84,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859",
      "referencia": "REF-50484",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-6980",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 309.8,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859",
      "referencia": "REF-29980",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-1675",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 116.75,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859",
      "referencia": "REF-60675",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-1283",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 502.83,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859",
      "referencia": "REF-49283",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-9902",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 379.02,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859",
      "referencia": "REF-36902",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-9934",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 369.34,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859",
      "referencia": "REF-35934",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-6234",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 362.34,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859",
      "referencia": "REF-85234",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-9812",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 498.12,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859"
    },
    {
      "id": 2,
      "codigo": "APR-2019",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 260.19,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859"
    },
    {
      "id": 3,
      "codigo": "APR-3004",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 70.04,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859"
    },
    {
      "id": 4,
      "codigo": "APR-3000",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 400.0,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859"
    },
    {
      "id": 5,
      "codigo": "APR-5668",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 396.68,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859"
    },
    {
      "id": 6,
      "codigo": "APR-6102",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 351.02,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859"
    },
    {
      "id": 7,
      "codigo": "APR-8703",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 267.03,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859"
    },
    {
      "id": 8,
      "codigo": "APR-7220",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 82.2,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-6176",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 351.76,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859"
    },
    {
      "id": 2,
      "codigo": "ANE-7690",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 166.9,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859"
    },
    {
      "id": 3,
      "codigo": "ANE-1802",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 178.02,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859"
    },
    {
      "id": 4,
      "codigo": "ANE-1500",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 305.0,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859"
    },
    {
      "id": 5,
      "codigo": "ANE-7151",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 181.51,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859"
    },
    {
      "id": 6,
      "codigo": "ANE-7751",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 187.51,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859"
    },
    {
      "id": 7,
      "codigo": "ANE-6352",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 493.52,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859"
    },
    {
      "id": 8,
      "codigo": "ANE-8456",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 434.56,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ad08f36859"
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

