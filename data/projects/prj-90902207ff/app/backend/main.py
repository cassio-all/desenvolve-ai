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
      "codigo": "COL-7365",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 233.65,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-4878",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 438.78,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-6969",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 169.69,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-5278",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 42.78,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-6646",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 16.46,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-1675",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 76.75,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-1743",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 137.43,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-5245",
      "nome": "Hugo Colaborador",
      "status": "pendente",
      "valor": 382.45,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "operador"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-5077",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 260.77,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff",
      "referencia": "REF-25077",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-2263",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 342.63,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff",
      "referencia": "REF-33263",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-1902",
      "nome": "Carla Solicitacao",
      "status": "concluido",
      "valor": 119.02,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff",
      "referencia": "REF-10902",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-9882",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 68.82,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff",
      "referencia": "REF-05882",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-8228",
      "nome": "Elena Solicitacao",
      "status": "ativo",
      "valor": 12.28,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff",
      "referencia": "REF-50228",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-8581",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 35.81,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff",
      "referencia": "REF-52581",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-2082",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 100.82,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff",
      "referencia": "REF-59082",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-8609",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 416.09,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff",
      "referencia": "REF-40609",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-8847",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 418.47,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff"
    },
    {
      "id": 2,
      "codigo": "APR-6109",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 381.09,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff"
    },
    {
      "id": 3,
      "codigo": "APR-5352",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 423.52,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff"
    },
    {
      "id": 4,
      "codigo": "APR-9351",
      "nome": "Diego Aprovacao",
      "status": "cancelado",
      "valor": 233.51,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff"
    },
    {
      "id": 5,
      "codigo": "APR-2686",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 496.86,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff"
    },
    {
      "id": 6,
      "codigo": "APR-2714",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 87.14,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff"
    },
    {
      "id": 7,
      "codigo": "APR-3997",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 479.97,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff"
    },
    {
      "id": 8,
      "codigo": "APR-5637",
      "nome": "Hugo Aprovacao",
      "status": "pendente",
      "valor": 396.37,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-5447",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 174.47,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff"
    },
    {
      "id": 2,
      "codigo": "ANE-8145",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 71.45,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff"
    },
    {
      "id": 3,
      "codigo": "ANE-6206",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 412.06,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff"
    },
    {
      "id": 4,
      "codigo": "ANE-6309",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 433.09,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff"
    },
    {
      "id": 5,
      "codigo": "ANE-6995",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 499.95,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff"
    },
    {
      "id": 6,
      "codigo": "ANE-4777",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 397.77,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff"
    },
    {
      "id": 7,
      "codigo": "ANE-4072",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 360.72,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff"
    },
    {
      "id": 8,
      "codigo": "ANE-3813",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 308.13,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-90902207ff"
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

