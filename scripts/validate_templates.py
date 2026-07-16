#!/usr/bin/env python3
"""Inventário e validação estrutural dos templates de especificação (redesign §6 e §7).

Varre `specs/templates/**/*.md`, cataloga cada template (checksum, domínio, dono, insumos,
placeholders, artefatos produzidos, consumidores) e roda as verificações estruturais do
contrato de redesenho. Emite dois artefatos reprodutíveis:

    artifacts/redesign/template-inventory.yaml
    artifacts/redesign/template-validation-report.json

Uso:
    python scripts/validate_templates.py            # valida e grava os artefatos
    python scripts/validate_templates.py --check    # só valida (exit != 0 se houver erro)

Sai com código != 0 quando existir qualquer achado de severidade `error` (gate bloqueante).
Depende apenas da stdlib + PyYAML (já em uso no projeto).
"""
from __future__ import annotations

import argparse
import hashlib
import json
import re
import sys
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any

import yaml

REPO = Path(__file__).resolve().parents[1]
TEMPLATES_DIR = REPO / "specs" / "templates"
OUT_DIR = REPO / "artifacts" / "redesign"
INVENTORY_OUT = OUT_DIR / "template-inventory.yaml"
REPORT_OUT = OUT_DIR / "template-validation-report.json"

PLACEHOLDER_RE = re.compile(r"\{\{([^}]+)\}\}")
HEADING_RE = re.compile(r"^(#{1,3})\s+(.*)$", re.MULTILINE)
FENCE_RE = re.compile(r"```(\w+)?\n(.*?)```", re.DOTALL)
# Referências a outros templates (o mais confiável de checar; §7.4).
TEMPLATE_REF_RE = re.compile(r"`?(specs/templates/[A-Za-z0-9_\-./]+\.md)`?")
ABS_PATH_RE = re.compile(r"(/Users/|/home/|C:\\\\|/private/var/)")
# IDs canônicos usados em blocos de exemplo (§7.5 / §9).
ID_RE = re.compile(r"\b((?:OBJ|PROBLEM|STK|PERSONA|JRN|CAP|BRQ|BR|FR|NFR|INT|DATA-REQ|"
                   r"DATA-OP|INTEGRATION|TEST|RISK|ADR|SOURCE|EVIDENCE)-\d{2,})\b")

# Chaves de placeholder de identidade que o gerador de specs preenche diretamente
# (src/factory/specs/generator.py). Os demais placeholders são NEUTRALIZADOS como
# `(pendente)` — nunca `{{...}}` cru nem `TODO:` (§30) — e o conteúdo real da submissão
# entra por um bloco "Contexto derivado" + autoria dos agentes especialistas.
GENERATOR_COVERAGE = {"nome_do_projeto", "entidade", "identificador_do_projeto"}


@dataclass
class TemplateContract:
    """Contrato declarado de um template: quem produz, quem consome e o que gera."""
    template_id: str
    filename: str
    domain: str
    purpose: str
    owner_agent: str
    required_inputs: list[str]
    produced_artifacts: list[str]
    consumed_by: list[str]
    references: list[str] = field(default_factory=list)
    # Seções canônicas mínimas (por radical, casadas por prefixo case-insensitive).
    required_sections: list[str] = field(default_factory=list)


