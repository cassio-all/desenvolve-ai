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
      "codigo": "COL-9660",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 186.6,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-5368",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 113.68,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-1802",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 308.02,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-7487",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 344.87,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-9638",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 276.38,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-5462",
      "nome": "Fábio Colaborador",
      "status": "concluido",
      "valor": 84.62,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "COL-2996",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 129.96,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-7086",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 380.86,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-2240",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 212.4,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4",
      "referencia": "REF-70240",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-5582",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 145.82,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4",
      "referencia": "REF-63582",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-2206",
      "nome": "Carla Solicitacao",
      "status": "concluido",
      "valor": 212.06,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4",
      "referencia": "REF-20206",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-5377",
      "nome": "Diego Solicitacao",
      "status": "pendente",
      "valor": 163.77,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4",
      "referencia": "REF-15377",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-3519",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 475.19,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4",
      "referencia": "REF-46519",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-5790",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 137.9,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4",
      "referencia": "REF-62790",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-8556",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 335.56,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4",
      "referencia": "REF-32556",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-1758",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 157.58,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4",
      "referencia": "REF-64758",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-2915",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 39.15,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4"
    },
    {
      "id": 2,
      "codigo": "APR-8285",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 502.85,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4"
    },
    {
      "id": 3,
      "codigo": "APR-3056",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 20.56,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4"
    },
    {
      "id": 4,
      "codigo": "APR-9024",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 50.24,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4"
    },
    {
      "id": 5,
      "codigo": "APR-1275",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 312.75,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4"
    },
    {
      "id": 6,
      "codigo": "APR-7931",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 369.31,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4"
    },
    {
      "id": 7,
      "codigo": "APR-5071",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 270.71,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4"
    },
    {
      "id": 8,
      "codigo": "APR-4461",
      "nome": "Hugo Aprovacao",
      "status": "pendente",
      "valor": 44.61,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-7996",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 79.96,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4"
    },
    {
      "id": 2,
      "codigo": "ANE-7150",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 171.5,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4"
    },
    {
      "id": 3,
      "codigo": "ANE-6116",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 431.16,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4"
    },
    {
      "id": 4,
      "codigo": "ANE-8727",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 407.27,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4"
    },
    {
      "id": 5,
      "codigo": "ANE-4007",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 310.07,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4"
    },
    {
      "id": 6,
      "codigo": "ANE-9567",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 165.67,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4"
    },
    {
      "id": 7,
      "codigo": "ANE-8621",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 46.21,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4"
    },
    {
      "id": 8,
      "codigo": "ANE-4965",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 319.65,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4161da6fc4"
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

