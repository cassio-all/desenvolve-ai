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
      "codigo": "COL-6708",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 47.08,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-9199",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 431.99,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-8360",
      "nome": "Carla Colaborador",
      "status": "ativo",
      "valor": 493.6,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 4,
      "codigo": "COL-1537",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 365.37,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-5807",
      "nome": "Elena Colaborador",
      "status": "cancelado",
      "valor": 98.07,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "COL-3541",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 355.41,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-6138",
      "nome": "Gisele Colaborador",
      "status": "concluido",
      "valor": 281.38,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "COL-2764",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 437.64,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-8613",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 446.13,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc",
      "referencia": "REF-43613",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-9609",
      "nome": "Bruno Solicitacao",
      "status": "pendente",
      "valor": 36.09,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc",
      "referencia": "REF-52609",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-7728",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 497.28,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc",
      "referencia": "REF-98728",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-6639",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 96.39,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc",
      "referencia": "REF-08639",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-6652",
      "nome": "Elena Solicitacao",
      "status": "ativo",
      "valor": 326.52,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc",
      "referencia": "REF-81652",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-5886",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 438.86,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc",
      "referencia": "REF-42886",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-3840",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 38.4,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc",
      "referencia": "REF-52840",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-1706",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 197.06,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc",
      "referencia": "REF-68706",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-5107",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 341.07,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc"
    },
    {
      "id": 2,
      "codigo": "APR-8252",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 442.52,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc"
    },
    {
      "id": 3,
      "codigo": "APR-5077",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 210.77,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc"
    },
    {
      "id": 4,
      "codigo": "APR-3944",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 239.44,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc"
    },
    {
      "id": 5,
      "codigo": "APR-4873",
      "nome": "Elena Aprovacao",
      "status": "pendente",
      "valor": 148.73,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc"
    },
    {
      "id": 6,
      "codigo": "APR-3862",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 398.62,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc"
    },
    {
      "id": 7,
      "codigo": "APR-4305",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 353.05,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc"
    },
    {
      "id": 8,
      "codigo": "APR-5881",
      "nome": "Hugo Aprovacao",
      "status": "pendente",
      "valor": 268.81,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-7250",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 422.5,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc"
    },
    {
      "id": 2,
      "codigo": "ANE-5359",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 473.59,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc"
    },
    {
      "id": 3,
      "codigo": "ANE-1248",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 242.48,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc"
    },
    {
      "id": 4,
      "codigo": "ANE-9724",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 497.24,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc"
    },
    {
      "id": 5,
      "codigo": "ANE-9122",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 141.22,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc"
    },
    {
      "id": 6,
      "codigo": "ANE-4184",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 501.84,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc"
    },
    {
      "id": 7,
      "codigo": "ANE-9190",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 81.9,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc"
    },
    {
      "id": 8,
      "codigo": "ANE-5408",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 294.08,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b6b8080edc"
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

