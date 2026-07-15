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
      "codigo": "COL-9121",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 241.21,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-2831",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 248.31,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-2020",
      "nome": "Carla Colaborador",
      "status": "ativo",
      "valor": 20.2,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 4,
      "codigo": "COL-9985",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 389.85,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-1508",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 505.08,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-5105",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 311.05,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-7235",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 212.35,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-5357",
      "nome": "Hugo Colaborador",
      "status": "pendente",
      "valor": 423.57,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "operador"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-1434",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 434.34,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64",
      "referencia": "REF-42434",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-8067",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 150.67,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64",
      "referencia": "REF-64067",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-9337",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 63.37,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64",
      "referencia": "REF-05337",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-7923",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 329.23,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64",
      "referencia": "REF-31923",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-3547",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 395.47,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64",
      "referencia": "REF-88547",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-7325",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 23.25,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64",
      "referencia": "REF-01325",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-2224",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 262.24,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64",
      "referencia": "REF-75224",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-9623",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 206.23,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64",
      "referencia": "REF-69623",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-4400",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 224.0,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64"
    },
    {
      "id": 2,
      "codigo": "APR-6841",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 68.41,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64"
    },
    {
      "id": 3,
      "codigo": "APR-6952",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 259.52,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64"
    },
    {
      "id": 4,
      "codigo": "APR-5525",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 285.25,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64"
    },
    {
      "id": 5,
      "codigo": "APR-6828",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 438.28,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64"
    },
    {
      "id": 6,
      "codigo": "APR-8379",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 373.79,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64"
    },
    {
      "id": 7,
      "codigo": "APR-8884",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 178.84,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64"
    },
    {
      "id": 8,
      "codigo": "APR-6304",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 133.04,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-5325",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 133.25,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64"
    },
    {
      "id": 2,
      "codigo": "ANE-9461",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 104.61,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64"
    },
    {
      "id": 3,
      "codigo": "ANE-7524",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 365.24,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64"
    },
    {
      "id": 4,
      "codigo": "ANE-7541",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 115.41,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64"
    },
    {
      "id": 5,
      "codigo": "ANE-9212",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 82.12,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64"
    },
    {
      "id": 6,
      "codigo": "ANE-6098",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 90.98,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64"
    },
    {
      "id": 7,
      "codigo": "ANE-1985",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 149.85,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64"
    },
    {
      "id": 8,
      "codigo": "ANE-6876",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 298.76,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7ad598c64"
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

