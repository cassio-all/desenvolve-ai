"""Gerador de back-end **por projeto** (FastAPI) — implementa o OpenAPI do domínio.

Produz o `main.py` da app: CRUD por entidade (list/create/get/update/delete) sobre o
seed, com **validação das regras de negócio** (campos obrigatórios, `valor > 0`) e erros
em `application/problem+json` (RFC 9457). Sem stubs `{"ok": true, "hint": ...}`.

Persistência em memória a partir do `seed.json` (ou do seed embutido) — escritas mutam o
STORE, então uma criação aparece na listagem seguinte.
"""

from __future__ import annotations

import json
from typing import Any

_HEAD = '''\
"""Backend gerado por projeto (FastAPI) — CRUD do domínio sobre o seed.

Implementa o contrato: list/create/get/update/delete por entidade, com validação das
regras de negócio (obrigatórios, valor > 0) e erros em application/problem+json.
"""
from __future__ import annotations

import hashlib
import hmac
import json
import re
import secrets
from pathlib import Path

from fastapi import FastAPI, Header, Response
from fastapi.responses import JSONResponse
'''

_RUNTIME = '''

def _load_store():
    """STORE em memória: prefere seed.json co-localizado; senão usa o seed embutido."""
    path = Path(__file__).with_name("seed.json")
    if path.is_file():
        try:
            payload = json.loads(path.read_text(encoding="utf-8"))
            data = payload.get("data") or payload
            if isinstance(data, dict):
                return {k: [dict(r) for r in v] for k, v in data.items()}
        except Exception:
            pass
    return {k: [dict(r) for r in v] for k, v in _SEED_EMBEDDED.items()}


STORE = _load_store()
_SEQ = {e: max([int(r.get("id", 0)) for r in STORE.get(e, [])] + [0]) for e, _ in ENTITY_SLUGS}


def _problem(status, title, detail=None, **extra):
    body = {"type": "about:blank", "title": title, "status": status}
    if detail:
        body["detail"] = detail
    body.update(extra)
    return JSONResponse(status_code=status, media_type="application/problem+json", content=body)


def _validate(entity, payload):
    """Aplica as regras de negócio da entidade (obrigatórios + valor > 0)."""
    rules = _VALIDATION.get(entity, {})
    errors = []
    for f in rules.get("required", []):
        if payload.get(f) in (None, ""):
            errors.append({"field": f, "reason": "obrigatório"})
    for f in rules.get("positive", []):
        v = payload.get(f)
        if v not in (None, ""):
            try:
                if float(v) <= 0:
                    errors.append({"field": f, "reason": "deve ser maior que zero"})
            except (TypeError, ValueError):
                errors.append({"field": f, "reason": "valor numérico inválido"})
    return errors


@app.exception_handler(Exception)
async def _oops(request, exc):
    return _problem(500, "Internal Server Error", instance=str(request.url.path))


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


# ---- Autenticação e usuários (gerado; in-memory, demonstração) ----
# Senha com hash adaptativo (scrypt, stdlib — sem dependência extra). Sessão por token opaco.
# O PRIMEIRO usuário registrado vira administrador (habilita a gestão de usuários).
_USERS = {}       # email -> {id, email, password_hash, display_name, role, disabled}
_SESSIONS = {}    # token -> email
_USER_SEQ = 0
_EMAIL_RE = re.compile(r"^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$")


def _hash_pw(plain):
    salt = secrets.token_bytes(16)
    dk = hashlib.scrypt(plain.encode("utf-8"), salt=salt, n=16384, r=8, p=1, dklen=32)
    return "scrypt$16384$8$1$" + salt.hex() + "$" + dk.hex()


def _verify_pw(plain, hashed):
    try:
        _, n, r, p, salt_hex, dk_hex = hashed.split("$")
        dk = hashlib.scrypt(plain.encode("utf-8"), salt=bytes.fromhex(salt_hex),
                            n=int(n), r=int(r), p=int(p), dklen=len(dk_hex) // 2)
        return hmac.compare_digest(dk.hex(), dk_hex)
    except Exception:
        return False


def _weak_pw(password):
    return (len(password) < 8 or not re.search(r"[A-Za-z]", password)
            or not re.search(r"\\d", password))


def _public_user(u):
    return {"id": u["id"], "email": u["email"], "displayName": u.get("display_name", ""),
            "role": u.get("role", "user"), "disabled": bool(u.get("disabled"))}


def _bearer(authorization):
    if not authorization or not authorization.lower().startswith("bearer "):
        return None
    email = _SESSIONS.get(authorization[7:].strip())
    if not email:
        return None
    u = _USERS.get(email)
    if not u or u.get("disabled"):
        return None
    return u


def _new_session(email):
    token = secrets.token_urlsafe(32)
    _SESSIONS[token] = email
    return token


@app.post("/v1/auth/register", status_code=201)
def _auth_register(payload: dict):
    global _USER_SEQ
    email = (payload.get("email") or "").strip().lower()
    password = payload.get("password") or ""
    if not _EMAIL_RE.match(email):
        return _problem(422, "Unprocessable Content", "e-mail inválido")
    if _weak_pw(password):
        return _problem(422, "Unprocessable Content", "senha fraca (mín. 8, letras e números)")
    if email in _USERS:
        return _problem(409, "Conflict", "e-mail já cadastrado")
    _USER_SEQ += 1
    role = "admin" if not _USERS else "user"
    u = {"id": _USER_SEQ, "email": email, "password_hash": _hash_pw(password),
         "display_name": (payload.get("displayName") or payload.get("name") or "").strip(),
         "role": role, "disabled": False}
    _USERS[email] = u
    return {"token": _new_session(email), "user": _public_user(u)}


@app.post("/v1/auth/login")
def _auth_login(payload: dict):
    email = (payload.get("email") or "").strip().lower()
    u = _USERS.get(email)
    if not u or u.get("disabled") or not _verify_pw(payload.get("password") or "", u["password_hash"]):
        return _problem(401, "Unauthorized", "credenciais inválidas")
    return {"token": _new_session(email), "user": _public_user(u)}


@app.post("/v1/auth/logout", status_code=204)
def _auth_logout(authorization: str = Header(default=None)):
    if authorization and authorization.lower().startswith("bearer "):
        _SESSIONS.pop(authorization[7:].strip(), None)
    return Response(status_code=204)


@app.get("/v1/auth/me")
def _auth_me(authorization: str = Header(default=None)):
    u = _bearer(authorization)
    if not u:
        return _problem(401, "Unauthorized", "autenticação necessária")
    return _public_user(u)


def _require_admin(authorization):
    u = _bearer(authorization)
    if not u:
        return None, _problem(401, "Unauthorized", "autenticação necessária")
    if u.get("role") != "admin":
        return None, _problem(403, "Forbidden", "somente administradores")
    return u, None


def _find_user(user_id):
    for x in _USERS.values():
        if int(x["id"]) == user_id:
            return x
    return None


@app.get("/v1/users")
def _users_list(authorization: str = Header(default=None)):
    _u, err = _require_admin(authorization)
    if err:
        return err
    return {"items": [_public_user(x) for x in _USERS.values()], "total": len(_USERS)}


@app.post("/v1/users", status_code=201)
def _users_create(payload: dict, authorization: str = Header(default=None)):
    global _USER_SEQ
    _u, err = _require_admin(authorization)
    if err:
        return err
    email = (payload.get("email") or "").strip().lower()
    password = payload.get("password") or ""
    if not _EMAIL_RE.match(email):
        return _problem(422, "Unprocessable Content", "e-mail inválido")
    if _weak_pw(password):
        return _problem(422, "Unprocessable Content", "senha fraca (mín. 8, letras e números)")
    if email in _USERS:
        return _problem(409, "Conflict", "e-mail já cadastrado")
    _USER_SEQ += 1
    role = payload.get("role") if payload.get("role") in ("admin", "user") else "user"
    nu = {"id": _USER_SEQ, "email": email, "password_hash": _hash_pw(password),
          "display_name": (payload.get("displayName") or "").strip(),
          "role": role, "disabled": False}
    _USERS[email] = nu
    return _public_user(nu)


@app.patch("/v1/users/{user_id}")
def _users_update(user_id: int, payload: dict, authorization: str = Header(default=None)):
    admin, err = _require_admin(authorization)
    if err:
        return err
    tgt = _find_user(user_id)
    if not tgt:
        return _problem(404, "Not Found", instance="/v1/users/" + str(user_id))
    if "displayName" in payload:
        tgt["display_name"] = (payload.get("displayName") or "").strip()
    if payload.get("role") in ("admin", "user"):
        tgt["role"] = payload["role"]
    if payload.get("password"):
        if _weak_pw(payload["password"]):
            return _problem(422, "Unprocessable Content", "senha fraca")
        tgt["password_hash"] = _hash_pw(payload["password"])
    if "disabled" in payload:
        tgt["disabled"] = bool(payload["disabled"])
    return _public_user(tgt)


@app.delete("/v1/users/{user_id}", status_code=204)
def _users_delete(user_id: int, authorization: str = Header(default=None)):
    admin, err = _require_admin(authorization)
    if err:
        return err
    if int(admin["id"]) == user_id:
        return _problem(400, "Bad Request", "não é possível remover a própria conta")
    tgt = _find_user(user_id)
    if not tgt:
        return _problem(404, "Not Found", instance="/v1/users/" + str(user_id))
    _USERS.pop(tgt["email"], None)
    for t in [t for t, e in _SESSIONS.items() if e == tgt["email"]]:
        _SESSIONS.pop(t, None)
    return Response(status_code=204)


def _register(entity, slug):
    col = "/v1/" + slug + "s"
    item = col + "/{item_id}"

    @app.get(col)
    def _list(limit: int = 50):
        rows = STORE.get(entity, [])
        return {"items": rows[: max(1, min(limit, 200))], "total": len(rows)}

    @app.post(col, status_code=201)
    def _create(payload: dict, response: Response, authorization: str = Header(default=None)):
        if not _bearer(authorization):
            return _problem(401, "Unauthorized", "autenticação necessária")
        errors = _validate(entity, payload)
        if errors:
            return _problem(422, "Unprocessable Content", "validação falhou", errors=errors)
        _SEQ[entity] += 1
        row = {"id": _SEQ[entity]}
        row.update({k: v for k, v in payload.items() if k != "id"})
        STORE.setdefault(entity, []).append(row)
        response.headers["Location"] = col + "/" + str(row["id"])
        return row

    @app.get(item)
    def _get(item_id: int):
        for r in STORE.get(entity, []):
            if int(r.get("id", -1)) == item_id:
                return r
        return _problem(404, "Not Found", instance=col + "/" + str(item_id))

    @app.patch(item)
    def _update(item_id: int, payload: dict, authorization: str = Header(default=None)):
        if not _bearer(authorization):
            return _problem(401, "Unauthorized", "autenticação necessária")
        for r in STORE.get(entity, []):
            if int(r.get("id", -1)) == item_id:
                r.update({k: v for k, v in payload.items() if k != "id"})
                return r
        return _problem(404, "Not Found", instance=col + "/" + str(item_id))

    @app.delete(item, status_code=204)
    def _delete(item_id: int, authorization: str = Header(default=None)):
        if not _bearer(authorization):
            return _problem(401, "Unauthorized", "autenticação necessária")
        rows = STORE.get(entity, [])
        for i, r in enumerate(rows):
            if int(r.get("id", -1)) == item_id:
                rows.pop(i)
                return Response(status_code=204)
        return _problem(404, "Not Found", instance=col + "/" + str(item_id))


for _name, _slug in ENTITY_SLUGS:
    _register(_name, _slug)
'''


