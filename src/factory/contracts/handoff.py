"""Contratos tipados de passagem entre agentes (inter-agent handoff).

Materializa o protocolo descrito nas skills 01 (Intake) e 02 (Project Manager):

- `HandoffContract`  — 01 → 02: pacote rico do intake + rastreabilidade, com cada dado
  classificado (fato × inferência × premissa × pendência), decisão e rota.
- `WorkPackageContract` — 02 → agente N: fatia direcionada (objetivo, contexto, insumos,
  saída esperada, critérios de aceite, dependências, escalonamento).
- `ProjectBaseline` — baseline versionada que o 02 estabelece a partir do handoff.

Princípio (não negociável): **inferência nunca vira fato sem evidência/aprovação** — por
isso todo dado sensível carrega `classification` + `confidence` + `source`.

O módulo é **puro** (só Pydantic + stdlib): não importa orquestração nem camadas pesadas,
para ser validável isoladamente. Quem chama (registry) passa os dados já extraídos.
"""

from __future__ import annotations

import re
from enum import Enum
from typing import Any

from pydantic import BaseModel, Field

SCHEMA_VERSION = "1.0.0"


class Classification(str, Enum):
    """Origem/estatuto de um dado — impede converter inferência em fato."""

    confirmed = "confirmed"      # fato com evidência ou aprovação
    inferred = "inferred"        # inferência do intake (marcar sempre)
    assumption = "assumption"    # premissa de planejamento explícita
    pending = "pending"          # aguardando decisão/validação humana
    unknown = "unknown"          # desconhecido (bloqueante se crítico)


class Datum(BaseModel):
    """Um dado rastreável: valor + como sabemos + quão confiante."""

    value: str
    classification: Classification = Classification.inferred
    confidence: float = 0.0
    source: str = ""             # ex.: "business_case", "navigation_spec", "inferência"


class TraceItem(BaseModel):
    """Elo da matriz de rastreabilidade: objetivo↔requisito↔…↔agente responsável."""

    objective: str = ""
    kpi: str = ""
    requirement: str = ""
    rule: str = ""
    risk: str = ""
    acceptance_criterion: str = ""
    owner_agent: str = ""


class IntakePackage(BaseModel):
    """Pacote rico do intake (problema → critérios de aceite)."""

    problem: str = ""
    objectives: list[str] = Field(default_factory=list)
    kpis: list[str] = Field(default_factory=list)
    stakeholders: list[str] = Field(default_factory=list)
    users: list[str] = Field(default_factory=list)
    journeys: list[str] = Field(default_factory=list)
    scope_in: list[str] = Field(default_factory=list)
    scope_out: list[str] = Field(default_factory=list)
    requirements: list[Datum] = Field(default_factory=list)
    business_rules: list[Datum] = Field(default_factory=list)
    nfrs: list[Datum] = Field(default_factory=list)
    data_entities: list[str] = Field(default_factory=list)
    # Entidades tipadas com proveniência (ADR-005 C4): {name, confidence, source, evidence}.
    data_entity_candidates: list[dict[str, Any]] = Field(default_factory=list)
    integrations: list[str] = Field(default_factory=list)
    security: list[str] = Field(default_factory=list)
    constraints: list[str] = Field(default_factory=list)
    risks: list[str] = Field(default_factory=list)
    dependencies: list[str] = Field(default_factory=list)
    assumptions: list[str] = Field(default_factory=list)
    acceptance_criteria: list[str] = Field(default_factory=list)


