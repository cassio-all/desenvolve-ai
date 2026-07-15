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
      "codigo": "COL-2927",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 219.27,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-8212",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 482.12,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-1010",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 500.1,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-6147",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 241.47,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-9577",
      "nome": "Elena Colaborador",
      "status": "pendente",
      "valor": 55.77,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "COL-3509",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 305.09,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-1459",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 434.59,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-9891",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 78.91,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-8183",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 181.83,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359",
      "referencia": "REF-67183",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-8951",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 179.51,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359",
      "referencia": "REF-66951",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-5909",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 119.09,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359",
      "referencia": "REF-10909",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-7002",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 330.02,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359",
      "referencia": "REF-82002",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-8001",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 280.01,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359",
      "referencia": "REF-77001",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-5864",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 138.64,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359",
      "referencia": "REF-62864",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-5639",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 226.39,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359",
      "referencia": "REF-71639",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-7242",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 292.42,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359",
      "referencia": "REF-28242",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-6965",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 429.65,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359"
    },
    {
      "id": 2,
      "codigo": "APR-7412",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 214.12,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359"
    },
    {
      "id": 3,
      "codigo": "APR-2075",
      "nome": "Carla Aprovacao",
      "status": "cancelado",
      "valor": 370.75,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359"
    },
    {
      "id": 4,
      "codigo": "APR-9785",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 247.85,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359"
    },
    {
      "id": 5,
      "codigo": "APR-7550",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 445.5,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359"
    },
    {
      "id": 6,
      "codigo": "APR-7665",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 306.65,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359"
    },
    {
      "id": 7,
      "codigo": "APR-3032",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 210.32,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359"
    },
    {
      "id": 8,
      "codigo": "APR-1798",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 377.98,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-9005",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 420.05,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359"
    },
    {
      "id": 2,
      "codigo": "ANE-7106",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 421.06,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359"
    },
    {
      "id": 3,
      "codigo": "ANE-1363",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 293.63,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359"
    },
    {
      "id": 4,
      "codigo": "ANE-4025",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 190.25,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359"
    },
    {
      "id": 5,
      "codigo": "ANE-8058",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 50.58,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359"
    },
    {
      "id": 6,
      "codigo": "ANE-5221",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 202.21,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359"
    },
    {
      "id": 7,
      "codigo": "ANE-1162",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 401.62,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359"
    },
    {
      "id": 8,
      "codigo": "ANE-8821",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 78.21,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-795bc8e359"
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