def _embed(obj: Any) -> str:
    """Serializa em JSON e embute como json.loads(r'''...''') — round-trip robusto."""
    return "json.loads(r'''" + json.dumps(obj, ensure_ascii=False) + "''')"


def build_validation(domain_model: dict[str, Any]) -> dict[str, dict]:
    """Regras por entidade (obrigatórios + campos > 0) a partir do domain-model."""
    out: dict[str, dict] = {}
    for ent in (domain_model or {}).get("entities", []):
        fields = ent.get("fields", [])
        required = [f["name"] for f in fields if f.get("required")]
        positive = [f["name"] for f in fields if f["name"] == "valor"]
        out[ent["name"]] = {"required": required, "positive": positive}
    return out


_SERVE = '''\
"""Sobe a aplicação inteira (backend + frontend) em uma única porta.

    cd app
    pip install -r backend/requirements.txt
    uvicorn serve:app --host 127.0.0.1 --port 8000
    # abra http://127.0.0.1:8000

Monta o backend em /api e serve o frontend estático em / (o front consome
`location.pathname + '/api'`, então tudo funciona sob a mesma origem).
"""
from __future__ import annotations

from pathlib import Path

from fastapi import FastAPI
from fastapi.staticfiles import StaticFiles

from backend.main import app as backend_app

app = FastAPI(title="Aplicação (backend + frontend)")
app.mount("/api", backend_app)
app.mount("/", StaticFiles(directory=str(Path(__file__).parent / "frontend"), html=True))
'''


def render_serve() -> str:
    """`serve.py` da app: compõe backend (/api) + frontend (/) para rodar standalone."""
    return _SERVE


def render_backend(entity_slugs: list[tuple[str, str]], seed_records: dict[str, list[dict]],
                   validation: dict[str, dict], title: str = "App gerada") -> str:
    """Código-fonte do `main.py` da app (FastAPI + CRUD do domínio)."""
    return (
        _HEAD
        + "\napp = FastAPI(title=" + repr(title) + ")\n\n"
        + "_SEED_EMBEDDED = " + _embed(seed_records) + "\n"
        + "_VALIDATION = " + _embed(validation) + "\n"
        + "ENTITY_SLUGS = " + _embed([list(t) for t in entity_slugs]) + "\n"
        + _RUNTIME
    )
