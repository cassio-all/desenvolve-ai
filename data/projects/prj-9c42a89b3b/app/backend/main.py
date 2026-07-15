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
      "codigo": "COL-3528",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 245.28,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-7453",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 324.53,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-5803",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 348.03,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-2805",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 288.05,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-5566",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 125.66,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-2524",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 95.24,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-3570",
      "nome": "Gisele Colaborador",
      "status": "concluido",
      "valor": 195.7,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "COL-2522",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 165.22,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-8953",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 169.53,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b",
      "referencia": "REF-15953",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-1286",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 52.86,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b",
      "referencia": "REF-54286",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-2989",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 269.89,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b",
      "referencia": "REF-25989",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-1150",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 121.5,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b",
      "referencia": "REF-61150",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-1341",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 73.41,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b",
      "referencia": "REF-56341",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-8267",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 212.67,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b",
      "referencia": "REF-20267",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-9559",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 255.59,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b",
      "referencia": "REF-74559",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-5428",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 114.28,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b",
      "referencia": "REF-60428",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-8304",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 263.04,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b"
    },
    {
      "id": 2,
      "codigo": "APR-1487",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 244.87,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b"
    },
    {
      "id": 3,
      "codigo": "APR-4456",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 44.56,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b"
    },
    {
      "id": 4,
      "codigo": "APR-8365",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 433.65,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b"
    },
    {
      "id": 5,
      "codigo": "APR-8857",
      "nome": "Elena Aprovacao",
      "status": "pendente",
      "valor": 328.57,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b"
    },
    {
      "id": 6,
      "codigo": "APR-3296",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 232.96,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b"
    },
    {
      "id": 7,
      "codigo": "APR-2322",
      "nome": "Gisele Aprovacao",
      "status": "concluido",
      "valor": 173.22,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b"
    },
    {
      "id": 8,
      "codigo": "APR-7095",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 430.95,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-6348",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 363.48,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b"
    },
    {
      "id": 2,
      "codigo": "ANE-5710",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 87.1,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b"
    },
    {
      "id": 3,
      "codigo": "ANE-7041",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 40.41,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b"
    },
    {
      "id": 4,
      "codigo": "ANE-5201",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 362.01,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b"
    },
    {
      "id": 5,
      "codigo": "ANE-1045",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 440.45,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b"
    },
    {
      "id": 6,
      "codigo": "ANE-8868",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 398.68,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b"
    },
    {
      "id": 7,
      "codigo": "ANE-8229",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 282.29,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b"
    },
    {
      "id": 8,
      "codigo": "ANE-1047",
      "nome": "Hugo Anexo",
      "status": "cancelado",
      "valor": 300.47,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9c42a89b3b"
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