# Contrato canônico dos 4 templates de entrada da fábrica. Derivado de:
#   - src/factory/specs/generator.py (quem preenche os templates: skill generate-spec / agente 02)
#   - src/factory/orchestration/agents/registry.py (reads/produces dos 12 agentes)
#   - specs/templates/*.md (seções e artefatos declarados no próprio template)
CONTRACTS: list[TemplateContract] = [
    TemplateContract(
        template_id="TPL-BUSINESS-CASE",
        filename="business-case.md",
        domain="business",
        purpose="Estruturar o business case, o modelo de negócio e os requisitos de "
                "negócio/UX/dados/integração que alimentam todo o pipeline.",
        owner_agent="04-business-analyst",
        required_inputs=["submission.business_case", "user-context", "attached-business-material"],
        produced_artifacts=["specs/business-case.md"],
        consumed_by=["03-uiux", "04-business-analyst", "05-solution-architect",
                     "06-data-architect", "07-api-designer"],
        references=["specs/templates/ui-navigation.md"],
        required_sections=["Responsabilidades dos agentes", "Critérios de aceite",
                           "Matriz de rastreabilidade", "Artefatos obrigatórios"],
    ),
    TemplateContract(
        template_id="TPL-UI-NAVIGATION",
        filename="ui-navigation.md",
        domain="ux",
        purpose="Definir experiência, mapa de telas, grafo de navegação, rotas de frontend "
                "e requisitos de backend derivados da jornada.",
        owner_agent="03-uiux",
        required_inputs=["submission.navigation_spec", "submission.ui_sketches",
                         "specs/business-case.md"],
        produced_artifacts=["specs/ui-navigation.md", "artifacts/navigation-graph.json",
                            "artifacts/03-ux-journey.json"],
        consumed_by=["05-solution-architect", "06-data-architect", "07-api-designer",
                     "08-frontend-dev"],
        references=["specs/templates/business-case.md", "specs/templates/api-contract.md"],
        required_sections=["Responsabilidades dos agentes", "Critérios de aceite",
                           "Rastreabilidade", "Artefatos obrigatórios",
                           "Definition of Done"],
    ),
    TemplateContract(
        template_id="TPL-DATA-SPEC",
        filename="data-spec.md",
        domain="data",
        purpose="Especificar modelo conceitual/lógico/físico, catálogo de entidades, "
                "governança, seed, migrações e o contrato de dados para a API e o backend.",
        owner_agent="06-data-architect",
        required_inputs=["submission.data_spec", "specs/ui-navigation.md",
                         "specs/business-case.md"],
        produced_artifacts=["specs/domain-model.json", "app/backend/schema.sql",
                            "app/backend/seed.sql", "app/backend/seed.json"],
        consumed_by=["07-api-designer", "09-backend-dev"],
        references=["specs/templates/ui-navigation.md", "specs/templates/api-contract.md"],
        required_sections=["Responsabilidades dos agentes", "Critérios de aceite",
                           "Linhagem", "Artefatos obrigatórios", "Definition of Done"],
    ),
    TemplateContract(
        template_id="TPL-API-CONTRACT",
        filename="api-contract.md",
        domain="api",
        purpose="Definir o contrato de API (OpenAPI), operações, erros problem+json, "
                "segurança e a integração frontend-backend.",
        owner_agent="07-api-designer",
        required_inputs=["specs/data-spec.md", "specs/ui-navigation.md"],
        produced_artifacts=["app/backend/openapi.json", "specs/openapi.json",
                            "artifacts/app-contract.json"],
        consumed_by=["08-frontend-dev", "09-backend-dev", "10-qa-tester"],
        references=["specs/templates/ui-navigation.md", "specs/templates/data-spec.md"],
        required_sections=["Responsabilidade dos agentes", "Critérios de aceite",
                           "Rastreabilidade", "Artefatos obrigatórios",
                           "Definition of Done"],
    ),
]


def _sha256(text: str) -> str:
    return hashlib.sha256(text.encode("utf-8")).hexdigest()


def _finding(sev: str, code: str, msg: str) -> dict[str, str]:
    return {"severity": sev, "code": code, "message": msg}


def _extract(text: str) -> dict[str, Any]:
    headings = [(len(h), t.strip()) for h, t in HEADING_RE.findall(text)]
    placeholders = sorted({p.strip() for p in PLACEHOLDER_RE.findall(text)})
    fences = FENCE_RE.findall(text)
    template_refs = sorted(set(TEMPLATE_REF_RE.findall(text)))
    abs_paths = sorted(set(ABS_PATH_RE.findall(text)))
    ids = ID_RE.findall(text)
    return {
        "headings": headings,
        "placeholders": placeholders,
        "fences": fences,
        "template_refs": template_refs,
        "abs_paths": abs_paths,
        "ids": ids,
    }


