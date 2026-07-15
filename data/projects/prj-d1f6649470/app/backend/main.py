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
      "codigo": "COL-8041",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 460.41,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-5714",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 97.14,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-5779",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 257.79,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-3116",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 501.16,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-8183",
      "nome": "Elena Colaborador",
      "status": "cancelado",
      "valor": 341.83,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "COL-7301",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 423.01,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-5500",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 485.0,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-3747",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 377.47,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-4840",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 58.4,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470",
      "referencia": "REF-04840",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-9927",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 99.27,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470",
      "referencia": "REF-58927",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-8810",
      "nome": "Carla Solicitacao",
      "status": "concluido",
      "valor": 428.1,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470",
      "referencia": "REF-91810",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-2056",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 500.56,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470",
      "referencia": "REF-99056",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-4112",
      "nome": "Elena Solicitacao",
      "status": "ativo",
      "valor": 121.12,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470",
      "referencia": "REF-11112",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-1605",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 236.05,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470",
      "referencia": "REF-72605",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-2462",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 444.62,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470",
      "referencia": "REF-43462",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-1295",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 412.95,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470",
      "referencia": "REF-90295",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-5000",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 40.0,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470"
    },
    {
      "id": 2,
      "codigo": "APR-4929",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 409.29,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470"
    },
    {
      "id": 3,
      "codigo": "APR-5502",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 465.02,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470"
    },
    {
      "id": 4,
      "codigo": "APR-3495",
      "nome": "Diego Aprovacao",
      "status": "cancelado",
      "valor": 84.95,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470"
    },
    {
      "id": 5,
      "codigo": "APR-5145",
      "nome": "Elena Aprovacao",
      "status": "pendente",
      "valor": 141.45,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470"
    },
    {
      "id": 6,
      "codigo": "APR-6817",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 248.17,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470"
    },
    {
      "id": 7,
      "codigo": "APR-1642",
      "nome": "Gisele Aprovacao",
      "status": "concluido",
      "valor": 416.42,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470"
    },
    {
      "id": 8,
      "codigo": "APR-3134",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 231.34,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-6286",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 122.86,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470"
    },
    {
      "id": 2,
      "codigo": "ANE-8055",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 390.55,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470"
    },
    {
      "id": 3,
      "codigo": "ANE-8040",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 170.4,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470"
    },
    {
      "id": 4,
      "codigo": "ANE-2669",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 336.69,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470"
    },
    {
      "id": 5,
      "codigo": "ANE-5732",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 77.32,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470"
    },
    {
      "id": 6,
      "codigo": "ANE-6062",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 160.62,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470"
    },
    {
      "id": 7,
      "codigo": "ANE-2240",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 422.4,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470"
    },
    {
      "id": 8,
      "codigo": "ANE-5329",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 353.29,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d1f6649470"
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

