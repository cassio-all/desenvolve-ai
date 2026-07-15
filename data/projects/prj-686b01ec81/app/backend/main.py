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
      "codigo": "COL-2987",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 229.87,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-7575",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 255.75,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-7978",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 239.78,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-1023",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 500.23,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-7312",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 183.12,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-7434",
      "nome": "Fábio Colaborador",
      "status": "concluido",
      "valor": 424.34,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "COL-6346",
      "nome": "Gisele Colaborador",
      "status": "concluido",
      "valor": 103.46,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "COL-3067",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 150.67,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-6912",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 89.12,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81",
      "referencia": "REF-07912",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-3076",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 30.76,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81",
      "referencia": "REF-02076",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-1893",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 408.93,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81",
      "referencia": "REF-89893",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-5292",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 192.92,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81",
      "referencia": "REF-18292",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-3354",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 193.54,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81",
      "referencia": "REF-68354",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-4087",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 220.87,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81",
      "referencia": "REF-21087",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-9407",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 124.07,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81",
      "referencia": "REF-61407",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-9427",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 34.27,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81",
      "referencia": "REF-02427",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-3703",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 397.03,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81"
    },
    {
      "id": 2,
      "codigo": "APR-7087",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 430.87,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81"
    },
    {
      "id": 3,
      "codigo": "APR-5294",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 322.94,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81"
    },
    {
      "id": 4,
      "codigo": "APR-7434",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 454.34,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81"
    },
    {
      "id": 5,
      "codigo": "APR-8476",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 254.76,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81"
    },
    {
      "id": 6,
      "codigo": "APR-7981",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 89.81,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81"
    },
    {
      "id": 7,
      "codigo": "APR-6468",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 314.68,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81"
    },
    {
      "id": 8,
      "codigo": "APR-6802",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 498.02,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-8863",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 108.63,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81"
    },
    {
      "id": 2,
      "codigo": "ANE-1500",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 45.0,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81"
    },
    {
      "id": 3,
      "codigo": "ANE-9012",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 340.12,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81"
    },
    {
      "id": 4,
      "codigo": "ANE-3550",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 405.5,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81"
    },
    {
      "id": 5,
      "codigo": "ANE-9224",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 172.24,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81"
    },
    {
      "id": 6,
      "codigo": "ANE-4464",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 54.64,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81"
    },
    {
      "id": 7,
      "codigo": "ANE-6536",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 65.36,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81"
    },
    {
      "id": 8,
      "codigo": "ANE-2953",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 379.53,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-686b01ec81"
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