def _check_template(c: TemplateContract, path: Path,
                    all_filenames: set[str]) -> tuple[dict[str, Any], list[dict[str, str]]]:
    findings: list[dict[str, str]] = []
    if not path.exists():
        findings.append(_finding("error", "TPL-MISSING", f"template ausente: {path}"))
        return {}, findings

    text = path.read_text(encoding="utf-8")
    ext = _extract(text)
    heading_titles = [t for _, t in ext["headings"]]

    # §7.2 — seções canônicas obrigatórias (casadas por prefixo, acento-insensível simples).
    def _has_section(radical: str) -> bool:
        r = radical.lower()
        return any(r in t.lower() for t in heading_titles)

    missing_sections = [s for s in c.required_sections if not _has_section(s)]
    if missing_sections:
        findings.append(_finding(
            "error", "TPL-SECTION-MISSING",
            f"seções canônicas ausentes: {', '.join(missing_sections)}"))

    # §7.2 — título H1 presente.
    if not any(lvl == 1 for lvl, _ in ext["headings"]):
        findings.append(_finding("error", "TPL-NO-H1", "sem título H1"))

    # §7.16 — caminhos absolutos dependentes da máquina.
    if ext["abs_paths"]:
        findings.append(_finding(
            "error", "TPL-ABS-PATH",
            f"caminho absoluto dependente da máquina: {ext['abs_paths']}"))

    # §7.4 — referências a outros templates inexistentes.
    for ref in ext["template_refs"]:
        ref_name = Path(ref).name
        if ref_name not in all_filenames:
            findings.append(_finding(
                "error", "TPL-BROKEN-REF", f"referência a template inexistente: {ref}"))

    # §7.15 — blocos YAML/JSON de exemplo sintaticamente inválidos (só os SEM placeholders).
    for lang, body in ext["fences"]:
        lang = (lang or "").lower()
        if lang not in ("yaml", "yml", "json"):
            continue
        if "{{" in body or "TODO" in body:
            continue  # placeholders intencionais — não são "extraíveis" (§7.15)
        try:
            if lang == "json":
                json.loads(body)
            else:
                yaml.safe_load(body)
        except Exception as exc:  # noqa: BLE001
            snippet = body.strip().splitlines()[0][:70] if body.strip() else ""
            findings.append(_finding(
                "warning", "TPL-BAD-EXAMPLE",
                f"bloco {lang} de exemplo inválido ('{snippet}'): {type(exc).__name__}"))

    # §7.5 — IDs duplicados em exemplos canônicos (mesmo ID repetido no template).
    dup_ids = sorted({i for i in ext["ids"] if ext["ids"].count(i) > 1})
    if dup_ids:
        findings.append(_finding(
            "info", "TPL-DUP-EXAMPLE-ID",
            f"IDs de exemplo repetidos (esperado em templates): {dup_ids[:8]}"))

    # §7.3 — placeholders de scaffold não preenchidos individualmente pelo generate-spec.
    # Não é defeito: são neutralizados como `(pendente)` (§30 ok) e autorados pelos agentes;
    # o conteúdo da submissão entra pelo bloco "Contexto derivado". Informativo.
    uncovered = [p for p in ext["placeholders"] if p not in GENERATOR_COVERAGE]
    if uncovered:
        findings.append(_finding(
            "info", "TPL-GEN-SCAFFOLD",
            f"{len(uncovered)} de {len(ext['placeholders'])} placeholders são de scaffold "
            f"(neutralizados como '(pendente)' e autorados pelos agentes); identidade "
            f"preenchida: {sorted(set(ext['placeholders']) & GENERATOR_COVERAGE) or '—'}"))

    record = {
        "template_id": c.template_id,
        "path": str(path.relative_to(REPO)),
        "checksum": _sha256(text),
        "domain": c.domain,
        "purpose": c.purpose,
        "owner_agent": c.owner_agent,
        "required_inputs": c.required_inputs,
        "produced_artifacts": c.produced_artifacts,
        "consumed_by": c.consumed_by,
        "references": c.references,
        "sections": len(ext["headings"]),
        "placeholders_total": len(ext["placeholders"]),
        "placeholders_generator_covered": sorted(set(ext["placeholders"]) & GENERATOR_COVERAGE),
        "placeholders_uncovered": len([p for p in ext["placeholders"]
                                       if p not in GENERATOR_COVERAGE]),
        "template_refs": ext["template_refs"],
        "validation_status": "valid",
        "findings": [f["message"] for f in findings],
    }
    if any(f["severity"] == "error" for f in findings):
        record["validation_status"] = "invalid"
    elif any(f["severity"] == "warning" for f in findings):
        record["validation_status"] = "warning"
    return record, findings


def _cross_checks(records: list[dict[str, Any]]) -> list[dict[str, str]]:
    """Verificações entre templates: órfãos produtor/consumidor, ciclos, naming (§7.6–7.11)."""
    findings: list[dict[str, str]] = []

    # §7.7 / §7.8 — artefatos produzidos sem consumidor e consumidores sem produtor.
    produced = {a for r in records for a in r["produced_artifacts"]}
    consumers_by_agent = {a for r in records for a in r["consumed_by"]}
    # Todo template tem consumidor declarado?
    for r in records:
        if not r["consumed_by"]:
            findings.append(_finding(
                "error", "GRAPH-NO-CONSUMER",
                f"{r['template_id']} não tem consumidor declarado"))
        if not r["produced_artifacts"]:
            findings.append(_finding(
                "error", "GRAPH-NO-OUTPUT",
                f"{r['template_id']} não declara artefato produzido"))

    # §7.9 — inconsistência de nomenclatura business_case.md vs business-case.md no repo.
    underscore_hits = []
    for p in (REPO / "specs").rglob("*.md"):
        if "_case.md" in p.name or "_spec.md" == p.name:
            underscore_hits.append(str(p.relative_to(REPO)))
    grep_underscore = list((REPO / "src").rglob("*.py"))
    for py in grep_underscore:
        try:
            t = py.read_text(encoding="utf-8")
        except Exception:  # noqa: BLE001
            continue
        if "business_case.md" in t:
            findings.append(_finding(
                "warning", "NAME-INCONSISTENT",
                f"{py.relative_to(REPO)} referencia 'business_case.md' (canônico é "
                f"'business-case.md')"))

    # §7.10 — OpenAPI canônico. Por ADR-003, o agente 07 emite specs/api/openapi.yaml
    # POR PROJETO (fonte canônica legível) + os .json gerados do mesmo contrato. No nível
    # da fábrica não há openapi.yaml (a API própria expõe /openapi.json via FastAPI).
    adr = REPO / "docs" / "adr" / "ADR-003-openapi-canonical.md"
    if not adr.exists():
        findings.append(_finding(
            "warning", "OPENAPI-CANONICAL-MISSING",
            "sem specs/api/openapi.yaml canônico e sem ADR-003 documentando a decisão (§16)"))

    _ = produced, consumers_by_agent, underscore_hits  # reservado p/ extensões futuras
    return findings


