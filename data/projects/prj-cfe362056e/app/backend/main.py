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
      "codigo": "COL-5070",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 440.7,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-2828",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 398.28,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-8148",
      "nome": "Carla Colaborador",
      "status": "ativo",
      "valor": 21.48,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 4,
      "codigo": "COL-5975",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 509.75,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-3356",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 153.56,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-6471",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 44.71,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-3148",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 171.48,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-9240",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 472.4,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-6717",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 57.17,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e",
      "referencia": "REF-04717",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-2546",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 305.46,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e",
      "referencia": "REF-29546",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-5369",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 63.69,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e",
      "referencia": "REF-55369",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-1674",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 296.74,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e",
      "referencia": "REF-28674",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-8457",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 184.57,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e",
      "referencia": "REF-67457",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-3095",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 250.95,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e",
      "referencia": "REF-74095",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-9304",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 373.04,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e",
      "referencia": "REF-36304",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-5514",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 65.14,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e",
      "referencia": "REF-05514",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-2155",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 361.55,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e"
    },
    {
      "id": 2,
      "codigo": "APR-5034",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 170.34,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e"
    },
    {
      "id": 3,
      "codigo": "APR-4292",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 492.92,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e"
    },
    {
      "id": 4,
      "codigo": "APR-3552",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 445.52,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e"
    },
    {
      "id": 5,
      "codigo": "APR-9092",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 310.92,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e"
    },
    {
      "id": 6,
      "codigo": "APR-2644",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 296.44,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e"
    },
    {
      "id": 7,
      "codigo": "APR-9570",
      "nome": "Gisele Aprovacao",
      "status": "concluido",
      "valor": 215.7,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e"
    },
    {
      "id": 8,
      "codigo": "APR-7958",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 449.58,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-8834",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 138.34,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e"
    },
    {
      "id": 2,
      "codigo": "ANE-8335",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 273.35,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e"
    },
    {
      "id": 3,
      "codigo": "ANE-2840",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 228.4,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e"
    },
    {
      "id": 4,
      "codigo": "ANE-3697",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 206.97,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e"
    },
    {
      "id": 5,
      "codigo": "ANE-2091",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 190.91,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e"
    },
    {
      "id": 6,
      "codigo": "ANE-6680",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 306.8,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e"
    },
    {
      "id": 7,
      "codigo": "ANE-2180",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 401.8,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e"
    },
    {
      "id": 8,
      "codigo": "ANE-1494",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 94.94,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-cfe362056e"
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

