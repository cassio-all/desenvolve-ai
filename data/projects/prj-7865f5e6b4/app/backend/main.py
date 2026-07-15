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
      "codigo": "COL-9366",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 53.66,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-1854",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 348.54,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-3601",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 36.01,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-4856",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 308.56,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-6672",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 236.72,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-6384",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 283.84,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-4035",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 460.35,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-3679",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 176.79,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-2922",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 499.22,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4",
      "referencia": "REF-98922",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-4853",
      "nome": "Bruno Solicitacao",
      "status": "pendente",
      "valor": 388.53,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4",
      "referencia": "REF-87853",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-7492",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 214.92,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4",
      "referencia": "REF-20492",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-2792",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 327.92,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4",
      "referencia": "REF-81792",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-1052",
      "nome": "Elena Solicitacao",
      "status": "ativo",
      "valor": 270.52,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4",
      "referencia": "REF-26052",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-6616",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 216.16,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4",
      "referencia": "REF-70616",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-4041",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 180.41,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4",
      "referencia": "REF-67041",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-2727",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 267.27,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4",
      "referencia": "REF-75727",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-9693",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 396.93,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4"
    },
    {
      "id": 2,
      "codigo": "APR-3417",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 94.17,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4"
    },
    {
      "id": 3,
      "codigo": "APR-4576",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 215.76,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4"
    },
    {
      "id": 4,
      "codigo": "APR-2718",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 357.18,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4"
    },
    {
      "id": 5,
      "codigo": "APR-1151",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 41.51,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4"
    },
    {
      "id": 6,
      "codigo": "APR-9956",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 279.56,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4"
    },
    {
      "id": 7,
      "codigo": "APR-6115",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 331.15,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4"
    },
    {
      "id": 8,
      "codigo": "APR-8913",
      "nome": "Hugo Aprovacao",
      "status": "pendente",
      "valor": 109.13,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-2239",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 162.39,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4"
    },
    {
      "id": 2,
      "codigo": "ANE-6912",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 319.12,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4"
    },
    {
      "id": 3,
      "codigo": "ANE-4618",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 476.18,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4"
    },
    {
      "id": 4,
      "codigo": "ANE-6042",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 70.42,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4"
    },
    {
      "id": 5,
      "codigo": "ANE-5346",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 283.46,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4"
    },
    {
      "id": 6,
      "codigo": "ANE-5327",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 473.27,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4"
    },
    {
      "id": 7,
      "codigo": "ANE-7804",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 18.04,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4"
    },
    {
      "id": 8,
      "codigo": "ANE-5674",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 466.74,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7865f5e6b4"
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