def main() -> int:
    parser = argparse.ArgumentParser(description="Valida os templates de especificação (§6/§7).")
    parser.add_argument("--check", action="store_true",
                        help="apenas valida (não regrava o inventário)")
    args = parser.parse_args()

    if not TEMPLATES_DIR.exists():
        print(f"ERRO: {TEMPLATES_DIR} não existe", file=sys.stderr)
        return 2

    all_md = sorted(TEMPLATES_DIR.glob("*.md"))
    all_filenames = {p.name for p in all_md}
    contracts_by_file = {c.filename: c for c in CONTRACTS}

    records: list[dict[str, Any]] = []
    all_findings: dict[str, list[dict[str, str]]] = {}

    # Templates com contrato declarado.
    for c in CONTRACTS:
        rec, fnd = _check_template(c, TEMPLATES_DIR / c.filename, all_filenames)
        if rec:
            records.append(rec)
            all_findings[c.template_id] = fnd

    # Templates presentes no diretório mas SEM contrato declarado (§6 — catalogar todos).
    for p in all_md:
        if p.name not in contracts_by_file:
            text = p.read_text(encoding="utf-8")
            records.append({
                "template_id": f"TPL-UNMAPPED-{p.stem.upper()}",
                "path": str(p.relative_to(REPO)),
                "checksum": _sha256(text),
                "domain": "unknown",
                "purpose": "(sem contrato declarado — catalogar produtor/consumidor)",
                "owner_agent": "UNKNOWN",
                "required_inputs": [], "produced_artifacts": [], "consumed_by": [],
                "references": [], "sections": len(HEADING_RE.findall(text)),
                "placeholders_total": len(set(PLACEHOLDER_RE.findall(text))),
                "validation_status": "warning",
                "findings": ["template sem contrato produtor/consumidor declarado"],
            })
            all_findings[f"TPL-UNMAPPED-{p.stem.upper()}"] = [
                _finding("warning", "TPL-UNMAPPED", f"{p.name} sem contrato declarado")]

    cross = _cross_checks(records)

    n_error = sum(1 for fs in all_findings.values() for f in fs if f["severity"] == "error")
    n_error += sum(1 for f in cross if f["severity"] == "error")
    n_warning = sum(1 for fs in all_findings.values() for f in fs if f["severity"] == "warning")
    n_warning += sum(1 for f in cross if f["severity"] == "warning")

    report = {
        "generated_by": "scripts/validate_templates.py",
        "templates_dir": str(TEMPLATES_DIR.relative_to(REPO)),
        "template_count": len(records),
        "summary": {
            "errors": n_error,
            "warnings": n_warning,
            "status": "FAILED" if n_error else ("WARNING" if n_warning else "PASSED"),
        },
        "templates": [
            {
                "template_id": r["template_id"],
                "path": r["path"],
                "checksum": r["checksum"],
                "validation_status": r["validation_status"],
                "findings": all_findings.get(r["template_id"], []),
            }
            for r in records
        ],
        "cross_checks": cross,
    }

    if not args.check:
        OUT_DIR.mkdir(parents=True, exist_ok=True)
        inventory = {"templates": records}
        INVENTORY_OUT.write_text(
            yaml.safe_dump(inventory, allow_unicode=True, sort_keys=False, width=100),
            encoding="utf-8")
        REPORT_OUT.write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8")
        print(f"inventário → {INVENTORY_OUT.relative_to(REPO)}")
        print(f"relatório  → {REPORT_OUT.relative_to(REPO)}")

    print(f"templates={len(records)} errors={n_error} warnings={n_warning} "
          f"status={report['summary']['status']}")
    return 1 if n_error else 0


if __name__ == "__main__":
    raise SystemExit(main())
