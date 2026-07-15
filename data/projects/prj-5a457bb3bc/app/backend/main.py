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
      "codigo": "COL-8824",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 138.24,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-1782",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 157.82,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-1909",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 89.09,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-2355",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 123.55,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-7976",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 289.76,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-6666",
      "nome": "Fábio Colaborador",
      "status": "concluido",
      "valor": 176.66,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "COL-4850",
      "nome": "Gisele Colaborador",
      "status": "concluido",
      "valor": 478.5,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "COL-6269",
      "nome": "Hugo Colaborador",
      "status": "pendente",
      "valor": 312.69,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "operador"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-2558",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 135.58,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc",
      "referencia": "REF-62558",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-3447",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 24.47,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc",
      "referencia": "REF-51447",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-6608",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 396.08,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc",
      "referencia": "REF-38608",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-6042",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 310.42,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc",
      "referencia": "REF-30042",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-4452",
      "nome": "Elena Solicitacao",
      "status": "ativo",
      "valor": 454.52,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc",
      "referencia": "REF-44452",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-9475",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 284.75,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc",
      "referencia": "REF-77475",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-2400",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 284.0,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc",
      "referencia": "REF-77400",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-6772",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 217.72,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc",
      "referencia": "REF-20772",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-9550",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 15.5,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc"
    },
    {
      "id": 2,
      "codigo": "APR-2882",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 228.82,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc"
    },
    {
      "id": 3,
      "codigo": "APR-2322",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 303.22,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc"
    },
    {
      "id": 4,
      "codigo": "APR-3096",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 470.96,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc"
    },
    {
      "id": 5,
      "codigo": "APR-8860",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 158.6,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc"
    },
    {
      "id": 6,
      "codigo": "APR-5164",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 421.64,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc"
    },
    {
      "id": 7,
      "codigo": "APR-5272",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 392.72,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc"
    },
    {
      "id": 8,
      "codigo": "APR-9238",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 262.38,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-4847",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 108.47,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc"
    },
    {
      "id": 2,
      "codigo": "ANE-4490",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 74.9,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc"
    },
    {
      "id": 3,
      "codigo": "ANE-8145",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 11.45,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc"
    },
    {
      "id": 4,
      "codigo": "ANE-5345",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 163.45,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc"
    },
    {
      "id": 5,
      "codigo": "ANE-1601",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 476.01,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc"
    },
    {
      "id": 6,
      "codigo": "ANE-7743",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 167.43,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc"
    },
    {
      "id": 7,
      "codigo": "ANE-2669",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 146.69,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc"
    },
    {
      "id": 8,
      "codigo": "ANE-2033",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 440.33,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-5a457bb3bc"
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