class HandoffContract(BaseModel):
    """Contrato de passagem 01 Intake → 02 Project Manager."""

    schema_version: str = SCHEMA_VERSION
    project_id: str
    intake_version: str = "1"
    demand_type: str = "new_software"
    current_maturity: str = "L1"
    target_maturity: str = "L3"
    decision: str                                   # approved | needs_more_info | awaiting_user_decision
    recommended_path: str = "proceed"
    objectives: list[str] = Field(default_factory=list)
    scope: list[str] = Field(default_factory=list)
    stakeholders: list[str] = Field(default_factory=list)
    risks: list[str] = Field(default_factory=list)
    dependencies: list[str] = Field(default_factory=list)
    blockers: list[str] = Field(default_factory=list)
    pending_validations: list[str] = Field(default_factory=list)
    inferences: list[Datum] = Field(default_factory=list)
    intake_package: IntakePackage = Field(default_factory=IntakePackage)
    traceability: list[TraceItem] = Field(default_factory=list)
    recommended_agents: list[str] = Field(default_factory=list)
    recommended_skills: list[str] = Field(default_factory=list)


class WorkPackageContract(BaseModel):
    """Contrato de work package 02 → agente N (uma passagem de bastão)."""

    schema_version: str = SCHEMA_VERSION
    project_id: str
    target_agent: str
    objective: str
    context: str = ""
    inputs: list[str] = Field(default_factory=list)          # kinds/artefatos a ler
    scope: list[str] = Field(default_factory=list)
    inferences: list[Datum] = Field(default_factory=list)
    assumptions: list[str] = Field(default_factory=list)
    constraints: list[str] = Field(default_factory=list)
    expected_output: str = ""                                 # kind do artefato esperado
    acceptance_criteria: list[str] = Field(default_factory=list)
    dependencies: list[str] = Field(default_factory=list)     # agent_ids
    risks: list[str] = Field(default_factory=list)
    escalation: str = "Devolver ao 02 (PM) com lacuna, impacto e prioridade."


class BaselineState(str, Enum):
    draft = "draft"
    provisional = "provisional"
    approved = "approved"
    superseded = "superseded"
    closed = "closed"


class ProjectBaseline(BaseModel):
    """Baseline versionada estabelecida pelo 02 a partir do handoff."""

    schema_version: str = SCHEMA_VERSION
    project_id: str
    version: int = 1
    state: BaselineState = BaselineState.provisional
    problem: str = ""
    objectives: list[str] = Field(default_factory=list)
    kpis: list[str] = Field(default_factory=list)
    scope_in: list[str] = Field(default_factory=list)
    scope_out: list[str] = Field(default_factory=list)
    mvp: list[str] = Field(default_factory=list)
    deliverables: list[str] = Field(default_factory=list)
    stakeholders: list[str] = Field(default_factory=list)
    constraints: list[str] = Field(default_factory=list)
    assumptions: list[str] = Field(default_factory=list)
    dependencies: list[str] = Field(default_factory=list)
    risks: list[str] = Field(default_factory=list)
    milestones: list[str] = Field(default_factory=list)
    success_criteria: list[str] = Field(default_factory=list)
    acceptance_criteria: list[str] = Field(default_factory=list)
    intake_version: str = "1"


class HandoffValidation(BaseModel):
    """Resultado da validação de recebimento pelo 02 (skill handoff-and-baseline)."""

    result: str                                   # accepted | conditionally_accepted | returned | blocked
    reasons: list[str] = Field(default_factory=list)
    missing: list[str] = Field(default_factory=list)


# --------------------------------------------------------------------------- #
# Extração (pura) a partir do texto da submissão                               #
# --------------------------------------------------------------------------- #
_BULLET = re.compile(r"^\s*(?:[-*•]|\d+[.)])\s+(.*\S)")


def _lines(text: str) -> list[str]:
    return [ln.strip() for ln in (text or "").splitlines() if ln.strip()]


def _bullets(text: str) -> list[str]:
    out = [m.group(1).strip() for ln in _lines(text) if (m := _BULLET.match(ln))]
    return out


def _first_sentence(text: str, limit: int = 240) -> str:
    t = (text or "").strip()
    if not t:
        return ""
    head = re.split(r"(?<=[.!?])\s", t, maxsplit=1)[0]
    return head[:limit].strip()


