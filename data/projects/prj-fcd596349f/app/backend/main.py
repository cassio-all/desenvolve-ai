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
      "codigo": "COL-3206",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 12.06,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-2283",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 192.83,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-4165",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 491.65,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-2412",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 254.12,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-5907",
      "nome": "Elena Colaborador",
      "status": "cancelado",
      "valor": 109.07,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "COL-4447",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 414.47,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-4060",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 210.6,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-2325",
      "nome": "Hugo Colaborador",
      "status": "pendente",
      "valor": 393.25,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "operador"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-1859",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 28.59,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f",
      "referencia": "REF-51859",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-1133",
      "nome": "Bruno Solicitacao",
      "status": "pendente",
      "valor": 391.33,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f",
      "referencia": "REF-88133",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-8007",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 290.07,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f",
      "referencia": "REF-78007",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-1364",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 163.64,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f",
      "referencia": "REF-15364",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-7640",
      "nome": "Elena Solicitacao",
      "status": "ativo",
      "valor": 156.4,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f",
      "referencia": "REF-64640",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-5464",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 274.64,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f",
      "referencia": "REF-76464",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-4724",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 337.24,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f",
      "referencia": "REF-32724",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-8334",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 453.34,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f",
      "referencia": "REF-44334",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-8694",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 16.94,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f"
    },
    {
      "id": 2,
      "codigo": "APR-7292",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 132.92,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f"
    },
    {
      "id": 3,
      "codigo": "APR-8108",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 241.08,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f"
    },
    {
      "id": 4,
      "codigo": "APR-1051",
      "nome": "Diego Aprovacao",
      "status": "cancelado",
      "valor": 300.51,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f"
    },
    {
      "id": 5,
      "codigo": "APR-6188",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 491.88,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f"
    },
    {
      "id": 6,
      "codigo": "APR-7610",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 166.1,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f"
    },
    {
      "id": 7,
      "codigo": "APR-8704",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 387.04,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f"
    },
    {
      "id": 8,
      "codigo": "APR-7671",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 46.71,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-8146",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 261.46,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f"
    },
    {
      "id": 2,
      "codigo": "ANE-8038",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 70.38,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f"
    },
    {
      "id": 3,
      "codigo": "ANE-6792",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 247.92,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f"
    },
    {
      "id": 4,
      "codigo": "ANE-4438",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 344.38,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f"
    },
    {
      "id": 5,
      "codigo": "ANE-3863",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 48.63,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f"
    },
    {
      "id": 6,
      "codigo": "ANE-5605",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 166.05,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f"
    },
    {
      "id": 7,
      "codigo": "ANE-9309",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 423.09,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f"
    },
    {
      "id": 8,
      "codigo": "ANE-5572",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 445.72,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-fcd596349f"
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

