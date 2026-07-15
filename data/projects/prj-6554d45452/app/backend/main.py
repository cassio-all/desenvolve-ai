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
      "codigo": "COL-6263",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 182.63,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-1537",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 225.37,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-3962",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 249.62,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-1417",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 434.17,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-4443",
      "nome": "Elena Colaborador",
      "status": "cancelado",
      "valor": 244.43,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "COL-6323",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 273.23,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-3187",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 431.87,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-1556",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 85.56,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-6357",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 443.57,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452",
      "referencia": "REF-43357",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-5602",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 116.02,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452",
      "referencia": "REF-60602",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-5440",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 154.4,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452",
      "referencia": "REF-14440",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-1396",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 193.96,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452",
      "referencia": "REF-18396",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-2442",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 444.42,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452",
      "referencia": "REF-43442",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-3321",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 53.21,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452",
      "referencia": "REF-54321",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-8211",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 92.11,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452",
      "referencia": "REF-08211",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-7427",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 64.27,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452",
      "referencia": "REF-55427",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-7123",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 51.23,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452"
    },
    {
      "id": 2,
      "codigo": "APR-3060",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 320.6,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452"
    },
    {
      "id": 3,
      "codigo": "APR-5767",
      "nome": "Carla Aprovacao",
      "status": "cancelado",
      "valor": 87.67,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452"
    },
    {
      "id": 4,
      "codigo": "APR-5736",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 437.36,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452"
    },
    {
      "id": 5,
      "codigo": "APR-3990",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 459.9,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452"
    },
    {
      "id": 6,
      "codigo": "APR-9858",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 158.58,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452"
    },
    {
      "id": 7,
      "codigo": "APR-3052",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 310.52,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452"
    },
    {
      "id": 8,
      "codigo": "APR-7655",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 436.55,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-5277",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 42.77,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452"
    },
    {
      "id": 2,
      "codigo": "ANE-4671",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 346.71,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452"
    },
    {
      "id": 3,
      "codigo": "ANE-1053",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 400.53,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452"
    },
    {
      "id": 4,
      "codigo": "ANE-4865",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 188.65,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452"
    },
    {
      "id": 5,
      "codigo": "ANE-1551",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 295.51,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452"
    },
    {
      "id": 6,
      "codigo": "ANE-3171",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 191.71,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452"
    },
    {
      "id": 7,
      "codigo": "ANE-4332",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 303.32,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452"
    },
    {
      "id": 8,
      "codigo": "ANE-2827",
      "nome": "Hugo Anexo",
      "status": "cancelado",
      "valor": 48.27,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6554d45452"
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

