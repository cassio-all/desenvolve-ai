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
      "codigo": "COL-3121",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 71.21,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-1104",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 71.04,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-6393",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 233.93,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-6450",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 394.5,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-4100",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 481.0,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-7032",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 240.32,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-2039",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 220.39,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-4984",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 89.84,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-8323",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 363.23,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d",
      "referencia": "REF-35323",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-4791",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 397.91,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d",
      "referencia": "REF-88791",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-1820",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 218.2,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d",
      "referencia": "REF-20820",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-9287",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 362.87,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d",
      "referencia": "REF-85287",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-5591",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 195.91,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d",
      "referencia": "REF-68591",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-5712",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 37.12,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d",
      "referencia": "REF-02712",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-1214",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 132.14,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d",
      "referencia": "REF-12214",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-7260",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 272.6,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d",
      "referencia": "REF-76260",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-8339",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 153.39,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d"
    },
    {
      "id": 2,
      "codigo": "APR-4694",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 106.94,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d"
    },
    {
      "id": 3,
      "codigo": "APR-4595",
      "nome": "Carla Aprovacao",
      "status": "cancelado",
      "valor": 195.95,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d"
    },
    {
      "id": 4,
      "codigo": "APR-1873",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 148.73,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d"
    },
    {
      "id": 5,
      "codigo": "APR-4871",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 188.71,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d"
    },
    {
      "id": 6,
      "codigo": "APR-8648",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 476.48,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d"
    },
    {
      "id": 7,
      "codigo": "APR-6248",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 182.48,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d"
    },
    {
      "id": 8,
      "codigo": "APR-8864",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 18.64,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-4104",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 381.04,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d"
    },
    {
      "id": 2,
      "codigo": "ANE-2630",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 46.3,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d"
    },
    {
      "id": 3,
      "codigo": "ANE-9978",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 49.78,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d"
    },
    {
      "id": 4,
      "codigo": "ANE-6134",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 91.34,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d"
    },
    {
      "id": 5,
      "codigo": "ANE-2055",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 110.55,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d"
    },
    {
      "id": 6,
      "codigo": "ANE-1665",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 106.65,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d"
    },
    {
      "id": 7,
      "codigo": "ANE-5604",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 436.04,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d"
    },
    {
      "id": 8,
      "codigo": "ANE-2370",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 353.7,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-211e85099d"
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