def _kpis_from_text(text: str) -> list[str]:
    """Frases com número/%/moeda/prazo — candidatas a KPI/meta (inferidas)."""
    out: list[str] = []
    for ln in _lines(text):
        if re.search(r"(R\$\s?\d|\d+\s?%|\d+\s?(?:dias|horas|min|semanas|meses))", ln):
            out.append(ln[:160])
    return out[:8]


def build_handoff_contract(
    project_id: str,
    submission: dict[str, Any],
    *,
    decision: str,
    suggested_name: str = "",
    entities: list[str] | None = None,
    entity_candidates: list[dict[str, Any]] | None = None,
    navigation_mode: str = "",
    demand_type: str = "new_software",
    recommended_skills: list[str] | None = None,
    blockers: list[str] | None = None,
    pending_validations: list[str] | None = None,
) -> HandoffContract:
    """Constrói o handoff-contract a partir da submissão.

    Tudo que não é fornecido explicitamente pelo solicitante é marcado como `inferred`
    (confiança baixa) — o 02 decide o que promover a baseline confirmada.
    """
    bc = str(submission.get("business_case", "") or "")
    nav = str(submission.get("navigation_spec", "") or "")
    refs = submission.get("references") or []
    entities = entities or []
    entity_candidates = entity_candidates or []
    recommended_skills = recommended_skills or []

    problem = _first_sentence(bc)
    objectives = _bullets(bc)[:6] or ([_lines(bc)[0]] if _lines(bc) else [])
    kpis = _kpis_from_text(bc)
    scope = _bullets(nav)[:12] or _lines(nav)[:12]

    intake_pkg = IntakePackage(
        problem=problem,
        objectives=objectives,
        kpis=kpis,
        users=["usuário final (inferido)"] if bc else [],
        journeys=scope,
        scope_in=scope,
        data_entities=entities,
        data_entity_candidates=entity_candidates,
        requirements=[
            Datum(value=o, classification=Classification.inferred, confidence=0.4,
                  source="business_case")
            for o in objectives
        ],
        nfrs=[
            Datum(value=n, classification=Classification.inferred, confidence=0.3,
                  source="inferência (default de fábrica)")
            for n in ("Autenticação obrigatória", "Responsivo (desktop+mobile)",
                      "Observabilidade e auditoria")
        ],
        integrations=[str(r) for r in refs][:10],
        acceptance_criteria=[f"Atende ao objetivo: {o}" for o in objectives[:5]],
    )

    inferences = [
        Datum(value=f"Nome sugerido: {suggested_name}", classification=Classification.inferred,
              confidence=0.5, source="heurística de nome"),
    ]
    if navigation_mode:
        inferences.append(
            Datum(value=f"Navegação: modo {navigation_mode}",
                  classification=Classification.inferred, confidence=0.6,
                  source="navigation_spec/inferência"))

    traceability = [
        TraceItem(objective=o, requirement=o, acceptance_criterion=f"Atende ao objetivo: {o}",
                  owner_agent="04-business-analyst")
        for o in objectives[:5]
    ]

    return HandoffContract(
        project_id=project_id,
        demand_type=demand_type,
        decision=decision,
        recommended_path="proceed" if decision == "approved" else "block_for_validation",
        objectives=objectives,
        scope=scope,
        stakeholders=["Product Owner (a confirmar)"],
        risks=[],
        dependencies=[str(r) for r in refs][:10],
        blockers=blockers or [],
        pending_validations=pending_validations or [],
        inferences=inferences,
        intake_package=intake_pkg,
        traceability=traceability,
        recommended_agents=[
            "03-uiux", "04-business-analyst", "05-solution-architect",
            "06-data-architect", "07-api-designer", "08-frontend-dev",
            "09-backend-dev", "10-qa-tester", "11-devsecops", "12-reviewer",
        ],
        recommended_skills=recommended_skills,
    )


# --------------------------------------------------------------------------- #
# Validação de recebimento pelo 02                                             #
# --------------------------------------------------------------------------- #
_MIN_FIELDS = ("objectives", "scope", "stakeholders")


