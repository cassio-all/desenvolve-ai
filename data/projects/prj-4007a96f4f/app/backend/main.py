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
      "codigo": "COL-8973",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 209.73,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-2621",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 376.21,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-7096",
      "nome": "Carla Colaborador",
      "status": "ativo",
      "valor": 460.96,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 4,
      "codigo": "COL-9829",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 478.29,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-8216",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 472.16,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-3104",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 31.04,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-1767",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 97.67,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-7196",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 261.96,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-4241",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 262.41,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f",
      "referencia": "REF-75241",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-2084",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 370.84,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f",
      "referencia": "REF-36084",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-2352",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 413.52,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f",
      "referencia": "REF-40352",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-1600",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 166.0,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f",
      "referencia": "REF-15600",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-2086",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 480.86,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f",
      "referencia": "REF-47086",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-7699",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 216.99,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f",
      "referencia": "REF-20699",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-6637",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 186.37,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f",
      "referencia": "REF-17637",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-2206",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 502.06,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f",
      "referencia": "REF-99206",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-2069",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 40.69,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f"
    },
    {
      "id": 2,
      "codigo": "APR-1741",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 177.41,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f"
    },
    {
      "id": 3,
      "codigo": "APR-7336",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 253.36,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f"
    },
    {
      "id": 4,
      "codigo": "APR-8663",
      "nome": "Diego Aprovacao",
      "status": "cancelado",
      "valor": 86.63,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f"
    },
    {
      "id": 5,
      "codigo": "APR-6131",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 51.31,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f"
    },
    {
      "id": 6,
      "codigo": "APR-5161",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 21.61,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f"
    },
    {
      "id": 7,
      "codigo": "APR-7248",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 432.48,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f"
    },
    {
      "id": 8,
      "codigo": "APR-4571",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 205.71,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-5675",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 56.75,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f"
    },
    {
      "id": 2,
      "codigo": "ANE-1607",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 446.07,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f"
    },
    {
      "id": 3,
      "codigo": "ANE-9865",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 158.65,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f"
    },
    {
      "id": 4,
      "codigo": "ANE-8269",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 52.69,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f"
    },
    {
      "id": 5,
      "codigo": "ANE-2193",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 201.93,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f"
    },
    {
      "id": 6,
      "codigo": "ANE-4968",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 499.68,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f"
    },
    {
      "id": 7,
      "codigo": "ANE-7930",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 219.3,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f"
    },
    {
      "id": 8,
      "codigo": "ANE-1345",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 43.45,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4007a96f4f"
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

