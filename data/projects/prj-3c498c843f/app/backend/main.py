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
      "codigo": "COL-5781",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 57.81,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-9958",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 39.58,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-5289",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 212.89,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-7126",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 301.26,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-5379",
      "nome": "Elena Colaborador",
      "status": "cancelado",
      "valor": 293.79,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "COL-8621",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 36.21,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-5434",
      "nome": "Gisele Colaborador",
      "status": "concluido",
      "valor": 264.34,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "COL-2925",
      "nome": "Hugo Colaborador",
      "status": "pendente",
      "valor": 229.25,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "operador"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-7797",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 57.97,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f",
      "referencia": "REF-04797",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-6542",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 25.42,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f",
      "referencia": "REF-01542",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-1264",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 102.64,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f",
      "referencia": "REF-59264",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-2368",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 463.68,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f",
      "referencia": "REF-95368",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-6543",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 175.43,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f",
      "referencia": "REF-16543",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-9467",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 34.67,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f",
      "referencia": "REF-52467",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-3370",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 113.7,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f",
      "referencia": "REF-60370",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-5364",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 273.64,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f",
      "referencia": "REF-76364",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-5755",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 287.55,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f"
    },
    {
      "id": 2,
      "codigo": "APR-6165",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 481.65,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f"
    },
    {
      "id": 3,
      "codigo": "APR-9357",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 73.57,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f"
    },
    {
      "id": 4,
      "codigo": "APR-8079",
      "nome": "Diego Aprovacao",
      "status": "cancelado",
      "valor": 230.79,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f"
    },
    {
      "id": 5,
      "codigo": "APR-9309",
      "nome": "Elena Aprovacao",
      "status": "pendente",
      "valor": 373.09,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f"
    },
    {
      "id": 6,
      "codigo": "APR-8729",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 267.29,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f"
    },
    {
      "id": 7,
      "codigo": "APR-6698",
      "nome": "Gisele Aprovacao",
      "status": "concluido",
      "valor": 26.98,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f"
    },
    {
      "id": 8,
      "codigo": "APR-8115",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 61.15,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-1946",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 229.46,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f"
    },
    {
      "id": 2,
      "codigo": "ANE-8815",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 88.15,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f"
    },
    {
      "id": 3,
      "codigo": "ANE-9013",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 10.13,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f"
    },
    {
      "id": 4,
      "codigo": "ANE-5585",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 475.85,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f"
    },
    {
      "id": 5,
      "codigo": "ANE-1919",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 379.19,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f"
    },
    {
      "id": 6,
      "codigo": "ANE-2405",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 234.05,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f"
    },
    {
      "id": 7,
      "codigo": "ANE-4381",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 113.81,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f"
    },
    {
      "id": 8,
      "codigo": "ANE-4984",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 229.84,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3c498c843f"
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

