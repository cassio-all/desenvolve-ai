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
      "codigo": "COL-7306",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 483.06,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-5760",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 427.6,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-3489",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 234.89,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-2395",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 63.95,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-1751",
      "nome": "Elena Colaborador",
      "status": "cancelado",
      "valor": 357.51,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "COL-5540",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 55.4,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-1051",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 330.51,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-7264",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 462.64,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-6298",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 332.98,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367",
      "referencia": "REF-82298",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-9350",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 113.5,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367",
      "referencia": "REF-60350",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-1698",
      "nome": "Carla Solicitacao",
      "status": "concluido",
      "valor": 86.98,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367",
      "referencia": "REF-07698",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-4360",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 493.6,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367",
      "referencia": "REF-48360",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-5245",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 382.45,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367",
      "referencia": "REF-37245",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-4570",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 65.7,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367",
      "referencia": "REF-55570",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-4763",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 327.63,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367",
      "referencia": "REF-31763",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-9416",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 64.16,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367",
      "referencia": "REF-05416",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-3023",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 390.23,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367"
    },
    {
      "id": 2,
      "codigo": "APR-7669",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 486.69,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367"
    },
    {
      "id": 3,
      "codigo": "APR-9598",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 95.98,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367"
    },
    {
      "id": 4,
      "codigo": "APR-2529",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 35.29,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367"
    },
    {
      "id": 5,
      "codigo": "APR-6051",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 490.51,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367"
    },
    {
      "id": 6,
      "codigo": "APR-3995",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 199.95,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367"
    },
    {
      "id": 7,
      "codigo": "APR-3307",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 83.07,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367"
    },
    {
      "id": 8,
      "codigo": "APR-7092",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 50.92,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-6561",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 245.61,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367"
    },
    {
      "id": 2,
      "codigo": "ANE-1368",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 203.68,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367"
    },
    {
      "id": 3,
      "codigo": "ANE-2813",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 458.13,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367"
    },
    {
      "id": 4,
      "codigo": "ANE-6549",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 185.49,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367"
    },
    {
      "id": 5,
      "codigo": "ANE-7613",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 86.13,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367"
    },
    {
      "id": 6,
      "codigo": "ANE-5219",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 212.19,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367"
    },
    {
      "id": 7,
      "codigo": "ANE-1835",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 448.35,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367"
    },
    {
      "id": 8,
      "codigo": "ANE-4393",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 23.93,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-46297af367"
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

