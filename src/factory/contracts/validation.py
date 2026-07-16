"""Validação de artefatos contra JSON Schema (redesign §21).

Usa `jsonschema` (Draft 2020-12) quando instalado; caso contrário cai para um validador
**mínimo em stdlib** que cobre o subconjunto de palavras-chave usado pelos schemas de
`specs/contracts/` (type, required, properties, items, enum, pattern, minItems, minLength).
Isso permite validar artefatos mesmo em ambiente sem rede (o `jsonschema` continua sendo a
dependência oficial em requirements.txt para produção).

Retorna sempre uma lista de mensagens de erro (`[]` = válido).
"""
from __future__ import annotations

import json
import re
from pathlib import Path
from typing import Any

_CONTRACTS_DIR = Path(__file__).resolve().parents[3] / "specs" / "contracts"


def load_schema(name: str) -> dict[str, Any]:
    """Carrega um schema de specs/contracts/ (aceita nome com ou sem sufixo)."""
    fname = name if name.endswith(".json") else f"{name}.schema.json"
    return json.loads((_CONTRACTS_DIR / fname).read_text(encoding="utf-8"))


def validate_json(data: Any, schema: dict[str, Any]) -> list[str]:
    """Valida `data` contra `schema`. Prefere jsonschema; senão usa o validador interno."""
    try:
        from jsonschema import Draft202012Validator
    except ImportError:
        errors: list[str] = []
        _check(data, schema, "", errors)
        return errors
    v = Draft202012Validator(schema)
    return [f"{'/'.join(map(str, e.path)) or '(raiz)'}: {e.message}"
            for e in sorted(v.iter_errors(data), key=lambda e: list(e.path))]


# --------------------------------------------------------------------------- #
# Validador mínimo (fallback sem jsonschema)                                  #
# --------------------------------------------------------------------------- #
def _type_ok(value: Any, expected: str) -> bool:
    if expected == "object":
        return isinstance(value, dict)
    if expected == "array":
        return isinstance(value, list)
    if expected == "string":
        return isinstance(value, str)
    if expected == "integer":
        return isinstance(value, int) and not isinstance(value, bool)
    if expected == "number":
        return isinstance(value, (int, float)) and not isinstance(value, bool)
    if expected == "boolean":
        return isinstance(value, bool)
    return True  # tipo desconhecido → não bloqueia


def _check(value: Any, schema: dict[str, Any], path: str, errors: list[str]) -> None:
    loc = path or "(raiz)"
    exp = schema.get("type")
    if exp and not _type_ok(value, exp):
        errors.append(f"{loc}: esperado tipo {exp}, veio {type(value).__name__}")
        return

    if exp == "object":
        for req in schema.get("required", []):
            if req not in value:
                errors.append(f"{loc}: campo obrigatório ausente '{req}'")
        for key, subschema in schema.get("properties", {}).items():
            if key in value:
                _check(value[key], subschema, f"{path}/{key}" if path else key, errors)

    elif exp == "array":
        if len(value) < schema.get("minItems", 0):
            errors.append(f"{loc}: mínimo {schema['minItems']} itens, veio {len(value)}")
        item_schema = schema.get("items")
        if isinstance(item_schema, dict):
            for i, item in enumerate(value):
                _check(item, item_schema, f"{path}[{i}]", errors)

    elif exp == "string":
        if len(value) < schema.get("minLength", 0):
            errors.append(f"{loc}: comprimento mínimo {schema['minLength']}")
        pat = schema.get("pattern")
        if pat and not re.search(pat, value):
            errors.append(f"{loc}: '{value}' não casa com o padrão {pat}")

    if "enum" in schema and value not in schema["enum"]:
        errors.append(f"{loc}: '{value}' fora do enum {schema['enum']}")
