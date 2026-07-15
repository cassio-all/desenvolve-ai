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
      "codigo": "COL-8209",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 292.09,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-8273",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 462.73,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-6377",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 373.77,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-3357",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 233.57,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-4876",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 478.76,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-4762",
      "nome": "Fábio Colaborador",
      "status": "concluido",
      "valor": 27.62,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "COL-4391",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 83.91,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-9308",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 123.08,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-7579",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 75.79,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463",
      "referencia": "REF-56579",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-2388",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 433.88,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463",
      "referencia": "REF-42388",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-4719",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 187.19,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463",
      "referencia": "REF-67719",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-4119",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 421.19,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463",
      "referencia": "REF-91119",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-4695",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 506.95,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463",
      "referencia": "REF-99695",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-3289",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 292.89,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463",
      "referencia": "REF-78289",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-2015",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 170.15,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463",
      "referencia": "REF-16015",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-7377",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 183.77,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463",
      "referencia": "REF-17377",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-8328",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 33.28,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463"
    },
    {
      "id": 2,
      "codigo": "APR-3968",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 179.68,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463"
    },
    {
      "id": 3,
      "codigo": "APR-1433",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 394.33,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463"
    },
    {
      "id": 4,
      "codigo": "APR-3650",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 26.5,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463"
    },
    {
      "id": 5,
      "codigo": "APR-4529",
      "nome": "Elena Aprovacao",
      "status": "pendente",
      "valor": 425.29,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463"
    },
    {
      "id": 6,
      "codigo": "APR-1939",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 409.39,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463"
    },
    {
      "id": 7,
      "codigo": "APR-7979",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 99.79,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463"
    },
    {
      "id": 8,
      "codigo": "APR-3900",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 459.0,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-6432",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 14.32,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463"
    },
    {
      "id": 2,
      "codigo": "ANE-4487",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 454.87,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463"
    },
    {
      "id": 3,
      "codigo": "ANE-9633",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 466.33,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463"
    },
    {
      "id": 4,
      "codigo": "ANE-6222",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 462.22,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463"
    },
    {
      "id": 5,
      "codigo": "ANE-1619",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 46.19,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463"
    },
    {
      "id": 6,
      "codigo": "ANE-9275",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 142.75,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463"
    },
    {
      "id": 7,
      "codigo": "ANE-3734",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 287.34,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463"
    },
    {
      "id": 8,
      "codigo": "ANE-1865",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 18.65,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-04279b1463"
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