def validate_handoff(payload: dict[str, Any] | HandoffContract) -> HandoffValidation:
    """Valida o handoff (skill handoff-and-baseline): schema + campos mínimos + decisão."""
    try:
        hc = payload if isinstance(payload, HandoffContract) else HandoffContract.model_validate(payload)
    except Exception as exc:  # noqa: BLE001 — devolve ao 01 com o motivo
        return HandoffValidation(result="returned", reasons=[f"schema inválido: {exc}"])

    missing = [f for f in _MIN_FIELDS if not getattr(hc, f)]

    if hc.decision in ("needs_more_info", "awaiting_user_decision"):
        return HandoffValidation(result="blocked", missing=missing,
                                 reasons=[f"decisão do intake = {hc.decision}"])
    if hc.blockers:
        return HandoffValidation(result="blocked", reasons=["hard blockers presentes: "
                                                             + "; ".join(hc.blockers)])
    if missing:
        return HandoffValidation(result="conditionally_accepted", missing=missing,
                                 reasons=["campos mínimos ausentes — assumidos provisoriamente"])
    return HandoffValidation(result="accepted")


# --------------------------------------------------------------------------- #
# Baseline + distribuição em work-package-contracts (02 → agentes)             #
# --------------------------------------------------------------------------- #
def build_baseline(contract: HandoffContract) -> ProjectBaseline:
    """Deriva a baseline provisória do handoff (inferências NÃO viram fato)."""
    p = contract.intake_package
    return ProjectBaseline(
        project_id=contract.project_id,
        state=BaselineState.provisional,
        problem=p.problem,
        objectives=contract.objectives,
        kpis=p.kpis,
        scope_in=p.scope_in or contract.scope,
        scope_out=p.scope_out,
        stakeholders=contract.stakeholders,
        constraints=p.constraints,
        assumptions=[d.value for d in contract.inferences],
        dependencies=contract.dependencies,
        risks=contract.risks,
        acceptance_criteria=p.acceptance_criteria,
        intake_version=contract.intake_version,
    )


# Fatia por agente: qual pedaço do intake-package cada especialista recebe, o que produz e
# de quem depende — reflete o protocolo do 01 e as dependências reais do pipeline.
_WP_TEMPLATES: list[dict[str, Any]] = [
    {"agent": "03-uiux", "objective": "Projetar jornada, telas e grafo de navegação.",
     "inputs": ["handoff-contract", "intake-assessment"], "fields": ["users", "journeys", "scope_in"],
     "output": "ux-design", "deps": [],
     "accept": ["Grafo de navegação válido (artifacts/navigation-graph.json)."]},
    {"agent": "04-business-analyst", "objective": "Descobrir requisitos, regras e critérios de aceite.",
     "inputs": ["handoff-contract"], "fields": ["requirements", "business_rules", "acceptance_criteria"],
     "output": "business-analysis", "deps": [],
     "accept": ["Requisitos rastreáveis até objetivo e critério de aceite."]},
    {"agent": "05-solution-architect", "objective": "Definir arquitetura, NFRs e integrações.",
     "inputs": ["ux-design", "business-analysis"], "fields": ["nfrs", "integrations", "constraints", "security"],
     "output": "solution-architecture", "deps": ["03-uiux", "04-business-analyst"],
     "accept": ["ADRs e NFRs cobrindo os requisitos do BA."]},
    {"agent": "06-data-architect", "objective": "Modelar dados, entidades e disponibilização.",
     "inputs": ["solution-architecture", "business-analysis"], "fields": ["data_entities"],
     "output": "data-architecture", "deps": ["05-solution-architect", "04-business-analyst"],
     "accept": ["Catálogo de entidades coerente com as regras de negócio."]},
    {"agent": "07-api-designer", "objective": "Especificar o contrato de API (front↔back).",
     "inputs": ["data-architecture", "ux-design"], "fields": [],
     "output": "api-contract", "deps": ["05-solution-architect", "06-data-architect", "03-uiux"],
     "accept": ["OpenAPI cobrindo as telas e as entidades."]},
    {"agent": "08-frontend-dev", "objective": "Construir o front-end navegável.",
     "inputs": ["ux-design", "api-contract", "data-architecture"], "fields": [],
     "output": "frontend-app", "deps": ["03-uiux", "07-api-designer", "06-data-architect"],
     "accept": ["Todas as telas do grafo implementadas e integradas à API."]},
    {"agent": "09-backend-dev", "objective": "Construir o back-end sobre o contrato de API.",
     "inputs": ["api-contract", "solution-architecture", "data-architecture"], "fields": [],
     "output": "backend-app", "deps": ["07-api-designer", "05-solution-architect", "06-data-architect"],
     "accept": ["Endpoints do contrato implementados, com validação e autorização."]},
    {"agent": "10-qa-tester", "objective": "Testar a aplicação e emitir o veredito de release.",
     "inputs": ["frontend-app", "backend-app"], "fields": ["acceptance_criteria"],
     "output": "test-report", "deps": ["08-frontend-dev", "09-backend-dev"],
     "accept": ["Cobertura dos critérios de aceite e caminhos negativos críticos."]},
    {"agent": "11-devsecops", "objective": "Provisionar CI/CD e publicar a aplicação.",
     "inputs": ["test-report", "frontend-app", "backend-app"], "fields": ["security"],
     "output": "deploy", "deps": ["10-qa-tester"],
     "accept": ["Aplicação publicada (URL), com scans de segurança na esteira."]},
    {"agent": "12-reviewer", "objective": "Revisão independente e decisão de Go-Live.",
     "inputs": ["deploy", "test-report"], "fields": ["acceptance_criteria"],
     "output": "review-report", "deps": ["11-devsecops"],
     "accept": ["Rastreabilidade objetivo→teste→entrega e hard gates aprovados."]},
]


