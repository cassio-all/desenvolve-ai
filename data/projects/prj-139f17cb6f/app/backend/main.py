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
      "codigo": "COL-9372",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 343.72,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-3402",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 434.02,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-9210",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 72.1,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-4768",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 497.68,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-1099",
      "nome": "Elena Colaborador",
      "status": "cancelado",
      "valor": 410.99,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "COL-4681",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 466.81,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-3299",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 92.99,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-9460",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 124.6,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-1006",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 130.06,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f",
      "referencia": "REF-62006",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-3844",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 368.44,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f",
      "referencia": "REF-35844",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-2228",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 162.28,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f",
      "referencia": "REF-15228",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-4559",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 225.59,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f",
      "referencia": "REF-21559",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-4610",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 256.1,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f",
      "referencia": "REF-24610",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-3633",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 406.33,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f",
      "referencia": "REF-39633",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-5663",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 216.63,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f",
      "referencia": "REF-70663",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-1893",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 488.93,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f",
      "referencia": "REF-97893",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-5864",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 408.64,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f"
    },
    {
      "id": 2,
      "codigo": "APR-7861",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 368.61,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f"
    },
    {
      "id": 3,
      "codigo": "APR-5717",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 107.17,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f"
    },
    {
      "id": 4,
      "codigo": "APR-7317",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 413.17,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f"
    },
    {
      "id": 5,
      "codigo": "APR-5083",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 40.83,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f"
    },
    {
      "id": 6,
      "codigo": "APR-3609",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 66.09,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f"
    },
    {
      "id": 7,
      "codigo": "APR-2407",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 484.07,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f"
    },
    {
      "id": 8,
      "codigo": "APR-1629",
      "nome": "Hugo Aprovacao",
      "status": "pendente",
      "valor": 206.29,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-4682",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 416.82,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f"
    },
    {
      "id": 2,
      "codigo": "ANE-7745",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 427.45,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f"
    },
    {
      "id": 3,
      "codigo": "ANE-1777",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 157.77,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f"
    },
    {
      "id": 4,
      "codigo": "ANE-8025",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 170.25,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f"
    },
    {
      "id": 5,
      "codigo": "ANE-4646",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 136.46,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f"
    },
    {
      "id": 6,
      "codigo": "ANE-6787",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 137.87,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f"
    },
    {
      "id": 7,
      "codigo": "ANE-6152",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 281.52,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f"
    },
    {
      "id": 8,
      "codigo": "ANE-8270",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 82.7,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-139f17cb6f"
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

