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
      "codigo": "COL-3039",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 120.39,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-2140",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 231.4,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-3663",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 316.63,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-1371",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 483.71,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-5458",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 404.58,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-3975",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 89.75,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-7642",
      "nome": "Gisele Colaborador",
      "status": "concluido",
      "valor": 126.42,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "COL-9762",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 87.62,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-5534",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 365.34,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da",
      "referencia": "REF-35534",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-6448",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 104.48,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da",
      "referencia": "REF-59448",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-6177",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 471.77,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da",
      "referencia": "REF-46177",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-4002",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 60.02,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da",
      "referencia": "REF-05002",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-4482",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 404.82,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da",
      "referencia": "REF-39482",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-2792",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 27.92,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da",
      "referencia": "REF-51792",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-5543",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 195.43,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da",
      "referencia": "REF-18543",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-9914",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 29.14,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da",
      "referencia": "REF-51914",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-5031",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 260.31,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da"
    },
    {
      "id": 2,
      "codigo": "APR-6232",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 432.32,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da"
    },
    {
      "id": 3,
      "codigo": "APR-7181",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 451.81,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da"
    },
    {
      "id": 4,
      "codigo": "APR-1649",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 486.49,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da"
    },
    {
      "id": 5,
      "codigo": "APR-4758",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 427.58,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da"
    },
    {
      "id": 6,
      "codigo": "APR-6520",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 255.2,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da"
    },
    {
      "id": 7,
      "codigo": "APR-7377",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 73.77,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da"
    },
    {
      "id": 8,
      "codigo": "APR-3640",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 206.4,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-9130",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 481.3,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da"
    },
    {
      "id": 2,
      "codigo": "ANE-6998",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 439.98,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da"
    },
    {
      "id": 3,
      "codigo": "ANE-5716",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 157.16,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da"
    },
    {
      "id": 4,
      "codigo": "ANE-8768",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 467.68,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da"
    },
    {
      "id": 5,
      "codigo": "ANE-7592",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 495.92,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da"
    },
    {
      "id": 6,
      "codigo": "ANE-6895",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 278.95,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da"
    },
    {
      "id": 7,
      "codigo": "ANE-4545",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 395.45,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da"
    },
    {
      "id": 8,
      "codigo": "ANE-5326",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 383.26,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e946dfa9da"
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

