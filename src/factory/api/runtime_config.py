"""Configuração de runtime editável pelo admin (subconjunto seguro das Settings).

Expõe SÓ parâmetros operacionais não-sensíveis — orçamento FinOps, limites de
concorrência e política de orquestração/roteamento. NUNCA segredos, DSNs, chaves ou
tokens (segurança por design: `deny-by-default` via whitelist explícita).

Os overrides são persistidos em ``data/runtime_config.json`` e aplicados sobre o
singleton ``get_settings()`` — lido por referência pelos consumidores (ex.: FinOps
mantém ``self._s = get_settings()``), então uma alteração tem efeito imediato sem
reiniciar o processo. Os overrides também são reaplicados no boot (main.lifespan).
"""

from __future__ import annotations

import json
import re
from pathlib import Path
from typing import Any

from factory.config import Settings, get_settings

# Cada campo editável referencia uma chave das Settings + metadados para o formulário do
# portal. type ∈ {float, int, bool, enum, string}; min/max para números; choices para enum.
FIELDS: list[dict[str, Any]] = [
    # ---- Orçamento (FinOps) ----
    {"key": "finops_daily_budget_usd", "group": "Orçamento (FinOps)",
     "label": "Orçamento diário (USD)", "type": "float", "min": 0, "max": 100000},
    {"key": "finops_monthly_budget_usd", "group": "Orçamento (FinOps)",
     "label": "Orçamento mensal (USD)", "type": "float", "min": 0, "max": 1000000},
    {"key": "finops_per_project_budget_usd", "group": "Orçamento (FinOps)",
     "label": "Orçamento por projeto (USD)", "type": "float", "min": 0, "max": 100000},
    {"key": "finops_alert_threshold", "group": "Orçamento (FinOps)",
     "label": "Limiar de alerta (0–1)", "type": "float", "min": 0, "max": 1, "step": 0.05},
    # ---- Limites & Concorrência ----
    {"key": "factory_max_parallel_projects", "group": "Limites & Concorrência",
     "label": "Projetos em paralelo (fila)", "type": "int", "min": 1, "max": 64},
    {"key": "factory_max_projects_concurrent", "group": "Limites & Concorrência",
     "label": "Projetos simultâneos (execução)", "type": "int", "min": 1, "max": 64},
    {"key": "factory_max_agents_concurrent", "group": "Limites & Concorrência",
     "label": "Agentes simultâneos por onda", "type": "int", "min": 1, "max": 64},
    {"key": "factory_max_model_calls_concurrent", "group": "Limites & Concorrência",
     "label": "Chamadas de modelo simultâneas", "type": "int", "min": 1, "max": 64},
    {"key": "factory_max_rework_per_project", "group": "Limites & Concorrência",
     "label": "Retrabalho máximo por projeto", "type": "int", "min": 0, "max": 10},
    # ---- Roteamento & Execução ----
    {"key": "factory_orch_mode", "group": "Roteamento & Execução",
     "label": "Modo de orquestração", "type": "enum", "choices": ["sync", "async"]},
    {"key": "factory_agentic_code", "group": "Roteamento & Execução",
     "label": "Geração de código agêntica (online)", "type": "bool"},
    {"key": "factory_rate_limit", "group": "Roteamento & Execução",
     "label": "Rate limit da API (ex.: 60/minute)", "type": "string"},
    {"key": "factory_auth_rate_limit", "group": "Roteamento & Execução",
     "label": "Rate limit de login/registro", "type": "string"},
]

_SPEC: dict[str, dict[str, Any]] = {f["key"]: f for f in FIELDS}
_KEYS: set[str] = set(_SPEC)
_RATE_KEYS = {"factory_rate_limit", "factory_auth_rate_limit"}
_RATE_RE = re.compile(r"^\d+/(second|minute|hour|day)$")
_TRUE = {"1", "true", "on", "yes", "sim"}


def _overrides_path() -> Path:
    return Path(get_settings().data_dir) / "runtime_config.json"


def _coerce(spec: dict[str, Any], value: Any) -> Any:
    """Valida e converte um valor cru para o tipo do campo. Levanta ValueError se inválido."""
    key, t = spec["key"], spec["type"]
    if t == "bool":
        if isinstance(value, bool):
            return value
        if isinstance(value, (int, float)):
            return bool(value)
        return str(value).strip().lower() in _TRUE
    if t == "enum":
        v = str(value)
        if v not in spec["choices"]:
            raise ValueError(f"{key}: valor inválido (use {', '.join(spec['choices'])})")
        return v
    if t == "string":
        v = str(value).strip()
        if not v:
            raise ValueError(f"{key}: não pode ser vazio")
        if key in _RATE_KEYS and not _RATE_RE.match(v):
            raise ValueError(f"{key}: use o formato N/second|minute|hour|day")
        return v
    # numérico (int/float)
    try:
        num: Any = int(value) if t == "int" else float(value)
    except (TypeError, ValueError):
        raise ValueError(f"{key}: valor numérico inválido") from None
    if "min" in spec and num < spec["min"]:
        raise ValueError(f"{key}: deve ser ≥ {spec['min']}")
    if "max" in spec and num > spec["max"]:
        raise ValueError(f"{key}: deve ser ≤ {spec['max']}")
    return num


def load_overrides() -> dict[str, Any]:
    """Lê os overrides persistidos, filtrando chaves fora da whitelist. Tolerante a falhas."""
    path = _overrides_path()
    if not path.exists():
        return {}
    try:
        data = json.loads(path.read_text("utf-8"))
    except (OSError, ValueError):
        return {}
    if not isinstance(data, dict):
        return {}
    return {k: v for k, v in data.items() if k in _KEYS}


def apply_overrides(settings: Settings | None = None,
                    overrides: dict[str, Any] | None = None) -> None:
    """Aplica os overrides sobre o singleton de Settings (efeito imediato nos consumidores).

    Um override inválido no arquivo é ignorado (não derruba o boot)."""
    s = settings or get_settings()
    ov = load_overrides() if overrides is None else overrides
    for key, raw in ov.items():
        spec = _SPEC.get(key)
        if spec is None:
            continue
        try:
            setattr(s, key, _coerce(spec, raw))
        except ValueError:
            continue


def effective_config() -> dict[str, Any]:
    """Config efetiva (schema dos campos + valores atuais da Settings)."""
    s = get_settings()
    return {"fields": FIELDS, "values": {f["key"]: getattr(s, f["key"]) for f in FIELDS}}


def update_config(changes: dict[str, Any]) -> tuple[dict[str, Any], list[str]]:
    """Valida, persiste e aplica alterações. Retorna (config efetiva, chaves alteradas).

    Rejeita corpo vazio e campos fora da whitelist (RFC de rejeição de propriedades
    desconhecidas em requests críticos)."""
    if not isinstance(changes, dict) or not changes:
        raise ValueError("corpo vazio ou inválido")
    unknown = sorted(k for k in changes if k not in _KEYS)
    if unknown:
        raise ValueError(f"campos desconhecidos: {', '.join(unknown)}")
    coerced = {k: _coerce(_SPEC[k], v) for k, v in changes.items()}
    # Persiste o merge dos overrides (escrita atômica).
    merged = {**load_overrides(), **coerced}
    path = _overrides_path()
    path.parent.mkdir(parents=True, exist_ok=True)
    tmp = path.with_name(path.name + ".tmp")
    tmp.write_text(json.dumps(merged, ensure_ascii=False, indent=2), "utf-8")
    tmp.replace(path)
    # Aplica no singleton vivo.
    apply_overrides(get_settings(), coerced)
    return effective_config(), sorted(coerced)