def build_work_packages(contract: HandoffContract) -> dict[str, WorkPackageContract]:
    """Distribui o handoff em um `work-package-contract` por agente destino."""
    pkg = contract.intake_package.model_dump()
    out: dict[str, WorkPackageContract] = {}
    for tpl in _WP_TEMPLATES:
        scope: list[str] = []
        for f in tpl["fields"]:
            val = pkg.get(f, [])
            for item in val:
                scope.append(item["value"] if isinstance(item, dict) and "value" in item else str(item))
        out[tpl["agent"]] = WorkPackageContract(
            project_id=contract.project_id,
            target_agent=tpl["agent"],
            objective=tpl["objective"],
            context=contract.intake_package.problem,
            inputs=tpl["inputs"],
            scope=scope[:12],
            inferences=contract.inferences,
            assumptions=[d.value for d in contract.inferences],
            constraints=contract.intake_package.constraints,
            expected_output=tpl["output"],
            acceptance_criteria=tpl["accept"],
            dependencies=tpl["deps"],
        )
    return out


def work_package_prompt(wp: dict[str, Any]) -> str:
    """Renderiza um work-package (dict) como bloco de contexto para o prompt do agente."""
    def _join(xs: Any) -> str:
        return "; ".join(str(x) for x in (xs or [])) or "—"

    return (
        "## Seu contrato de trabalho (work-package do PM)\n"
        f"- Objetivo: {wp.get('objective', '')}\n"
        f"- Contexto: {wp.get('context', '') or '—'}\n"
        f"- Insumos a ler: {_join(wp.get('inputs'))}\n"
        f"- Escopo: {_join(wp.get('scope'))}\n"
        f"- Saída esperada (kind): {wp.get('expected_output', '') or '—'}\n"
        f"- Critérios de aceite: {_join(wp.get('acceptance_criteria'))}\n"
        f"- Depende de: {_join(wp.get('dependencies'))}\n"
        f"- Premissas (NÃO tratar como fato): {_join(wp.get('assumptions'))}\n"
        f"- Escalonamento: {wp.get('escalation', '')}"
    )
