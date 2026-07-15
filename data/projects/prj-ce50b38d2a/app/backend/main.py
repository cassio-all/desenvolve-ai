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
      "codigo": "COL-4291",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 452.91,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-9264",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 122.64,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-8815",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 338.15,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-2781",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 287.81,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-5798",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 247.98,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-7359",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 73.59,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-7223",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 192.23,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-7174",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 211.74,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-7287",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 42.87,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a",
      "referencia": "REF-03287",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-1160",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 131.6,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a",
      "referencia": "REF-62160",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-3916",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 199.16,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a",
      "referencia": "REF-68916",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-6795",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 367.95,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a",
      "referencia": "REF-35795",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-8910",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 39.1,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a",
      "referencia": "REF-52910",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-6898",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 88.98,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a",
      "referencia": "REF-07898",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-9345",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 83.45,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a",
      "referencia": "REF-57345",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-1454",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 504.54,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a",
      "referencia": "REF-49454",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-5207",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 222.07,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a"
    },
    {
      "id": 2,
      "codigo": "APR-1005",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 340.05,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a"
    },
    {
      "id": 3,
      "codigo": "APR-5129",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 91.29,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a"
    },
    {
      "id": 4,
      "codigo": "APR-8353",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 153.53,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a"
    },
    {
      "id": 5,
      "codigo": "APR-7987",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 289.87,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a"
    },
    {
      "id": 6,
      "codigo": "APR-2171",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 31.71,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a"
    },
    {
      "id": 7,
      "codigo": "APR-8020",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 220.2,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a"
    },
    {
      "id": 8,
      "codigo": "APR-6241",
      "nome": "Hugo Aprovacao",
      "status": "pendente",
      "valor": 152.41,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-9915",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 269.15,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a"
    },
    {
      "id": 2,
      "codigo": "ANE-1357",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 113.57,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a"
    },
    {
      "id": 3,
      "codigo": "ANE-6651",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 296.51,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a"
    },
    {
      "id": 4,
      "codigo": "ANE-2582",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 245.82,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a"
    },
    {
      "id": 5,
      "codigo": "ANE-8458",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 384.58,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a"
    },
    {
      "id": 6,
      "codigo": "ANE-3894",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 498.94,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a"
    },
    {
      "id": 7,
      "codigo": "ANE-7288",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 12.88,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a"
    },
    {
      "id": 8,
      "codigo": "ANE-3455",
      "nome": "Hugo Anexo",
      "status": "cancelado",
      "valor": 224.55,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ce50b38d2a"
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

