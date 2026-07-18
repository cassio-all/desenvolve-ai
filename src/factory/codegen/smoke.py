"""Smoke E2E mínimo da app gerada (FASE 3.3).

Sobe o backend gerado em processo (TestClient) e verifica o happy path de cada tela
do journey: a rota de listagem responde 2xx, o detalhe responde 2xx e a criação (com
payload derivado do domain-model) responde 2xx. Falha aqui reprova a app (pipeline).

Sem subir servidor nem rede — importa `app/backend/main.py` e usa o TestClient.
"""

from __future__ import annotations

import importlib.util
import json
import re
from pathlib import Path
from typing import Any


def _slug(text: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", (text or "").lower()).strip("-") or "item"


def _sample_value(field_type: str) -> Any:
    return {"number": 10, "integer": 10, "date": "2026-01-01",
            "email": "smoke@example.com", "boolean": True}.get(field_type, "exemplo")


def _required_by_slug(domain_model: dict) -> dict[str, list[tuple[str, str]]]:
    out: dict[str, list[tuple[str, str]]] = {}
    for e in (domain_model or {}).get("entities", []):
        req = [(f["name"], f.get("type", "string")) for f in e.get("fields", [])
               if f.get("required")]
        out[_slug(e["name"])] = req
    return out


def _smoke_auth(client) -> dict[str, str]:
    """Autentica na app gerada (registra o 1º usuário e devolve o header Bearer).

    Apps geradas exigem sessão nas escritas (auth enforçada). Se a app não tiver rotas de
    auth (formato antigo), devolve {} e as escritas seguem sem token.
    """
    body = {"email": "smoke@example.com", "password": "Smoke1234", "displayName": "Smoke"}
    r = client.post("/v1/auth/register", json=body)
    if r.status_code == 201 and isinstance(r.json(), dict) and r.json().get("token"):
        return {"Authorization": "Bearer " + r.json()["token"]}
    r = client.post("/v1/auth/login", json={"email": body["email"], "password": body["password"]})
    if r.status_code == 200 and r.json().get("token"):
        return {"Authorization": "Bearer " + r.json()["token"]}
    return {}


def _load_client(main_py: Path):
    import sys

    from fastapi.testclient import TestClient  # import tardio: dependência da app
    spec = importlib.util.spec_from_file_location(f"smoke_{main_py.parent.parent.name}", main_py)
    mod = importlib.util.module_from_spec(spec)
    prev = sys.dont_write_bytecode
    sys.dont_write_bytecode = True   # não polui a app com __pycache__ durante o smoke
    try:
        spec.loader.exec_module(mod)
    finally:
        sys.dont_write_bytecode = prev
    return TestClient(mod.app)


def _run_backend_checks(ws: Path, client, checks: list[dict], failures: list[str]) -> None:
    """Checks do backend via API (health + api_calls do journey). NÃO exige o frontend."""
    def _record(label: str, status: int) -> None:
        ok = 200 <= status < 300
        checks.append({"call": label, "status": status, "ok": ok})
        if not ok:
            failures.append(f"{label} -> {status}")

    _record("GET /health", client.get("/health").status_code)
    auth = _smoke_auth(client)   # sessão para as escritas (apps geradas exigem auth)

    dm_path = ws / "specs" / "domain-model.json"
    domain_model = json.loads(dm_path.read_text("utf-8")) if dm_path.is_file() else {}
    required_by_slug = _required_by_slug(domain_model)

    journey_path = ws / "artifacts" / "03-ux-journey.json"
    screens = json.loads(journey_path.read_text("utf-8")).get("screens", []) \
        if journey_path.is_file() else []

    for sc in screens:
        if sc.get("kind") == "auth":
            continue
        for call in sc.get("api_calls", []):
            method, path = call.get("method"), call.get("path", "")
            label = f"{method} {path} [{sc.get('id')}]"
            try:
                if "{" in path:                       # detalhe: usa um id do seed
                    resp = client.get(re.sub(r"\{[^}]+\}", "1", path))
                elif method == "POST":
                    slug = (re.match(r"/v1/(.+?)s$", path) or [None, ""])[1]
                    payload = {n: _sample_value(t) for n, t in required_by_slug.get(slug, [])}
                    resp = client.post(path, json=payload, headers=auth)
                elif method == "GET":
                    resp = client.get(path)
                else:
                    continue
            except Exception as exc:  # noqa: BLE001
                checks.append({"call": label, "status": None, "ok": False})
                failures.append(f"{label} -> exceção {exc!r}")
                continue
            _record(label, resp.status_code)


def smoke_backend(workspace: str | Path) -> dict[str, Any]:
    """Smoke SÓ do backend: `main.py` importa/sobe + `GET /health` + api_calls do journey.

    NÃO exige o frontend — usado pelo gate do 09, que roda em PARALELO com o 08 (SMOKE-RACE-001):
    o front pode ainda não existir quando o backend termina, e isso não pode reprovar o backend.
    """
    ws = Path(workspace)
    checks: list[dict[str, Any]] = []
    failures: list[str] = []

    main_py = ws / "app" / "backend" / "main.py"
    if not main_py.is_file():
        failures.append("app/backend/main.py ausente")
        return {"ok": False, "checks": checks, "failures": failures}
    try:
        client = _load_client(main_py)
    except Exception as exc:  # noqa: BLE001 — importar/subir a app é parte do smoke
        failures.append(f"backend não importa/sobe: {exc!r}")
        return {"ok": False, "checks": checks, "failures": failures}

    _run_backend_checks(ws, client, checks, failures)
    return {"ok": not failures, "checks": checks, "failures": failures}


def smoke_e2e(workspace: str | Path) -> dict[str, Any]:
    """Smoke E2E completo: backend (via `smoke_backend`) **+** frontend presente.

    Rodar SÓ depois de 08 e 09 prontos (no gate do QA, agente 10) — nunca no gate do 09,
    que corre em paralelo com o 08. Retorna {ok, checks, failures}.
    """
    ws = Path(workspace)
    result = smoke_backend(ws)
    front = ws / "app" / "frontend" / "index.html"
    if not front.is_file() or not front.read_text(encoding="utf-8").strip():
        result["failures"].insert(0, "app/frontend/index.html ausente ou vazio")
        result["ok"] = False
    return result


def _qa_result(cases: list[dict]) -> dict[str, Any]:
    total = len(cases)
    passed = sum(1 for c in cases if c["ok"])
    failed = total - passed
    return {"cases_total": total, "cases_passed": passed, "cases_failed": failed,
            "verdict": "passed" if (total > 0 and failed == 0) else "failed", "cases": cases}


def run_qa(workspace: str | Path) -> dict[str, Any]:
    """Executa a bateria de QA contra o backend gerado (contrato + regras de negócio).

    Veredito derivado de resultados **reais** (não hardcoded): contrato OpenAPI
    (health/list/get/404) + regras (create válido → 201, obrigatórios → 422, valor>0 → 422).
    """
    ws = Path(workspace)
    cases: list[dict[str, Any]] = []

    def case(name: str, ok: bool) -> None:
        cases.append({"name": name, "ok": bool(ok)})

    main_py = ws / "app" / "backend" / "main.py"
    if not main_py.is_file():
        case("backend/main.py presente", False)
        return _qa_result(cases)
    try:
        client = _load_client(main_py)
    except Exception as exc:  # noqa: BLE001
        case(f"backend importa e sobe ({exc!r})", False)
        return _qa_result(cases)

    case("contrato: GET /health → 200", client.get("/health").status_code == 200)

    # Autenticação da app gerada (quando presente): registro/login e proteção das escritas.
    auth = _smoke_auth(client)
    if auth:
        case("auth: login com credencial válida → 200",
             client.post("/v1/auth/login",
                         json={"email": "smoke@example.com", "password": "Smoke1234"}
                         ).status_code == 200)
        case("auth: login inválido → 401",
             client.post("/v1/auth/login",
                         json={"email": "smoke@example.com", "password": "errada99"}
                         ).status_code == 401)

    dm_path = ws / "specs" / "domain-model.json"
    domain_model = json.loads(dm_path.read_text("utf-8")) if dm_path.is_file() else {}
    for slug, req in _required_by_slug(domain_model).items():
        col = f"/v1/{slug}s"
        case(f"contrato: GET {col} → 200", client.get(col).status_code == 200)
        case(f"contrato: {col}/inexistente → 404",
             client.get(f"{col}/999999").status_code == 404)
        valid = {n: _sample_value(t) for n, t in req}
        if auth:   # escrita protegida: sem token → 401
            case(f"auth: criar {slug} sem sessão → 401",
                 client.post(col, json=valid).status_code == 401)
        case(f"regra: criar {slug} válido → 201",
             client.post(col, json=valid, headers=auth).status_code == 201)
        if req:
            case(f"regra: {slug} sem obrigatórios → 422",
                 client.post(col, json={}, headers=auth).status_code == 422)
        if any(n == "valor" for n, _ in req):
            case(f"regra: {slug} valor>0 → 422",
                 client.post(col, json={**valid, "valor": 0}, headers=auth).status_code == 422)
    return _qa_result(cases)
