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
      "codigo": "COL-9649",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 316.49,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-5034",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 420.34,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-2135",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 151.35,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-9697",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 316.97,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-4178",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 261.78,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-6427",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 24.27,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-1428",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 34.28,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-4945",
      "nome": "Hugo Colaborador",
      "status": "pendente",
      "valor": 179.45,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "operador"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-2633",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 286.33,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911",
      "referencia": "REF-27633",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-8281",
      "nome": "Bruno Solicitacao",
      "status": "pendente",
      "valor": 282.81,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911",
      "referencia": "REF-77281",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-2153",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 471.53,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911",
      "referencia": "REF-46153",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-6414",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 194.14,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911",
      "referencia": "REF-18414",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-8416",
      "nome": "Elena Solicitacao",
      "status": "ativo",
      "valor": 334.16,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911",
      "referencia": "REF-82416",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-4208",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 442.08,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911",
      "referencia": "REF-93208",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-4894",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 98.94,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911",
      "referencia": "REF-08894",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-7756",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 117.56,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911",
      "referencia": "REF-10756",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-1295",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 32.95,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911"
    },
    {
      "id": 2,
      "codigo": "APR-7655",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 286.55,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911"
    },
    {
      "id": 3,
      "codigo": "APR-2968",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 439.68,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911"
    },
    {
      "id": 4,
      "codigo": "APR-3570",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 35.7,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911"
    },
    {
      "id": 5,
      "codigo": "APR-6747",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 167.47,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911"
    },
    {
      "id": 6,
      "codigo": "APR-2388",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 193.88,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911"
    },
    {
      "id": 7,
      "codigo": "APR-5234",
      "nome": "Gisele Aprovacao",
      "status": "concluido",
      "valor": 372.34,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911"
    },
    {
      "id": 8,
      "codigo": "APR-7327",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 383.27,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-6243",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 352.43,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911"
    },
    {
      "id": 2,
      "codigo": "ANE-8990",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 309.9,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911"
    },
    {
      "id": 3,
      "codigo": "ANE-8075",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 20.75,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911"
    },
    {
      "id": 4,
      "codigo": "ANE-8100",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 141.0,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911"
    },
    {
      "id": 5,
      "codigo": "ANE-1066",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 220.66,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911"
    },
    {
      "id": 6,
      "codigo": "ANE-4163",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 401.63,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911"
    },
    {
      "id": 7,
      "codigo": "ANE-3069",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 40.69,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911"
    },
    {
      "id": 8,
      "codigo": "ANE-7945",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 509.45,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b5d224e911"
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

