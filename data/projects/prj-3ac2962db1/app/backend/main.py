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
  "aluno": [
    {
      "id": 1,
      "codigo": "ALU-2385",
      "nome": "Ana Aluno",
      "status": "pendente",
      "valor": 353.85,
      "descricao": "Registro sintético de aluno #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1",
      "email": "ana.aluno1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "ALU-5179",
      "nome": "Bruno Aluno",
      "status": "cancelado",
      "valor": 481.79,
      "descricao": "Registro sintético de aluno #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1",
      "email": "bruno.aluno2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "ALU-8796",
      "nome": "Carla Aluno",
      "status": "ativo",
      "valor": 217.96,
      "descricao": "Registro sintético de aluno #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1",
      "email": "carla.aluno3@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 4,
      "codigo": "ALU-8392",
      "nome": "Diego Aluno",
      "status": "ativo",
      "valor": 343.92,
      "descricao": "Registro sintético de aluno #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1",
      "email": "diego.aluno4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "ALU-2219",
      "nome": "Elena Aluno",
      "status": "cancelado",
      "valor": 372.19,
      "descricao": "Registro sintético de aluno #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1",
      "email": "elena.aluno5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "ALU-3662",
      "nome": "Fábio Aluno",
      "status": "concluido",
      "valor": 166.62,
      "descricao": "Registro sintético de aluno #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1",
      "email": "fábio.aluno6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "ALU-7897",
      "nome": "Gisele Aluno",
      "status": "pendente",
      "valor": 148.97,
      "descricao": "Registro sintético de aluno #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1",
      "email": "gisele.aluno7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "ALU-9764",
      "nome": "Hugo Aluno",
      "status": "ativo",
      "valor": 147.64,
      "descricao": "Registro sintético de aluno #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1",
      "email": "hugo.aluno8@exemplo.local",
      "papel": "admin"
    }
  ],
  "curso": [
    {
      "id": 1,
      "codigo": "CUR-3835",
      "nome": "Ana Curso",
      "status": "cancelado",
      "valor": 408.35,
      "descricao": "Registro sintético de curso #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
    },
    {
      "id": 2,
      "codigo": "CUR-1463",
      "nome": "Bruno Curso",
      "status": "cancelado",
      "valor": 84.63,
      "descricao": "Registro sintético de curso #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
    },
    {
      "id": 3,
      "codigo": "CUR-4395",
      "nome": "Carla Curso",
      "status": "cancelado",
      "valor": 253.95,
      "descricao": "Registro sintético de curso #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
    },
    {
      "id": 4,
      "codigo": "CUR-8471",
      "nome": "Diego Curso",
      "status": "cancelado",
      "valor": 64.71,
      "descricao": "Registro sintético de curso #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
    },
    {
      "id": 5,
      "codigo": "CUR-7589",
      "nome": "Elena Curso",
      "status": "pendente",
      "valor": 185.89,
      "descricao": "Registro sintético de curso #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
    },
    {
      "id": 6,
      "codigo": "CUR-7066",
      "nome": "Fábio Curso",
      "status": "concluido",
      "valor": 190.66,
      "descricao": "Registro sintético de curso #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
    },
    {
      "id": 7,
      "codigo": "CUR-3549",
      "nome": "Gisele Curso",
      "status": "pendente",
      "valor": 165.49,
      "descricao": "Registro sintético de curso #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
    },
    {
      "id": 8,
      "codigo": "CUR-7527",
      "nome": "Hugo Curso",
      "status": "cancelado",
      "valor": 455.27,
      "descricao": "Registro sintético de curso #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
    }
  ],
  "matricula": [
    {
      "id": 1,
      "codigo": "MAT-2842",
      "nome": "Ana Matricula",
      "status": "concluido",
      "valor": 328.42,
      "descricao": "Registro sintético de matricula #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
    },
    {
      "id": 2,
      "codigo": "MAT-3637",
      "nome": "Bruno Matricula",
      "status": "pendente",
      "valor": 296.37,
      "descricao": "Registro sintético de matricula #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
    },
    {
      "id": 3,
      "codigo": "MAT-1462",
      "nome": "Carla Matricula",
      "status": "concluido",
      "valor": 404.62,
      "descricao": "Registro sintético de matricula #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
    },
    {
      "id": 4,
      "codigo": "MAT-4747",
      "nome": "Diego Matricula",
      "status": "cancelado",
      "valor": 477.47,
      "descricao": "Registro sintético de matricula #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
    },
    {
      "id": 5,
      "codigo": "MAT-4403",
      "nome": "Elena Matricula",
      "status": "cancelado",
      "valor": 244.03,
      "descricao": "Registro sintético de matricula #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
    },
    {
      "id": 6,
      "codigo": "MAT-3689",
      "nome": "Fábio Matricula",
      "status": "pendente",
      "valor": 216.89,
      "descricao": "Registro sintético de matricula #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
    },
    {
      "id": 7,
      "codigo": "MAT-3176",
      "nome": "Gisele Matricula",
      "status": "ativo",
      "valor": 281.76,
      "descricao": "Registro sintético de matricula #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
    },
    {
      "id": 8,
      "codigo": "MAT-9176",
      "nome": "Hugo Matricula",
      "status": "ativo",
      "valor": 141.76,
      "descricao": "Registro sintético de matricula #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
    }
  ],
  "avaliacao": [
    {
      "id": 1,
      "codigo": "AVA-5699",
      "nome": "Ana Avaliacao",
      "status": "cancelado",
      "valor": 286.99,
      "descricao": "Registro sintético de avaliacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
    },
    {
      "id": 2,
      "codigo": "AVA-4438",
      "nome": "Bruno Avaliacao",
      "status": "concluido",
      "valor": 414.38,
      "descricao": "Registro sintético de avaliacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
    },
    {
      "id": 3,
      "codigo": "AVA-9853",
      "nome": "Carla Avaliacao",
      "status": "pendente",
      "valor": 278.53,
      "descricao": "Registro sintético de avaliacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
    },
    {
      "id": 4,
      "codigo": "AVA-4811",
      "nome": "Diego Avaliacao",
      "status": "cancelado",
      "valor": 338.11,
      "descricao": "Registro sintético de avaliacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
    },
    {
      "id": 5,
      "codigo": "AVA-3849",
      "nome": "Elena Avaliacao",
      "status": "pendente",
      "valor": 78.49,
      "descricao": "Registro sintético de avaliacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
    },
    {
      "id": 6,
      "codigo": "AVA-7797",
      "nome": "Fábio Avaliacao",
      "status": "pendente",
      "valor": 367.97,
      "descricao": "Registro sintético de avaliacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
    },
    {
      "id": 7,
      "codigo": "AVA-7604",
      "nome": "Gisele Avaliacao",
      "status": "ativo",
      "valor": 136.04,
      "descricao": "Registro sintético de avaliacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
    },
    {
      "id": 8,
      "codigo": "AVA-2651",
      "nome": "Hugo Avaliacao",
      "status": "cancelado",
      "valor": 456.51,
      "descricao": "Registro sintético de avaliacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-3ac2962db1"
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

@app.get("/v1/alunos")
def list_alunos(limit: int = 50):
    rows = STORE.get("aluno", [])
    return {"items": rows[: max(1, min(limit, 200))], "total": len(rows),
            "synthetic": True}

@app.get("/v1/alunos/{item_id}")
def get_aluno(item_id: int):
    for row in STORE.get("aluno", []):
        if int(row.get("id", -1)) == int(item_id):
            return row
    return JSONResponse(
        status_code=404, media_type="application/problem+json",
        content={"type": "about:blank", "title": "Not Found", "status": 404,
                 "instance": "/v1/alunos/" + str(item_id)},
    )

@app.get("/v1/cursos")
def list_cursos(limit: int = 50):
    rows = STORE.get("curso", [])
    return {"items": rows[: max(1, min(limit, 200))], "total": len(rows),
            "synthetic": True}

@app.get("/v1/cursos/{item_id}")
def get_curso(item_id: int):
    for row in STORE.get("curso", []):
        if int(row.get("id", -1)) == int(item_id):
            return row
    return JSONResponse(
        status_code=404, media_type="application/problem+json",
        content={"type": "about:blank", "title": "Not Found", "status": 404,
                 "instance": "/v1/cursos/" + str(item_id)},
    )

@app.get("/v1/matriculas")
def list_matriculas(limit: int = 50):
    rows = STORE.get("matricula", [])
    return {"items": rows[: max(1, min(limit, 200))], "total": len(rows),
            "synthetic": True}

@app.get("/v1/matriculas/{item_id}")
def get_matricula(item_id: int):
    for row in STORE.get("matricula", []):
        if int(row.get("id", -1)) == int(item_id):
            return row
    return JSONResponse(
        status_code=404, media_type="application/problem+json",
        content={"type": "about:blank", "title": "Not Found", "status": 404,
                 "instance": "/v1/matriculas/" + str(item_id)},
    )

@app.get("/v1/avaliacaos")
def list_avaliacaos(limit: int = 50):
    rows = STORE.get("avaliacao", [])
    return {"items": rows[: max(1, min(limit, 200))], "total": len(rows),
            "synthetic": True}

@app.get("/v1/avaliacaos/{item_id}")
def get_avaliacao(item_id: int):
    for row in STORE.get("avaliacao", []):
        if int(row.get("id", -1)) == int(item_id):
            return row
    return JSONResponse(
        status_code=404, media_type="application/problem+json",
        content={"type": "about:blank", "title": "Not Found", "status": 404,
                 "instance": "/v1/avaliacaos/" + str(item_id)},
    )

