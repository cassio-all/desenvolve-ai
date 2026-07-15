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
      "codigo": "COL-8638",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 456.38,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-1978",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 389.78,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-4049",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 430.49,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-9095",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 210.95,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-8797",
      "nome": "Elena Colaborador",
      "status": "pendente",
      "valor": 117.97,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "COL-9112",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 501.12,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-7883",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 348.83,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-7466",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 404.66,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-7358",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 143.58,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518",
      "referencia": "REF-63358",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-7695",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 396.95,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518",
      "referencia": "REF-88695",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-2511",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 265.11,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518",
      "referencia": "REF-75511",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-8105",
      "nome": "Diego Solicitacao",
      "status": "pendente",
      "valor": 221.05,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518",
      "referencia": "REF-21105",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-7013",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 340.13,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518",
      "referencia": "REF-33013",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-8074",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 290.74,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518",
      "referencia": "REF-78074",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-4507",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 135.07,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518",
      "referencia": "REF-12507",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-2215",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 222.15,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518",
      "referencia": "REF-71215",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-2790",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 27.9,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518"
    },
    {
      "id": 2,
      "codigo": "APR-5059",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 240.59,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518"
    },
    {
      "id": 3,
      "codigo": "APR-3839",
      "nome": "Carla Aprovacao",
      "status": "cancelado",
      "valor": 368.39,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518"
    },
    {
      "id": 4,
      "codigo": "APR-2495",
      "nome": "Diego Aprovacao",
      "status": "cancelado",
      "valor": 244.95,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518"
    },
    {
      "id": 5,
      "codigo": "APR-5515",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 115.15,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518"
    },
    {
      "id": 6,
      "codigo": "APR-6757",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 327.57,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518"
    },
    {
      "id": 7,
      "codigo": "APR-8335",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 183.35,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518"
    },
    {
      "id": 8,
      "codigo": "APR-4263",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 392.63,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-6577",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 215.77,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518"
    },
    {
      "id": 2,
      "codigo": "ANE-2356",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 333.56,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518"
    },
    {
      "id": 3,
      "codigo": "ANE-3823",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 318.23,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518"
    },
    {
      "id": 4,
      "codigo": "ANE-3830",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 208.3,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518"
    },
    {
      "id": 5,
      "codigo": "ANE-5194",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 341.94,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518"
    },
    {
      "id": 6,
      "codigo": "ANE-4073",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 100.73,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518"
    },
    {
      "id": 7,
      "codigo": "ANE-7509",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 215.09,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518"
    },
    {
      "id": 8,
      "codigo": "ANE-3883",
      "nome": "Hugo Anexo",
      "status": "cancelado",
      "valor": 138.83,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-eaa5b21518"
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

