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
      "codigo": "COL-2782",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 227.82,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-4711",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 487.11,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-9658",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 96.58,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-9149",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 241.49,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-3949",
      "nome": "Elena Colaborador",
      "status": "pendente",
      "valor": 139.49,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "COL-6039",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 350.39,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-7443",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 74.43,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-6710",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 207.1,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-3012",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 340.12,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4",
      "referencia": "REF-83012",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-7557",
      "nome": "Bruno Solicitacao",
      "status": "pendente",
      "valor": 275.57,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4",
      "referencia": "REF-76557",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-6619",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 116.19,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4",
      "referencia": "REF-10619",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-8713",
      "nome": "Diego Solicitacao",
      "status": "pendente",
      "valor": 187.13,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4",
      "referencia": "REF-17713",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-4664",
      "nome": "Elena Solicitacao",
      "status": "ativo",
      "valor": 226.64,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4",
      "referencia": "REF-21664",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-9305",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 443.05,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4",
      "referencia": "REF-93305",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-5725",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 167.25,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4",
      "referencia": "REF-15725",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-6545",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 455.45,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4",
      "referencia": "REF-44545",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-4497",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 304.97,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4"
    },
    {
      "id": 2,
      "codigo": "APR-1981",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 109.81,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4"
    },
    {
      "id": 3,
      "codigo": "APR-3493",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 324.93,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4"
    },
    {
      "id": 4,
      "codigo": "APR-4353",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 103.53,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4"
    },
    {
      "id": 5,
      "codigo": "APR-5621",
      "nome": "Elena Aprovacao",
      "status": "pendente",
      "valor": 166.21,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4"
    },
    {
      "id": 6,
      "codigo": "APR-2190",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 251.9,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4"
    },
    {
      "id": 7,
      "codigo": "APR-9600",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 186.0,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4"
    },
    {
      "id": 8,
      "codigo": "APR-1211",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 152.11,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-6400",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 444.0,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4"
    },
    {
      "id": 2,
      "codigo": "ANE-3595",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 115.95,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4"
    },
    {
      "id": 3,
      "codigo": "ANE-8151",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 151.51,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4"
    },
    {
      "id": 4,
      "codigo": "ANE-9438",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 124.38,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4"
    },
    {
      "id": 5,
      "codigo": "ANE-1520",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 135.2,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4"
    },
    {
      "id": 6,
      "codigo": "ANE-6727",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 87.27,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4"
    },
    {
      "id": 7,
      "codigo": "ANE-3350",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 373.5,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4"
    },
    {
      "id": 8,
      "codigo": "ANE-5999",
      "nome": "Hugo Anexo",
      "status": "cancelado",
      "valor": 499.99,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-beda8b5de4"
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

