"""Materializa specs a partir da submissão (skill generate-spec).

Os templates de `specs/templates/` são **scaffolds ricos autorados pelos agentes** (contêm
centenas de placeholders que exigem raciocínio, ex.: `{{oportunidade_em_uma_frase}}`). Este
gerador NÃO tenta preenchê-los todos por substituição cega — isso produziria `TODO:` em massa
(violando §30). Em vez disso ele:

  1. preenche os placeholders de **identidade** derivávies da submissão
     (`nome_do_projeto`, `entidade`, `identificador_do_projeto`);
  2. **neutraliza** os demais placeholders com um marcador limpo `(pendente)` — nunca deixa
     `{{...}}` cru nem `TODO:` na spec materializada (§30);
  3. insere, logo após o título, um bloco **"Contexto derivado da submissão"** com o conteúdo
     real extraído do business case, da navegação, das restrições e das entidades — de onde os
     agentes especialistas partem para aprofundar o documento canônico.

`validate_specs_inputs` (hard gate G1) continua sendo a fonte de verdade sobre insumos
obrigatórios (problema/navegação/domínio) — inalterada.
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

PLACEHOLDER_RE = re.compile(r"\{\{([^}]+)\}\}")


# --------------------------------------------------------------------------- #
# Extração de conteúdo da submissão                                           #
# --------------------------------------------------------------------------- #
def _screens_from_nav(nav: str) -> list[str]:
    return [ln.strip("-•→ ").strip() for ln in (nav or "").splitlines() if ln.strip()]


# Rótulos que encerram o segmento do "Problema" numa frase corrida do business case.
_BC_SECTION_STOP = re.compile(
    r"\b(?:Proposta de valor|Estrat[ée]gia|Meta|Metas|Benef[íi]cios|Riscos|Roadmap|"
    r"Financeiro|Viabilidade|Evid[êe]ncias)\b"
)


def _segment_after(bc: str, label: str) -> str:
    """Texto após `label:` até o próximo rótulo de seção (frase corrida do BC)."""
    m = re.search(rf"{label}\s*[:\-]\s*(.+)", bc, flags=re.IGNORECASE | re.DOTALL)
    if not m:
        return ""
    return _BC_SECTION_STOP.split(m.group(1), maxsplit=1)[0].strip().rstrip(".").strip()


def _problem(bc: str) -> str:
    return _segment_after(bc, "Problema") or first_meaningful_line(bc)


def _constraints_lines(submission: dict[str, Any]) -> list[str]:
    out: list[str] = []
    for k, v in (submission.get("constraints") or {}).items():
        if k in ("referencias", "texto") or not str(v).strip():
            continue
        out.append(f"{k}: {v}")
    return out


def _candidate_operations(entity: str) -> list[str]:
    e = "".join(w.capitalize() for w in re.split(r"[^a-z0-9]+", entity.lower()) if w) or "Item"
    return [f"list{e}s", f"create{e}", f"get{e}", f"update{e}", f"delete{e}"]


# --------------------------------------------------------------------------- #
# Bloco de contexto derivado (inserido após o título de cada spec)            #
# --------------------------------------------------------------------------- #
def _derived_context(kind: str, submission: dict[str, Any], name: str,
                     entities: list[str], screens: list[str]) -> str:
    bc = (submission.get("business_case") or "").strip()
    kpis = kpi_lines(sentences(bc))
    constraints = _constraints_lines(submission)
    header = ("> **Contexto derivado da submissão** — extraído automaticamente por "
              "`generate-spec`; o documento canônico é aprofundado pelo agente responsável.\n")

    if kind == "business-case.md":
        value = _segment_after(bc, "Proposta de valor")
        lines = [
            f"- **Projeto:** {name}",
            f"- **Problema:** {_problem(bc) or '(pendente)'}",
            f"- **Proposta de valor:** {value or '(pendente)'}",
            f"- **KPIs / metas:** {'; '.join(kpis) if kpis else '(pendente)'}",
            f"- **Restrições:** {'; '.join(constraints) if constraints else '(pendente)'}",
            f"- **Entidades do domínio:** {', '.join(entities) if entities else '(pendente)'}",
        ]
    elif kind == "ui-navigation.md":
        screen_rows = ([f"  {i}. {s}" for i, s in enumerate(screens, 1)]
                       if screens else ["  1. (navegação a ser desenhada pelo agente 03)"])
        happy = " → ".join(screens) if screens else "(a definir)"
        lines = ["- **Telas (da navegação informada):**", *screen_rows,
                 f"- **Caminho feliz:** {happy}"]
    elif kind == "data-spec.md":
        lines = [
            f"- **Entidades:** {', '.join(entities) if entities else '(pendente)'}",
            f"- **Restrições / privacidade:** {'; '.join(constraints) if constraints else '(pendente)'}",
            f"- **Fontes informadas:** {submission.get('data_spec') or '(pendente)'}",
        ]
        if entities:
            lines.append(f"- **Atributos base ({entities[0]}):** "
                         f"{', '.join(entity_fields(entities[0]))}")
    else:  # api-contract.md
        primary = entities[0] if entities else "recurso"
        lines = [
            f"- **Recursos/entidades:** {', '.join(entities) if entities else primary}",
            f"- **Operações candidatas ({primary}):** {', '.join(_candidate_operations(primary))}",
            "- **Erros:** `application/problem+json` (RFC 9457)",
        ]
    return header + "\n" + "\n".join(lines) + "\n"


# --------------------------------------------------------------------------- #
# Preenchimento e montagem                                                    #
# --------------------------------------------------------------------------- #
def _fill(template: str, known: dict[str, str]) -> str:
    """Preenche placeholders conhecidos; neutraliza o resto com `(pendente)` (§30 — sem
    `{{...}}` cru nem `TODO:` na spec materializada)."""

    def repl(match: re.Match[str]) -> str:
        key = match.group(1).strip()
        val = known.get(key, "")
        return val.strip() if val.strip() else "(pendente)"

    return PLACEHOLDER_RE.sub(repl, template)


def _insert_after_title(content: str, block: str) -> str:
    lines = content.split("\n")
    for i, ln in enumerate(lines):
        if ln.startswith("# "):
            lines.insert(i + 1, "\n" + block)
            return "\n".join(lines)
    return block + "\n" + content


def generate_specs(
    project_id: str,
    submission: dict[str, Any],
    project_name: str,
) -> tuple[dict[str, str], list[str]]:
    """Gera os quatro arquivos de spec derivados da submissão. Retorna (rel→conteúdo, lacunas).

    `lacunas` reflete insumos obrigatórios ausentes (problema/navegação/domínio) — alinhado a
    `validate_specs_inputs` — NÃO a lista de placeholders do scaffold (que são autorados pelos
    agentes, não lacunas de input do usuário).
    """
    bc = (submission.get("business_case") or "").strip()
    nav = submission.get("navigation_spec", "")
    nav_mode = submission.get("navigation_mode") or infer_navigation_mode(nav)
    entities = infer_entities(submission)
    screens = _screens_from_nav(nav)
    primary = entities[0] if entities else "recurso"

    known = {
        "nome_do_projeto": project_name,
        "identificador_do_projeto": project_id,
        "entidade": primary,
    }

    files: dict[str, str] = {}
    for template_name, out_name in SPEC_MAP.items():
        template = (TEMPLATES_DIR / template_name).read_text(encoding="utf-8")
        filled = _fill(template, known)
        block = _derived_context(template_name, submission, project_name, entities, screens)
        files[f"specs/{out_name}"] = _insert_after_title(filled, block)

    # Lacunas = insumos obrigatórios ausentes (mesma semântica do gate G1).
    gaps: list[str] = []
    if not _problem(bc):
        gaps.append("problema")
    if nav_mode != NAV_MODE_DESIGNED and not screens:
        gaps.append("navegacao")
    if not entities:
        gaps.append("dominio")

    if gaps:
        lines = ["# Lacunas da especificação\n", f"Projeto: `{project_id}`\n",
                 "Insumos obrigatórios ausentes (complementar e reenviar):\n"]
        for i, gap in enumerate(gaps, 1):
            lines.append(f"{i}. {gap}")
        files["specs/gaps.md"] = "\n".join(lines) + "\n"

    return files, gaps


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
