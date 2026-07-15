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
      "codigo": "COL-2123",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 301.23,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-6029",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 220.29,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-5747",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 237.47,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-5605",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 96.05,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-6910",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 349.1,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-7279",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 42.79,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-1971",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 249.71,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-6657",
      "nome": "Hugo Colaborador",
      "status": "pendente",
      "valor": 166.57,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "operador"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-8728",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 347.28,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9",
      "referencia": "REF-83728",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-5817",
      "nome": "Bruno Solicitacao",
      "status": "pendente",
      "valor": 228.17,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9",
      "referencia": "REF-21817",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-3483",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 124.83,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9",
      "referencia": "REF-61483",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-6535",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 135.35,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9",
      "referencia": "REF-62535",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-4194",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 11.94,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9",
      "referencia": "REF-00194",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-8332",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 23.32,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9",
      "referencia": "REF-01332",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-1727",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 97.27,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9",
      "referencia": "REF-08727",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-3557",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 85.57,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9",
      "referencia": "REF-57557",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-9713",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 487.13,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9"
    },
    {
      "id": 2,
      "codigo": "APR-7343",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 433.43,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9"
    },
    {
      "id": 3,
      "codigo": "APR-8358",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 163.58,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9"
    },
    {
      "id": 4,
      "codigo": "APR-6274",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 332.74,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9"
    },
    {
      "id": 5,
      "codigo": "APR-7303",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 293.03,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9"
    },
    {
      "id": 6,
      "codigo": "APR-2659",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 326.59,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9"
    },
    {
      "id": 7,
      "codigo": "APR-3111",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 501.11,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9"
    },
    {
      "id": 8,
      "codigo": "APR-1243",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 212.43,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-6911",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 119.11,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9"
    },
    {
      "id": 2,
      "codigo": "ANE-8479",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 474.79,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9"
    },
    {
      "id": 3,
      "codigo": "ANE-7428",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 184.28,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9"
    },
    {
      "id": 4,
      "codigo": "ANE-9637",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 56.37,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9"
    },
    {
      "id": 5,
      "codigo": "ANE-1123",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 171.23,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9"
    },
    {
      "id": 6,
      "codigo": "ANE-2920",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 129.2,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9"
    },
    {
      "id": 7,
      "codigo": "ANE-8960",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 239.6,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9"
    },
    {
      "id": 8,
      "codigo": "ANE-3602",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 466.02,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9d72a3fee9"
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

