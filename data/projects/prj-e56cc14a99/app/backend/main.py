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
      "codigo": "COL-2848",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 248.48,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-5342",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 133.42,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-4356",
      "nome": "Carla Colaborador",
      "status": "ativo",
      "valor": 223.56,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 4,
      "codigo": "COL-5309",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 373.09,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-1366",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 203.66,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-1233",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 152.33,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-5976",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 359.76,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-5017",
      "nome": "Hugo Colaborador",
      "status": "pendente",
      "valor": 20.17,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "operador"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-3527",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 25.27,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99",
      "referencia": "REF-01527",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-9838",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 148.38,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99",
      "referencia": "REF-63838",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-9573",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 275.73,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99",
      "referencia": "REF-76573",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-3858",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 148.58,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99",
      "referencia": "REF-63858",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-3523",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 245.23,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99",
      "referencia": "REF-73523",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-3401",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 84.01,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99",
      "referencia": "REF-07401",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-9168",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 181.68,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99",
      "referencia": "REF-67168",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-2446",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 164.46,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99",
      "referencia": "REF-15446",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-8657",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 166.57,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99"
    },
    {
      "id": 2,
      "codigo": "APR-8848",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 328.48,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99"
    },
    {
      "id": 3,
      "codigo": "APR-5038",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 100.38,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99"
    },
    {
      "id": 4,
      "codigo": "APR-8625",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 226.25,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99"
    },
    {
      "id": 5,
      "codigo": "APR-9594",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 65.94,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99"
    },
    {
      "id": 6,
      "codigo": "APR-3595",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 505.95,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99"
    },
    {
      "id": 7,
      "codigo": "APR-3969",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 129.69,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99"
    },
    {
      "id": 8,
      "codigo": "APR-3638",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 226.38,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-6608",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 486.08,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99"
    },
    {
      "id": 2,
      "codigo": "ANE-2568",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 345.68,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99"
    },
    {
      "id": 3,
      "codigo": "ANE-4943",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 79.43,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99"
    },
    {
      "id": 4,
      "codigo": "ANE-9869",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 98.69,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99"
    },
    {
      "id": 5,
      "codigo": "ANE-8531",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 265.31,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99"
    },
    {
      "id": 6,
      "codigo": "ANE-1261",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 282.61,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99"
    },
    {
      "id": 7,
      "codigo": "ANE-6933",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 449.33,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99"
    },
    {
      "id": 8,
      "codigo": "ANE-2640",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 426.4,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e56cc14a99"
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

