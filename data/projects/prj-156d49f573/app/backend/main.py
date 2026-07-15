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
      "codigo": "COL-8025",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 290.25,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-3757",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 447.57,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-3311",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 413.11,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-6178",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 21.78,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-3294",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 192.94,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-2421",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 224.21,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-4388",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 63.88,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-8190",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 341.9,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-4879",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 488.79,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573",
      "referencia": "REF-97879",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-9135",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 381.35,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573",
      "referencia": "REF-87135",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-2893",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 28.93,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573",
      "referencia": "REF-51893",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-7411",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 424.11,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573",
      "referencia": "REF-91411",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-9607",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 226.07,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573",
      "referencia": "REF-71607",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-5520",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 35.2,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573",
      "referencia": "REF-52520",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-6960",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 489.6,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573",
      "referencia": "REF-97960",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-5344",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 143.44,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573",
      "referencia": "REF-63344",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-9994",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 509.94,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573"
    },
    {
      "id": 2,
      "codigo": "APR-9939",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 289.39,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573"
    },
    {
      "id": 3,
      "codigo": "APR-3965",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 49.65,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573"
    },
    {
      "id": 4,
      "codigo": "APR-8829",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 198.29,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573"
    },
    {
      "id": 5,
      "codigo": "APR-2533",
      "nome": "Elena Aprovacao",
      "status": "pendente",
      "valor": 95.33,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573"
    },
    {
      "id": 6,
      "codigo": "APR-7514",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 335.14,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573"
    },
    {
      "id": 7,
      "codigo": "APR-7361",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 283.61,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573"
    },
    {
      "id": 8,
      "codigo": "APR-9583",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 45.83,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-9382",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 293.82,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573"
    },
    {
      "id": 2,
      "codigo": "ANE-9832",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 48.32,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573"
    },
    {
      "id": 3,
      "codigo": "ANE-5436",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 254.36,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573"
    },
    {
      "id": 4,
      "codigo": "ANE-1659",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 106.59,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573"
    },
    {
      "id": 5,
      "codigo": "ANE-9134",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 381.34,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573"
    },
    {
      "id": 6,
      "codigo": "ANE-2558",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 35.58,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573"
    },
    {
      "id": 7,
      "codigo": "ANE-8690",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 56.9,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573"
    },
    {
      "id": 8,
      "codigo": "ANE-5053",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 450.53,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-156d49f573"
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

