"""Materializa specs a partir da submissão (skill generate-spec).

Preenche os templates de `specs/templates/` com conteúdo **derivado da submissão** — o
business case, a navegação, as restrições, os dados e as entidades inferidas do domínio —
em vez de placeholders cegos. Campos genuinamente ausentes viram lacunas rastreadas
(`gaps`); as lacunas em campos **obrigatórios** alimentam `validate_specs_inputs`, que o
pipeline usa para parar em `needs_input` (hard gate G1) antes da engenharia.
"""

from __future__ import annotations

import re
from pathlib import Path
from typing import Any

from factory.data.synthetic import infer_entities
from factory.domain.vocab import (
    entity_fields,
    first_meaningful_line,
    kpi_lines,
    pick,
    sentences,
)
from factory.models.schemas import NAV_MODE_DESIGNED, infer_navigation_mode

TEMPLATES_DIR = Path("specs/templates")

SPEC_MAP = {
    "business-case.md": "business-case.md",
    "ui-navigation.md": "ui-navigation.md",
    "data-spec.md": "data-spec.md",
    "api-contract.md": "api-contract.md",
}

# Campos obrigatórios para a engenharia avançar (hard gate G1). Faltando qualquer um,
# o pipeline deve parar em `needs_input` — não vale gerar app sobre spec vazia.
REQUIRED_INPUTS = ("problema", "navegacao", "dominio")


def _todo(hint: str) -> str:
    return f"TODO: {hint}"


# --------------------------------------------------------------------------- #
# Extração de conteúdo do texto da submissão (primitivas em factory.domain.vocab)
# --------------------------------------------------------------------------- #
def _fill_placeholders(template: str, values: dict[str, str], gaps: list[str]) -> str:
    """Substitui {{chave}} por valor derivado ou TODO (registrando a lacuna)."""

    def repl(match: re.Match[str]) -> str:
        key = match.group(1).strip()
        if key in values and values[key].strip():
            return values[key].strip()
        gaps.append(key)
        return _todo(key)

    return re.sub(r"\{\{([^}]+)\}\}", repl, template)


# --------------------------------------------------------------------------- #
# Valores por spec (derivados da submissão)
# --------------------------------------------------------------------------- #
def _business_case_values(submission: dict[str, Any], name: str) -> dict[str, str]:
    bc = (submission.get("business_case") or "").strip()
    sents = sentences(bc)
    constraints = submission.get("constraints") or {}
    constraint_lines = "\n".join(f"- {k}: {v}" for k, v in constraints.items())

    problem = pick(sents, ("problema", "dor", "ineficiên", "retrabalho", "hoje",
                            "dificuldade", "gargalo")) or first_meaningful_line(bc)
    value = pick(sents, ("proposta de valor", "valor", "benefício", "beneficio",
                          "resolve", "ganho"))
    users = pick(sents, ("usuário", "usuario", "cliente", "persona", "stakeholder",
                          "gestor", "operador", "colaborador", "solicitante"))
    kpis = kpi_lines(sents)
    risks = pick(sents, ("risco", "regulat", "lgpd", "compliance", "segurança", "seguranca"))
    scope_in = ", ".join(
        s.get("screen", "") if isinstance(s, dict) else str(s)
        for s in (submission.get("navigation_spec", "").splitlines()[:3])) or ""

    return {
        "nome_do_projeto": name,
        "Qual dor/ineficiência queremos resolver?": problem or _todo("descrever o problema"),
        "Quem são os usuários e stakeholders?": users or _todo("definir público e stakeholders"),
        "Como a solução gera valor? Qual o ganho mensurável?": value or _todo("proposta de valor"),
        "KPI 1 — ex.: reduzir tempo de ciclo de 10 para 2 dias": (kpis[0] if kpis else _todo("KPI principal")),
        "KPI 2": (kpis[1] if len(kpis) > 1 else _todo("KPI secundário")),
        "...": (scope_in or _todo("detalhar escopo")),
        "ex.: LGPD — mascarar dados pessoais": constraint_lines or _todo("restrições de negócio"),
        "ex.: SLA — aprovação em 24h": (risks or _todo("SLAs e regras operacionais")),
    }


def _screens_from_nav(nav: str) -> list[str]:
    return [ln.strip("-•→ ").strip() for ln in (nav or "").splitlines() if ln.strip()]


def _ui_navigation_values(submission: dict[str, Any], name: str) -> dict[str, str]:
    nav = (submission.get("navigation_spec") or "").strip()
    sketches = submission.get("ui_sketches") or []
    steps = _screens_from_nav(nav)
    screen_list = "\n".join(f"{i}. {s}" for i, s in enumerate(steps, 1)) if steps \
        else _todo("mapa de telas")
    if steps:
        journey_rows = "\n".join(
            f"| {i} | {s} | concluir a etapa | click/submit | confirmação/erro |"
            for i, s in enumerate(steps, 1))
    else:
        journey_rows = f"| 1 | {_todo('tela inicial')} | | | |"
    sketch_ref = ", ".join(sketches) if sketches else _todo("anexar esboços em input/interface/")
    return {
        "nome_do_projeto": name,
        "Tela — objetivo": (steps[0] if steps else _todo("objetivo da tela")),
        "": "",
        "click/submit": "click/submit",
        "...": (" → ".join(steps) if steps else _todo("fluxo feliz")),
        "caminho do esboço em input/": sketch_ref,
        "__screens__": screen_list,
        "__journey__": journey_rows,
    }


