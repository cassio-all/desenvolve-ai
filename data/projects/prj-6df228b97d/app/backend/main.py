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
      "codigo": "COL-3983",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 119.83,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-3049",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 70.49,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-8493",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 354.93,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-9125",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 271.25,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-8235",
      "nome": "Elena Colaborador",
      "status": "cancelado",
      "valor": 502.35,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "COL-6188",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 141.88,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-2946",
      "nome": "Gisele Colaborador",
      "status": "concluido",
      "valor": 79.46,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "COL-9395",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 473.95,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-5280",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 212.8,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d",
      "referencia": "REF-70280",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-1914",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 449.14,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d",
      "referencia": "REF-43914",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-8592",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 295.92,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d",
      "referencia": "REF-28592",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-1019",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 140.19,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d",
      "referencia": "REF-13019",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-5539",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 425.39,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d",
      "referencia": "REF-91539",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-9415",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 114.15,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d",
      "referencia": "REF-60415",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-1608",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 226.08,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d",
      "referencia": "REF-71608",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-8121",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 411.21,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d",
      "referencia": "REF-90121",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-6393",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 223.93,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d"
    },
    {
      "id": 2,
      "codigo": "APR-4743",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 377.43,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d"
    },
    {
      "id": 3,
      "codigo": "APR-3439",
      "nome": "Carla Aprovacao",
      "status": "cancelado",
      "valor": 504.39,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d"
    },
    {
      "id": 4,
      "codigo": "APR-4221",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 502.21,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d"
    },
    {
      "id": 5,
      "codigo": "APR-8716",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 357.16,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d"
    },
    {
      "id": 6,
      "codigo": "APR-3024",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 270.24,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d"
    },
    {
      "id": 7,
      "codigo": "APR-6253",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 282.53,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d"
    },
    {
      "id": 8,
      "codigo": "APR-2312",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 443.12,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-2570",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 385.7,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d"
    },
    {
      "id": 2,
      "codigo": "ANE-6477",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 284.77,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d"
    },
    {
      "id": 3,
      "codigo": "ANE-1589",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 335.89,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d"
    },
    {
      "id": 4,
      "codigo": "ANE-6916",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 99.16,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d"
    },
    {
      "id": 5,
      "codigo": "ANE-8734",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 17.34,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d"
    },
    {
      "id": 6,
      "codigo": "ANE-3827",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 198.27,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d"
    },
    {
      "id": 7,
      "codigo": "ANE-3761",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 27.61,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d"
    },
    {
      "id": 8,
      "codigo": "ANE-8229",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 332.29,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-6df228b97d"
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

