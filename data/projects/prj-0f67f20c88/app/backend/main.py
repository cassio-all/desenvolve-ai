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
      "codigo": "COL-1471",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 504.71,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-7469",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 204.69,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-8653",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 256.53,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-3938",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 269.38,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-3754",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 67.54,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-2187",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 361.87,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-4673",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 446.73,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-6635",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 56.35,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-4429",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 114.29,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88",
      "referencia": "REF-60429",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-3949",
      "nome": "Bruno Solicitacao",
      "status": "pendente",
      "valor": 389.49,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88",
      "referencia": "REF-37949",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-4177",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 191.77,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88",
      "referencia": "REF-18177",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-8658",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 296.58,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88",
      "referencia": "REF-78658",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-8440",
      "nome": "Elena Solicitacao",
      "status": "ativo",
      "valor": 334.4,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88",
      "referencia": "REF-82440",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-1671",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 66.71,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88",
      "referencia": "REF-55671",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-3411",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 414.11,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88",
      "referencia": "REF-90411",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-4773",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 37.73,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88",
      "referencia": "REF-52773",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-8882",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 388.82,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88"
    },
    {
      "id": 2,
      "codigo": "APR-8190",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 121.9,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88"
    },
    {
      "id": 3,
      "codigo": "APR-1465",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 264.65,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88"
    },
    {
      "id": 4,
      "codigo": "APR-5895",
      "nome": "Diego Aprovacao",
      "status": "cancelado",
      "valor": 28.95,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88"
    },
    {
      "id": 5,
      "codigo": "APR-7810",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 38.1,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88"
    },
    {
      "id": 6,
      "codigo": "APR-1261",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 132.61,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88"
    },
    {
      "id": 7,
      "codigo": "APR-4455",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 254.55,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88"
    },
    {
      "id": 8,
      "codigo": "APR-8760",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 157.6,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-9924",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 29.24,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88"
    },
    {
      "id": 2,
      "codigo": "ANE-2074",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 340.74,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88"
    },
    {
      "id": 3,
      "codigo": "ANE-8579",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 255.79,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88"
    },
    {
      "id": 4,
      "codigo": "ANE-5406",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 424.06,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88"
    },
    {
      "id": 5,
      "codigo": "ANE-6575",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 205.75,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88"
    },
    {
      "id": 6,
      "codigo": "ANE-7856",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 118.56,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88"
    },
    {
      "id": 7,
      "codigo": "ANE-2047",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 160.47,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88"
    },
    {
      "id": 8,
      "codigo": "ANE-1980",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 289.8,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-0f67f20c88"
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

