"""Contrato de navegação da app (`app-contract.json`) — a máquina de navegação real.

Amarra **telas ↔ API**: `entry_screen`, `screens` (hub/list/form/confirm/error), `binds`
(`on:mount` GET / `on:submit` POST com `success_to`/`error_to`) e `transitions`. É a fonte
da verdade consumida pelo front gerado (agente 08). Derivado do `03-ux-journey.json` (03),
do `domain-model.json` (06) e das operações do OpenAPI (07).
"""

from __future__ import annotations

from typing import Any

_INPUT_TYPE = {"number": "number", "integer": "number", "date": "date",
               "email": "email", "boolean": "checkbox"}


def _input_type(field_type: str) -> str:
    return _INPUT_TYPE.get(field_type, "text")


def _screen_type(kind: str) -> str:
    # 'auth' é tipo próprio: o front gerado trata login/registro por um gate fixo e NÃO
    # renderiza a tela de auth do contrato como navegação (evita tela inerte duplicada).
    return {"auth": "auth", "list": "list", "generic": "list",
            "create": "form", "detail": "detail"}.get(kind, "hub")


def _aligned_fields(domain_model: dict, entity: str) -> list[dict]:
    """Campos graváveis do domain-model da entidade (alinhados ao backend; obrigatórios 1º)."""
    by_name = {e["name"]: e.get("fields", []) for e in (domain_model or {}).get("entities", [])}
    writable = [f for f in by_name.get(entity, []) if f.get("name") != "id"]
    required = [f for f in writable if f.get("required")]
    optional = [f for f in writable if not f.get("required")]
    return (required + optional)[:5]


def build_app_contract(project_id: str, screens: list[dict], domain_model: dict,
                       primary_entity: str) -> dict[str, Any]:
    """Monta o contrato de navegação a partir das telas do journey + domínio."""
    entity = primary_entity or "registro"
    dm_fields = _aligned_fields(domain_model, entity)

    out: list[dict] = []
    entry: str | None = None
    first_list: str | None = None
    form_id: str | None = None

    for s in screens:
        kind = s.get("kind", "generic")
        sid = s.get("id") or "tela"
        stype = _screen_type(kind)
        if entry is None and stype != "auth":
            entry = sid   # a entrada é a 1ª tela navegável (auth é tratada pelo gate fixo)
        cs: dict[str, Any] = {"id": sid, "title": s.get("name") or sid, "type": stype,
                              "purpose": s.get("purpose", ""), "binds": []}
        calls = s.get("api_calls", []) or []

        if stype == "form":
            form_id = sid
            fields = dm_fields or (s.get("forms") or [{}])[0].get("fields", [])
            cs["fields"] = [{"name": f["name"],
                             "label": f["name"].replace("_", " ").capitalize(),
                             "type": _input_type(f.get("type", "string")),
                             "required": bool(f.get("required"))} for f in fields]
            post = next((c for c in calls if c.get("method") == "POST"), None)
            if post:
                cs["binds"].append({"on": "submit", "method": "POST", "path": post["path"],
                                    "body_from": "form", "success_to": "confirm",
                                    "error_to": "error"})
        elif stype == "list":
            if first_list is None:
                first_list = sid
            get = next((c for c in calls if c.get("method") == "GET"
                        and "{" not in c.get("path", "")), None)
            if get:
                cs["binds"].append({"on": "mount", "method": "GET", "path": get["path"],
                                    "map_to": "rows"})
        elif stype == "detail":
            get = next((c for c in calls if c.get("method") == "GET"
                        and "{" in c.get("path", "")), None)
            if get:
                cs["binds"].append({"on": "mount", "method": "GET", "path": get["path"],
                                    "map_to": "item"})
        out.append(cs)

    has_form = form_id is not None
    if has_form:
        out.append({"id": "confirm", "title": "Tudo certo", "type": "confirm",
                    "purpose": f"{entity.capitalize()} registrado com sucesso.", "binds": []})
        out.append({"id": "error", "title": "Algo deu errado", "type": "error",
                    "purpose": "Revise os dados e tente novamente.", "binds": []})

    ids = {s["id"] for s in out}
    trans: list[dict] = []

    def add(frm: str | None, to: str | None, trigger: str) -> None:
        if frm and to and to in ids and not any(
                t["from"] == frm and t["to"] == to for t in trans):
            trans.append({"from": frm, "to": to, "trigger": trigger})

    for s in screens:
        for nxt in s.get("next_screens", []) or []:
            add(s.get("id"), nxt, "cta_next")
    back_to = first_list or entry
    if has_form:
        add("confirm", back_to, "cta_back")
        add("error", form_id, "cta_retry")
        add(entry, form_id, "cta_create")
    if first_list:
        add(entry, first_list, "cta_list")
    add("*", entry, "brand")

    return {
        "project_id": project_id,
        "base_path": f"/apps/{project_id}",
        "api_prefix": f"/apps/{project_id}/api",
        "entry_screen": entry or "home",
        "primary_entity": entity,
        "screens": out,
        "transitions": trans,
    }


def validate_contract(contract: dict) -> list[str]:
    """Invariantes do §1.1: entry existe; success/error_to e paths dos binds coerentes."""
    ids = {s["id"] for s in contract.get("screens", [])}
    problems: list[str] = []
    if contract.get("entry_screen") not in ids:
        problems.append(f"entry_screen '{contract.get('entry_screen')}' não existe")
    for s in contract.get("screens", []):
        for b in s.get("binds", []):
            for key in ("success_to", "error_to"):
                if b.get(key) and b[key] not in ids:
                    problems.append(f"{s['id']}: {key}='{b[key]}' não existe")
            if not (b.get("path") or "").startswith("/"):
                problems.append(f"{s['id']}: path do bind não é relativo ('{b.get('path')}')")
    for t in contract.get("transitions", []):
        if t["to"] not in ids:
            problems.append(f"transition → '{t['to']}' não existe")
    return problems
