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
      "codigo": "COL-4466",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 174.66,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-3965",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 309.65,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-9734",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 107.34,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-7503",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 225.03,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-5623",
      "nome": "Elena Colaborador",
      "status": "cancelado",
      "valor": 106.23,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "COL-3276",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 262.76,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-2116",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 121.16,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-3971",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 499.71,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-4359",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 53.59,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c",
      "referencia": "REF-04359",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-8018",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 110.18,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c",
      "referencia": "REF-60018",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-1720",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 57.2,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c",
      "referencia": "REF-54720",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-1066",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 80.66,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c",
      "referencia": "REF-57066",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-3645",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 506.45,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c",
      "referencia": "REF-49645",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-9191",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 241.91,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c",
      "referencia": "REF-23191",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-1897",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 118.97,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c",
      "referencia": "REF-60897",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-4119",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 111.19,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c",
      "referencia": "REF-10119",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-9532",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 325.32,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c"
    },
    {
      "id": 2,
      "codigo": "APR-3750",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 187.5,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c"
    },
    {
      "id": 3,
      "codigo": "APR-7923",
      "nome": "Carla Aprovacao",
      "status": "cancelado",
      "valor": 299.23,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c"
    },
    {
      "id": 4,
      "codigo": "APR-1634",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 196.34,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c"
    },
    {
      "id": 5,
      "codigo": "APR-5817",
      "nome": "Elena Aprovacao",
      "status": "pendente",
      "valor": 458.17,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c"
    },
    {
      "id": 6,
      "codigo": "APR-2290",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 22.9,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c"
    },
    {
      "id": 7,
      "codigo": "APR-1887",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 138.87,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c"
    },
    {
      "id": 8,
      "codigo": "APR-3632",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 276.32,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-2250",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 292.5,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c"
    },
    {
      "id": 2,
      "codigo": "ANE-1760",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 197.6,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c"
    },
    {
      "id": 3,
      "codigo": "ANE-7591",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 375.91,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c"
    },
    {
      "id": 4,
      "codigo": "ANE-1933",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 109.33,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c"
    },
    {
      "id": 5,
      "codigo": "ANE-9097",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 160.97,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c"
    },
    {
      "id": 6,
      "codigo": "ANE-2118",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 161.18,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c"
    },
    {
      "id": 7,
      "codigo": "ANE-4522",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 355.22,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c"
    },
    {
      "id": 8,
      "codigo": "ANE-8934",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 39.34,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bd79bc578c"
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

