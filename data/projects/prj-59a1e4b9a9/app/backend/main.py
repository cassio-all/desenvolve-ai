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
      "codigo": "COL-9866",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 38.66,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-9557",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 375.57,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-6153",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 381.53,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-4902",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 439.02,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-6596",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 35.96,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-8715",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 177.15,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-4570",
      "nome": "Gisele Colaborador",
      "status": "concluido",
      "valor": 335.7,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "COL-1976",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 149.76,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-4605",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 486.05,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9",
      "referencia": "REF-97605",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-8213",
      "nome": "Bruno Solicitacao",
      "status": "pendente",
      "valor": 422.13,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9",
      "referencia": "REF-91213",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-7442",
      "nome": "Carla Solicitacao",
      "status": "concluido",
      "valor": 464.42,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9",
      "referencia": "REF-45442",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-1725",
      "nome": "Diego Solicitacao",
      "status": "pendente",
      "valor": 97.25,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9",
      "referencia": "REF-08725",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-7836",
      "nome": "Elena Solicitacao",
      "status": "ativo",
      "valor": 308.36,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9",
      "referencia": "REF-29836",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-9128",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 271.28,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9",
      "referencia": "REF-76128",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-4246",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 12.46,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9",
      "referencia": "REF-00246",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-8015",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 50.15,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9",
      "referencia": "REF-04015",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-8790",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 287.9,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9"
    },
    {
      "id": 2,
      "codigo": "APR-1958",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 99.58,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9"
    },
    {
      "id": 3,
      "codigo": "APR-2685",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 406.85,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9"
    },
    {
      "id": 4,
      "codigo": "APR-5613",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 366.13,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9"
    },
    {
      "id": 5,
      "codigo": "APR-4198",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 431.98,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9"
    },
    {
      "id": 6,
      "codigo": "APR-9798",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 277.98,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9"
    },
    {
      "id": 7,
      "codigo": "APR-4523",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 505.23,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9"
    },
    {
      "id": 8,
      "codigo": "APR-2250",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 322.5,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-3389",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 363.89,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9"
    },
    {
      "id": 2,
      "codigo": "ANE-7840",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 178.4,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9"
    },
    {
      "id": 3,
      "codigo": "ANE-1480",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 484.8,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9"
    },
    {
      "id": 4,
      "codigo": "ANE-3148",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 201.48,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9"
    },
    {
      "id": 5,
      "codigo": "ANE-4078",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 290.78,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9"
    },
    {
      "id": 6,
      "codigo": "ANE-1319",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 363.19,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9"
    },
    {
      "id": 7,
      "codigo": "ANE-3551",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 165.51,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9"
    },
    {
      "id": 8,
      "codigo": "ANE-5518",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 65.18,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-59a1e4b9a9"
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

