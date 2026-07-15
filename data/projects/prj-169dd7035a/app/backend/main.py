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
      "codigo": "COL-1957",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 309.57,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-5291",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 312.91,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-9642",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 26.42,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-1657",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 266.57,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-9409",
      "nome": "Elena Colaborador",
      "status": "pendente",
      "valor": 244.09,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "COL-6291",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 142.91,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-5110",
      "nome": "Gisele Colaborador",
      "status": "concluido",
      "valor": 61.1,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "COL-7534",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 225.34,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-4808",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 348.08,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a",
      "referencia": "REF-83808",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-7365",
      "nome": "Bruno Solicitacao",
      "status": "pendente",
      "valor": 223.65,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a",
      "referencia": "REF-21365",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-8397",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 303.97,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a",
      "referencia": "REF-29397",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-4900",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 349.0,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a",
      "referencia": "REF-83900",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-5293",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 322.93,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a",
      "referencia": "REF-81293",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-5043",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 420.43,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a",
      "referencia": "REF-91043",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-9934",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 459.34,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a",
      "referencia": "REF-94934",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-4348",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 353.48,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a",
      "referencia": "REF-84348",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-4030",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 20.3,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a"
    },
    {
      "id": 2,
      "codigo": "APR-2671",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 446.71,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a"
    },
    {
      "id": 3,
      "codigo": "APR-2515",
      "nome": "Carla Aprovacao",
      "status": "cancelado",
      "valor": 45.15,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a"
    },
    {
      "id": 4,
      "codigo": "APR-2381",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 263.81,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a"
    },
    {
      "id": 5,
      "codigo": "APR-2387",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 163.87,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a"
    },
    {
      "id": 6,
      "codigo": "APR-4903",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 249.03,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a"
    },
    {
      "id": 7,
      "codigo": "APR-8754",
      "nome": "Gisele Aprovacao",
      "status": "concluido",
      "valor": 157.54,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a"
    },
    {
      "id": 8,
      "codigo": "APR-8814",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 238.14,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-4438",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 384.38,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a"
    },
    {
      "id": 2,
      "codigo": "ANE-1640",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 96.4,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a"
    },
    {
      "id": 3,
      "codigo": "ANE-3709",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 227.09,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a"
    },
    {
      "id": 4,
      "codigo": "ANE-2512",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 85.12,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a"
    },
    {
      "id": 5,
      "codigo": "ANE-7972",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 29.72,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a"
    },
    {
      "id": 6,
      "codigo": "ANE-1787",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 167.87,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a"
    },
    {
      "id": 7,
      "codigo": "ANE-5649",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 446.49,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a"
    },
    {
      "id": 8,
      "codigo": "ANE-8281",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 472.81,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-169dd7035a"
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

