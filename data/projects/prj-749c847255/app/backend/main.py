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
      "codigo": "COL-7716",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 397.16,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-6747",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 497.47,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-5095",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 250.95,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-5884",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 418.84,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-1035",
      "nome": "Elena Colaborador",
      "status": "cancelado",
      "valor": 340.35,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "COL-1426",
      "nome": "Fábio Colaborador",
      "status": "concluido",
      "valor": 94.26,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "COL-8447",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 24.47,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-6667",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 236.67,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-5491",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 164.91,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255",
      "referencia": "REF-65491",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-1190",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 171.9,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255",
      "referencia": "REF-16190",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-9569",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 325.69,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255",
      "referencia": "REF-81569",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-8760",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 357.6,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255",
      "referencia": "REF-84760",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-3591",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 485.91,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255",
      "referencia": "REF-47591",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-1441",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 84.41,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255",
      "referencia": "REF-07441",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-9918",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 409.18,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255",
      "referencia": "REF-39918",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-7755",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 257.55,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255",
      "referencia": "REF-24755",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-3840",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 198.4,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255"
    },
    {
      "id": 2,
      "codigo": "APR-3552",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 325.52,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255"
    },
    {
      "id": 3,
      "codigo": "APR-6310",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 203.1,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255"
    },
    {
      "id": 4,
      "codigo": "APR-3010",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 400.1,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255"
    },
    {
      "id": 5,
      "codigo": "APR-5836",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 88.36,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255"
    },
    {
      "id": 6,
      "codigo": "APR-1136",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 381.36,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255"
    },
    {
      "id": 7,
      "codigo": "APR-4379",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 373.79,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255"
    },
    {
      "id": 8,
      "codigo": "APR-9895",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 378.95,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-4227",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 142.27,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255"
    },
    {
      "id": 2,
      "codigo": "ANE-9439",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 204.39,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255"
    },
    {
      "id": 3,
      "codigo": "ANE-5813",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 168.13,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255"
    },
    {
      "id": 4,
      "codigo": "ANE-2919",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 319.19,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255"
    },
    {
      "id": 5,
      "codigo": "ANE-5116",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 481.16,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255"
    },
    {
      "id": 6,
      "codigo": "ANE-9880",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 498.8,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255"
    },
    {
      "id": 7,
      "codigo": "ANE-5115",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 351.15,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255"
    },
    {
      "id": 8,
      "codigo": "ANE-3241",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 422.41,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-749c847255"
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

