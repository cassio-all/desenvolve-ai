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
      "codigo": "COL-4201",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 452.01,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-4548",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 25.48,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-9053",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 240.53,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-2670",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 116.7,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-9287",
      "nome": "Elena Colaborador",
      "status": "cancelado",
      "valor": 252.87,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "COL-1692",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 276.92,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-2320",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 343.2,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-1101",
      "nome": "Hugo Colaborador",
      "status": "pendente",
      "valor": 441.01,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "operador"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-8880",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 378.8,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d",
      "referencia": "REF-86880",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-4856",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 118.56,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d",
      "referencia": "REF-60856",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-8521",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 15.21,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d",
      "referencia": "REF-00521",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-3850",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 348.5,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d",
      "referencia": "REF-33850",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-9379",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 163.79,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d",
      "referencia": "REF-65379",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-3109",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 461.09,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d",
      "referencia": "REF-95109",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-2185",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 401.85,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d",
      "referencia": "REF-89185",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-1482",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 254.82,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d",
      "referencia": "REF-74482",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-8416",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 94.16,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d"
    },
    {
      "id": 2,
      "codigo": "APR-5095",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 20.95,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d"
    },
    {
      "id": 3,
      "codigo": "APR-1422",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 274.22,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d"
    },
    {
      "id": 4,
      "codigo": "APR-2066",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 340.66,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d"
    },
    {
      "id": 5,
      "codigo": "APR-7687",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 376.87,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d"
    },
    {
      "id": 6,
      "codigo": "APR-7520",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 475.2,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d"
    },
    {
      "id": 7,
      "codigo": "APR-8493",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 144.93,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d"
    },
    {
      "id": 8,
      "codigo": "APR-9123",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 331.23,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-1844",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 318.44,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d"
    },
    {
      "id": 2,
      "codigo": "ANE-2658",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 206.58,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d"
    },
    {
      "id": 3,
      "codigo": "ANE-5992",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 189.92,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d"
    },
    {
      "id": 4,
      "codigo": "ANE-6767",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 167.67,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d"
    },
    {
      "id": 5,
      "codigo": "ANE-6107",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 131.07,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d"
    },
    {
      "id": 6,
      "codigo": "ANE-7894",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 188.94,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d"
    },
    {
      "id": 7,
      "codigo": "ANE-4420",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 94.2,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d"
    },
    {
      "id": 8,
      "codigo": "ANE-4999",
      "nome": "Hugo Anexo",
      "status": "cancelado",
      "valor": 469.99,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-32b701544d"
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

