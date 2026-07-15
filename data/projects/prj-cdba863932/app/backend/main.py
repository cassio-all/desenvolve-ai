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
      "codigo": "COL-5699",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 506.99,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-3271",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 32.71,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-9609",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 396.09,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-7238",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 262.38,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-3218",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 342.18,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-4283",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 12.83,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-5513",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 445.13,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-9544",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 215.44,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-9476",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 224.76,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932",
      "referencia": "REF-71476",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-6444",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 444.44,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932",
      "referencia": "REF-43444",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-4945",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 79.45,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932",
      "referencia": "REF-56945",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-6034",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 40.34,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932",
      "referencia": "REF-03034",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-8556",
      "nome": "Elena Solicitacao",
      "status": "ativo",
      "valor": 355.56,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932",
      "referencia": "REF-34556",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-1885",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 488.85,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932",
      "referencia": "REF-47885",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-9651",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 116.51,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932",
      "referencia": "REF-60651",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-5229",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 452.29,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932",
      "referencia": "REF-94229",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-6484",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 14.84,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932"
    },
    {
      "id": 2,
      "codigo": "APR-6036",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 230.36,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932"
    },
    {
      "id": 3,
      "codigo": "APR-5551",
      "nome": "Carla Aprovacao",
      "status": "cancelado",
      "valor": 185.51,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932"
    },
    {
      "id": 4,
      "codigo": "APR-2454",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 244.54,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932"
    },
    {
      "id": 5,
      "codigo": "APR-8124",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 221.24,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932"
    },
    {
      "id": 6,
      "codigo": "APR-4106",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 201.06,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932"
    },
    {
      "id": 7,
      "codigo": "APR-5861",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 428.61,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932"
    },
    {
      "id": 8,
      "codigo": "APR-9622",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 156.22,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-2786",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 367.86,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932"
    },
    {
      "id": 2,
      "codigo": "ANE-6664",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 46.64,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932"
    },
    {
      "id": 3,
      "codigo": "ANE-3115",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 61.15,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932"
    },
    {
      "id": 4,
      "codigo": "ANE-3398",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 123.98,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932"
    },
    {
      "id": 5,
      "codigo": "ANE-9573",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 385.73,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932"
    },
    {
      "id": 6,
      "codigo": "ANE-3310",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 343.1,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932"
    },
    {
      "id": 7,
      "codigo": "ANE-6134",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 421.34,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932"
    },
    {
      "id": 8,
      "codigo": "ANE-2224",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 12.24,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cdba863932"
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

