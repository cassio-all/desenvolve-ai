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
      "codigo": "COL-6526",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 425.26,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-3044",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 290.44,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-9286",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 332.86,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-9705",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 247.05,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-9833",
      "nome": "Elena Colaborador",
      "status": "pendente",
      "valor": 428.33,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "COL-9448",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 254.48,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-7851",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 198.51,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-7899",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 468.99,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-1642",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 436.42,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5",
      "referencia": "REF-42642",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-3231",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 252.31,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5",
      "referencia": "REF-74231",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-6311",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 433.11,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5",
      "referencia": "REF-42311",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-1339",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 393.39,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5",
      "referencia": "REF-38339",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-6442",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 374.42,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5",
      "referencia": "REF-36442",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-6559",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 95.59,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5",
      "referencia": "REF-58559",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-4418",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 444.18,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5",
      "referencia": "REF-43418",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-8162",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 371.62,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5",
      "referencia": "REF-86162",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-2631",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 116.31,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5"
    },
    {
      "id": 2,
      "codigo": "APR-4324",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 193.24,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5"
    },
    {
      "id": 3,
      "codigo": "APR-1241",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 182.41,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5"
    },
    {
      "id": 4,
      "codigo": "APR-7760",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 297.6,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5"
    },
    {
      "id": 5,
      "codigo": "APR-4026",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 190.26,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5"
    },
    {
      "id": 6,
      "codigo": "APR-5399",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 53.99,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5"
    },
    {
      "id": 7,
      "codigo": "APR-2009",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 160.09,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5"
    },
    {
      "id": 8,
      "codigo": "APR-4661",
      "nome": "Hugo Aprovacao",
      "status": "pendente",
      "valor": 506.61,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-6556",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 55.56,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5"
    },
    {
      "id": 2,
      "codigo": "ANE-6582",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 315.82,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5"
    },
    {
      "id": 3,
      "codigo": "ANE-5542",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 165.42,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5"
    },
    {
      "id": 4,
      "codigo": "ANE-4286",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 212.86,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5"
    },
    {
      "id": 5,
      "codigo": "ANE-1238",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 442.38,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5"
    },
    {
      "id": 6,
      "codigo": "ANE-1377",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 93.77,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5"
    },
    {
      "id": 7,
      "codigo": "ANE-5347",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 223.47,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5"
    },
    {
      "id": 8,
      "codigo": "ANE-7020",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 240.2,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-43b3f0a0a5"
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

