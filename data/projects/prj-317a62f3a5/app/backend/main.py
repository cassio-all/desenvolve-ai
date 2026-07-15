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
      "codigo": "COL-6243",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 172.43,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-1738",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 257.38,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-4782",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 167.82,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-5861",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 288.61,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-5997",
      "nome": "Elena Colaborador",
      "status": "pendente",
      "valor": 29.97,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "COL-5686",
      "nome": "Fábio Colaborador",
      "status": "concluido",
      "valor": 146.86,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "COL-8408",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 244.08,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-8890",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 198.9,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-9273",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 152.73,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5",
      "referencia": "REF-64273",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-4082",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 270.82,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5",
      "referencia": "REF-76082",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-2685",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 86.85,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5",
      "referencia": "REF-57685",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-8304",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 483.04,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5",
      "referencia": "REF-47304",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-3365",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 33.65,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5",
      "referencia": "REF-02365",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-2967",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 329.67,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5",
      "referencia": "REF-81967",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-1936",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 189.36,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5",
      "referencia": "REF-67936",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-9344",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 453.44,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5",
      "referencia": "REF-94344",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-7547",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 305.47,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5"
    },
    {
      "id": 2,
      "codigo": "APR-6719",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 77.19,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5"
    },
    {
      "id": 3,
      "codigo": "APR-7965",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 469.65,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5"
    },
    {
      "id": 4,
      "codigo": "APR-7453",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 274.53,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5"
    },
    {
      "id": 5,
      "codigo": "APR-9603",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 316.03,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5"
    },
    {
      "id": 6,
      "codigo": "APR-7992",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 359.92,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5"
    },
    {
      "id": 7,
      "codigo": "APR-2709",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 417.09,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5"
    },
    {
      "id": 8,
      "codigo": "APR-9399",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 463.99,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-5416",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 174.16,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5"
    },
    {
      "id": 2,
      "codigo": "ANE-4622",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 206.22,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5"
    },
    {
      "id": 3,
      "codigo": "ANE-8042",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 340.42,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5"
    },
    {
      "id": 4,
      "codigo": "ANE-5753",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 287.53,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5"
    },
    {
      "id": 5,
      "codigo": "ANE-6948",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 259.48,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5"
    },
    {
      "id": 6,
      "codigo": "ANE-3096",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 390.96,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5"
    },
    {
      "id": 7,
      "codigo": "ANE-6812",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 508.12,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5"
    },
    {
      "id": 8,
      "codigo": "ANE-7445",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 464.45,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-317a62f3a5"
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

