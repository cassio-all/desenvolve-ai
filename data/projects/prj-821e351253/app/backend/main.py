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
      "codigo": "COL-7666",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 36.66,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-5686",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 486.86,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-8035",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 450.35,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-4010",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 190.1,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-5875",
      "nome": "Elena Colaborador",
      "status": "cancelado",
      "valor": 78.75,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "COL-3481",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 404.81,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-8828",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 458.28,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-1476",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 444.76,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-7252",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 242.52,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253",
      "referencia": "REF-23252",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-7286",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 132.86,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253",
      "referencia": "REF-12286",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-5176",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 71.76,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253",
      "referencia": "REF-56176",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-7431",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 224.31,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253",
      "referencia": "REF-71431",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-4880",
      "nome": "Elena Solicitacao",
      "status": "ativo",
      "valor": 278.8,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253",
      "referencia": "REF-76880",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-1027",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 180.27,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253",
      "referencia": "REF-67027",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-3785",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 447.85,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253",
      "referencia": "REF-43785",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-2844",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 178.44,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253",
      "referencia": "REF-66844",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-9542",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 335.42,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253"
    },
    {
      "id": 2,
      "codigo": "APR-3780",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 107.8,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253"
    },
    {
      "id": 3,
      "codigo": "APR-5885",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 338.85,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253"
    },
    {
      "id": 4,
      "codigo": "APR-9008",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 380.08,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253"
    },
    {
      "id": 5,
      "codigo": "APR-7566",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 355.66,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253"
    },
    {
      "id": 6,
      "codigo": "APR-1353",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 493.53,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253"
    },
    {
      "id": 7,
      "codigo": "APR-6224",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 242.24,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253"
    },
    {
      "id": 8,
      "codigo": "APR-7116",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 231.16,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-3796",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 337.96,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253"
    },
    {
      "id": 2,
      "codigo": "ANE-6072",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 450.72,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253"
    },
    {
      "id": 3,
      "codigo": "ANE-8441",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 324.41,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253"
    },
    {
      "id": 4,
      "codigo": "ANE-4760",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 377.6,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253"
    },
    {
      "id": 5,
      "codigo": "ANE-2176",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 151.76,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253"
    },
    {
      "id": 6,
      "codigo": "ANE-7561",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 215.61,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253"
    },
    {
      "id": 7,
      "codigo": "ANE-4839",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 438.39,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253"
    },
    {
      "id": 8,
      "codigo": "ANE-7868",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 168.68,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-821e351253"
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

