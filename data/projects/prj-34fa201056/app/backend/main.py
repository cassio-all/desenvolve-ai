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
      "codigo": "COL-5338",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 233.38,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-3617",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 256.17,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-1774",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 297.74,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-1335",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 53.35,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-2060",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 40.6,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-4587",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 55.87,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-8324",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 363.24,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-1290",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 402.9,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-5117",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 421.17,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056",
      "referencia": "REF-41117",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-9705",
      "nome": "Bruno Solicitacao",
      "status": "pendente",
      "valor": 387.05,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056",
      "referencia": "REF-37705",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-7847",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 78.47,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056",
      "referencia": "REF-56847",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-6325",
      "nome": "Diego Solicitacao",
      "status": "pendente",
      "valor": 223.25,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056",
      "referencia": "REF-21325",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-4615",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 16.15,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056",
      "referencia": "REF-50615",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-4016",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 250.16,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056",
      "referencia": "REF-74016",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-4781",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 457.81,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056",
      "referencia": "REF-44781",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-6912",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 359.12,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056",
      "referencia": "REF-34912",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-6302",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 133.02,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056"
    },
    {
      "id": 2,
      "codigo": "APR-6039",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 220.39,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056"
    },
    {
      "id": 3,
      "codigo": "APR-9814",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 508.14,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056"
    },
    {
      "id": 4,
      "codigo": "APR-8348",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 363.48,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056"
    },
    {
      "id": 5,
      "codigo": "APR-1443",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 414.43,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056"
    },
    {
      "id": 6,
      "codigo": "APR-8034",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 410.34,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056"
    },
    {
      "id": 7,
      "codigo": "APR-2376",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 243.76,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056"
    },
    {
      "id": 8,
      "codigo": "APR-7291",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 72.91,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-7920",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 99.2,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056"
    },
    {
      "id": 2,
      "codigo": "ANE-2932",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 449.32,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056"
    },
    {
      "id": 3,
      "codigo": "ANE-4977",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 279.77,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056"
    },
    {
      "id": 4,
      "codigo": "ANE-8356",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 303.56,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056"
    },
    {
      "id": 5,
      "codigo": "ANE-2098",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 170.98,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056"
    },
    {
      "id": 6,
      "codigo": "ANE-8909",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 139.09,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056"
    },
    {
      "id": 7,
      "codigo": "ANE-2657",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 256.57,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056"
    },
    {
      "id": 8,
      "codigo": "ANE-8345",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 253.45,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-34fa201056"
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

