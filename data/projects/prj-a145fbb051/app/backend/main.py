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
      "codigo": "COL-5843",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 148.43,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-9905",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 279.05,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-4507",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 25.07,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-2228",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 52.28,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-3443",
      "nome": "Elena Colaborador",
      "status": "cancelado",
      "valor": 274.43,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "COL-7741",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 197.41,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-6369",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 143.69,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-2967",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 159.67,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-2062",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 140.62,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051",
      "referencia": "REF-63062",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-3103",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 231.03,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051",
      "referencia": "REF-22103",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-4752",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 367.52,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051",
      "referencia": "REF-35752",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-9559",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 335.59,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051",
      "referencia": "REF-32559",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-1241",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 472.41,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051",
      "referencia": "REF-46241",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-5746",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 387.46,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051",
      "referencia": "REF-37746",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-9950",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 379.5,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051",
      "referencia": "REF-36950",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-8928",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 259.28,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051",
      "referencia": "REF-74928",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-4221",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 132.21,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051"
    },
    {
      "id": 2,
      "codigo": "APR-8983",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 259.83,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051"
    },
    {
      "id": 3,
      "codigo": "APR-4322",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 63.22,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051"
    },
    {
      "id": 4,
      "codigo": "APR-6223",
      "nome": "Diego Aprovacao",
      "status": "cancelado",
      "valor": 52.23,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051"
    },
    {
      "id": 5,
      "codigo": "APR-9856",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 138.56,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051"
    },
    {
      "id": 6,
      "codigo": "APR-6803",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 158.03,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051"
    },
    {
      "id": 7,
      "codigo": "APR-6497",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 74.97,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051"
    },
    {
      "id": 8,
      "codigo": "APR-2573",
      "nome": "Hugo Aprovacao",
      "status": "pendente",
      "valor": 165.73,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-2737",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 397.37,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051"
    },
    {
      "id": 2,
      "codigo": "ANE-2881",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 128.81,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051"
    },
    {
      "id": 3,
      "codigo": "ANE-6233",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 12.33,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051"
    },
    {
      "id": 4,
      "codigo": "ANE-5466",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 494.66,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051"
    },
    {
      "id": 5,
      "codigo": "ANE-6679",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 266.79,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051"
    },
    {
      "id": 6,
      "codigo": "ANE-4758",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 507.58,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051"
    },
    {
      "id": 7,
      "codigo": "ANE-5695",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 206.95,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051"
    },
    {
      "id": 8,
      "codigo": "ANE-3901",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 29.01,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a145fbb051"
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

