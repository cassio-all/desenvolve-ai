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
      "codigo": "COL-8582",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 455.82,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-6860",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 98.6,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-6873",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 468.73,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-5879",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 408.79,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-4208",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 72.08,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-2036",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 50.36,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-8663",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 216.63,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-3081",
      "nome": "Hugo Colaborador",
      "status": "pendente",
      "valor": 440.81,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "operador"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-2991",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 469.91,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58",
      "referencia": "REF-45991",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-9114",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 281.14,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58",
      "referencia": "REF-27114",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-1266",
      "nome": "Carla Solicitacao",
      "status": "concluido",
      "valor": 342.66,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58",
      "referencia": "REF-33266",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-5098",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 150.98,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58",
      "referencia": "REF-64098",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-7757",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 487.57,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58",
      "referencia": "REF-47757",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-2937",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 259.37,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58",
      "referencia": "REF-24937",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-6557",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 355.57,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58",
      "referencia": "REF-84557",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-3474",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 74.74,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58",
      "referencia": "REF-06474",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-3885",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 308.85,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58"
    },
    {
      "id": 2,
      "codigo": "APR-8086",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 20.86,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58"
    },
    {
      "id": 3,
      "codigo": "APR-9530",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 95.3,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58"
    },
    {
      "id": 4,
      "codigo": "APR-5177",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 181.77,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58"
    },
    {
      "id": 5,
      "codigo": "APR-6637",
      "nome": "Elena Aprovacao",
      "status": "pendente",
      "valor": 326.37,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58"
    },
    {
      "id": 6,
      "codigo": "APR-7692",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 326.92,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58"
    },
    {
      "id": 7,
      "codigo": "APR-1863",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 198.63,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58"
    },
    {
      "id": 8,
      "codigo": "APR-3971",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 419.71,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-6320",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 423.2,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58"
    },
    {
      "id": 2,
      "codigo": "ANE-6736",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 407.36,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58"
    },
    {
      "id": 3,
      "codigo": "ANE-1742",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 207.42,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58"
    },
    {
      "id": 4,
      "codigo": "ANE-9711",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 197.11,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58"
    },
    {
      "id": 5,
      "codigo": "ANE-9408",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 384.08,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58"
    },
    {
      "id": 6,
      "codigo": "ANE-6292",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 12.92,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58"
    },
    {
      "id": 7,
      "codigo": "ANE-8371",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 193.71,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58"
    },
    {
      "id": 8,
      "codigo": "ANE-2834",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 268.34,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7fe1ef7c58"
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