def _data_spec_values(submission: dict[str, Any], name: str) -> dict[str, str]:
    data = (submission.get("data_spec") or "").strip()
    constraints = submission.get("constraints") or {}
    privacy = constraints.get("lgpd", constraints.get("LGPD", ""))
    entities = infer_entities(submission)
    entity_rows = "\n".join(
        f"| {e} | id, {', '.join(entity_fields(e))} | estruturado |" for e in entities)
    return {
        "nome_do_projeto": name,
        "ERP, planilhas...": data or _todo("fontes internas"),
        "APIs parceiras...": _todo("fontes externas"),
        "documentos, imagens...": _todo("fontes não estruturadas"),
        "usuario": entities[0] if entities else _todo("entidade principal"),
        "id, nome, email": ", ".join(entity_fields(entities[0])) if entities else _todo("atributos"),
        "3FN": "3FN (modelo transacional das entidades do domínio)",
        "star schema": _todo("modelo analítico"),
        "local | híbrido | nuvem": "local",
        "...": _todo("contratos de dados / SLAs"),
        "LGPD, mascaramento, linhagem": privacy or _todo("governança e privacidade"),
        "__entities__": entity_rows,
    }


def _api_contract_values(submission: dict[str, Any], name: str) -> dict[str, str]:
    entities = infer_entities(submission)
    primary = entities[0] if entities else "recurso"
    return {
        "nome_do_projeto": name,
        "entidade": primary,
        "__entities__": ", ".join(entities),
    }


# --------------------------------------------------------------------------- #
# Renderização (blocos compostos) e montagem
# --------------------------------------------------------------------------- #
def _render_ui_navigation(template: str, values: dict[str, str]) -> str:
    text = template.replace("{{nome_do_projeto}}", values["nome_do_projeto"])
    screens = values.get("__screens__", _todo("mapa de telas"))
    text = re.sub(
        r"1\. \{\{Tela — objetivo\}\}\n2\. \{\{Tela — objetivo\}\}", screens, text)
    journey = values.get("__journey__", "")
    text = re.sub(
        r"\| 1 \| \{\{\}\} \| \{\{\}\} \| click/submit \| \{\{\}\} \|", journey, text)
    gaps: list[str] = []
    return _fill_placeholders(text, values, gaps)


def _render_data_spec(template: str, values: dict[str, str], gaps: list[str]) -> str:
    """Injeta a tabela de entidades derivadas antes do fill de placeholders."""
    rows = values.get("__entities__")
    if rows:
        template = re.sub(
            r"\| \{\{usuario\}\} \| id, nome, email \| estruturado \|", rows, template)
    return _fill_placeholders(template, values, gaps)


def generate_specs(
    project_id: str,
    submission: dict[str, Any],
    project_name: str,
) -> tuple[dict[str, str], list[str]]:
    """Gera os quatro arquivos de spec derivados da submissão. Retorna (rel→conteúdo, lacunas)."""
    gaps: list[str] = []
    files: dict[str, str] = {}

    builders = {
        "business-case.md": (_business_case_values, None),
        "ui-navigation.md": (_ui_navigation_values, _render_ui_navigation),
        "data-spec.md": (_data_spec_values, _render_data_spec),
        "api-contract.md": (_api_contract_values, None),
    }

    for template_name, (values_fn, custom_render) in builders.items():
        template_path = TEMPLATES_DIR / template_name
        template = template_path.read_text(encoding="utf-8")
        values = values_fn(submission, project_name)
        if custom_render is _render_ui_navigation:
            content = custom_render(template, values)
        elif custom_render is _render_data_spec:
            content = custom_render(template, values, gaps)
        else:
            content = _fill_placeholders(template, values, gaps)
        rel = f"specs/{SPEC_MAP[template_name]}"
        files[rel] = content

    seen: set[str] = set()
    unique_gaps: list[str] = []
    for g in gaps:
        if g not in seen:
            seen.add(g)
            unique_gaps.append(g)

    if unique_gaps:
        lines = ["# Lacunas da especificação\n", f"Projeto: `{project_id}`\n"]
        for i, gap in enumerate(unique_gaps, 1):
            lines.append(f"{i}. {gap}")
        files["specs/gaps.md"] = "\n".join(lines) + "\n"

    return files, unique_gaps


def validate_specs_inputs(submission: dict[str, Any]) -> dict[str, Any]:
    """Valida os insumos obrigatórios da submissão (hard gate G1).

    Retorna `{ok, needs_input, missing[]}`. `missing` lista os insumos ausentes entre
    `REQUIRED_INPUTS` — problema (business case), navegação (telas) e domínio (entidades).
    O pipeline usa isto para parar em `needs_input` antes da engenharia (agentes 08–12).
    """
    bc = (submission.get("business_case") or "").strip()
    nav = (submission.get("navigation_spec") or "").strip()
    nav_mode = submission.get("navigation_mode") or infer_navigation_mode(nav)
    missing: list[str] = []

    if len(bc) < 40 or not first_meaningful_line(bc):
        missing.append("problema")
    # Modo designed (nav omitida): a navegação NÃO é insumo obrigatório do usuário — o
    # fluxo será gerado pelo agente 03 (Design). Só exige navegação no modo user_provided.
    if nav_mode != NAV_MODE_DESIGNED and not _screens_from_nav(nav):
        missing.append("navegacao")
    # Domínio: sem data_spec e sem sinais de entidade no BC → só o fallback genérico.
    has_domain = bool((submission.get("data_spec") or "").strip()) or len(bc) >= 120
    if not has_domain:
        missing.append("dominio")

    return {"ok": not missing, "needs_input": bool(missing), "missing": missing}
