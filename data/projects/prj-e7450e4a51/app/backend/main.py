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
      "codigo": "COL-2961",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 389.61,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-3059",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 490.59,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-4975",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 299.75,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-5315",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 213.15,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-8208",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 22.08,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-9899",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 98.99,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-3535",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 235.35,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-2069",
      "nome": "Hugo Colaborador",
      "status": "pendente",
      "valor": 380.69,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "operador"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-4367",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 133.67,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51",
      "referencia": "REF-62367",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-2684",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 216.84,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51",
      "referencia": "REF-20684",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-3456",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 64.56,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51",
      "referencia": "REF-55456",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-7264",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 202.64,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51",
      "referencia": "REF-69264",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-2937",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 99.37,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51",
      "referencia": "REF-58937",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-4624",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 426.24,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51",
      "referencia": "REF-91624",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-1514",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 445.14,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51",
      "referencia": "REF-43514",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-6646",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 16.46,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51",
      "referencia": "REF-50646",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-8673",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 436.73,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51"
    },
    {
      "id": 2,
      "codigo": "APR-4290",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 202.9,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51"
    },
    {
      "id": 3,
      "codigo": "APR-1398",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 23.98,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51"
    },
    {
      "id": 4,
      "codigo": "APR-6220",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 362.2,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51"
    },
    {
      "id": 5,
      "codigo": "APR-4133",
      "nome": "Elena Aprovacao",
      "status": "pendente",
      "valor": 221.33,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51"
    },
    {
      "id": 6,
      "codigo": "APR-7858",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 288.58,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51"
    },
    {
      "id": 7,
      "codigo": "APR-8889",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 458.89,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51"
    },
    {
      "id": 8,
      "codigo": "APR-6556",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 255.56,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-2646",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 266.46,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51"
    },
    {
      "id": 2,
      "codigo": "ANE-4005",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 180.05,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51"
    },
    {
      "id": 3,
      "codigo": "ANE-7582",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 125.82,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51"
    },
    {
      "id": 4,
      "codigo": "ANE-7807",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 208.07,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51"
    },
    {
      "id": 5,
      "codigo": "ANE-2127",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 451.27,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51"
    },
    {
      "id": 6,
      "codigo": "ANE-1472",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 364.72,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51"
    },
    {
      "id": 7,
      "codigo": "ANE-2457",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 354.57,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51"
    },
    {
      "id": 8,
      "codigo": "ANE-5498",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 504.98,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7450e4a51"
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

