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
      "codigo": "COL-5718",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 177.18,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-4412",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 104.12,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-8710",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 117.1,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-2341",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 273.41,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-8363",
      "nome": "Elena Colaborador",
      "status": "cancelado",
      "valor": 333.63,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "COL-1698",
      "nome": "Fábio Colaborador",
      "status": "concluido",
      "valor": 76.98,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "COL-2155",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 281.55,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-5019",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 480.19,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-2313",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 243.13,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970",
      "referencia": "REF-23313",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-7776",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 447.76,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970",
      "referencia": "REF-93776",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-5718",
      "nome": "Carla Solicitacao",
      "status": "concluido",
      "valor": 307.18,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970",
      "referencia": "REF-29718",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-6126",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 341.26,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970",
      "referencia": "REF-83126",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-6846",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 58.46,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970",
      "referencia": "REF-04846",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-4984",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 19.84,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970",
      "referencia": "REF-50984",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-1708",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 297.08,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970",
      "referencia": "REF-78708",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-6368",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 173.68,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970",
      "referencia": "REF-16368",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-6954",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 19.54,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970"
    },
    {
      "id": 2,
      "codigo": "APR-8429",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 84.29,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970"
    },
    {
      "id": 3,
      "codigo": "APR-8885",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 108.85,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970"
    },
    {
      "id": 4,
      "codigo": "APR-8990",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 329.9,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970"
    },
    {
      "id": 5,
      "codigo": "APR-8471",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 294.71,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970"
    },
    {
      "id": 6,
      "codigo": "APR-8495",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 164.95,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970"
    },
    {
      "id": 7,
      "codigo": "APR-5642",
      "nome": "Gisele Aprovacao",
      "status": "concluido",
      "valor": 66.42,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970"
    },
    {
      "id": 8,
      "codigo": "APR-3609",
      "nome": "Hugo Aprovacao",
      "status": "pendente",
      "valor": 166.09,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-2932",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 449.32,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970"
    },
    {
      "id": 2,
      "codigo": "ANE-1988",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 409.88,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970"
    },
    {
      "id": 3,
      "codigo": "ANE-1570",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 235.7,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970"
    },
    {
      "id": 4,
      "codigo": "ANE-7946",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 49.46,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970"
    },
    {
      "id": 5,
      "codigo": "ANE-5080",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 120.8,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970"
    },
    {
      "id": 6,
      "codigo": "ANE-1073",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 210.73,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970"
    },
    {
      "id": 7,
      "codigo": "ANE-4026",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 330.26,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970"
    },
    {
      "id": 8,
      "codigo": "ANE-8938",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 419.38,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-60d0d66970"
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

