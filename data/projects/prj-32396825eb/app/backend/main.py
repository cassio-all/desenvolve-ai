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
      "codigo": "COL-9995",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 189.95,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-9897",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 98.97,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-4269",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 462.69,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-6292",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 152.92,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-5700",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 417.0,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-3649",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 506.49,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-1540",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 25.4,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-3514",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 345.14,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-9075",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 190.75,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb",
      "referencia": "REF-68075",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-3310",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 313.1,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb",
      "referencia": "REF-30310",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-3637",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 446.37,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb",
      "referencia": "REF-93637",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-9724",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 397.24,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb",
      "referencia": "REF-88724",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-4255",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 252.55,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb",
      "referencia": "REF-74255",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-2362",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 353.62,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb",
      "referencia": "REF-34362",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-9812",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 28.12,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb",
      "referencia": "REF-51812",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-5728",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 187.28,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb",
      "referencia": "REF-17728",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-7570",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 295.7,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb"
    },
    {
      "id": 2,
      "codigo": "APR-5456",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 314.56,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb"
    },
    {
      "id": 3,
      "codigo": "APR-9357",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 33.57,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb"
    },
    {
      "id": 4,
      "codigo": "APR-6716",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 297.16,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb"
    },
    {
      "id": 5,
      "codigo": "APR-5666",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 216.66,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb"
    },
    {
      "id": 6,
      "codigo": "APR-6275",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 32.75,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb"
    },
    {
      "id": 7,
      "codigo": "APR-3130",
      "nome": "Gisele Aprovacao",
      "status": "concluido",
      "valor": 431.3,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb"
    },
    {
      "id": 8,
      "codigo": "APR-3598",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 175.98,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-6261",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 232.61,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb"
    },
    {
      "id": 2,
      "codigo": "ANE-2341",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 133.41,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb"
    },
    {
      "id": 3,
      "codigo": "ANE-8602",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 96.02,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb"
    },
    {
      "id": 4,
      "codigo": "ANE-3491",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 114.91,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb"
    },
    {
      "id": 5,
      "codigo": "ANE-1543",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 295.43,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb"
    },
    {
      "id": 6,
      "codigo": "ANE-7339",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 173.39,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb"
    },
    {
      "id": 7,
      "codigo": "ANE-8834",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 508.34,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb"
    },
    {
      "id": 8,
      "codigo": "ANE-7615",
      "nome": "Hugo Anexo",
      "status": "cancelado",
      "valor": 66.15,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32396825eb"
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

