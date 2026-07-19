"""Loop de remediação: findings tipados + roteamento + decisão (Reviewer → PM → dono).

Materializa a governança de revisão da fábrica (`reviewer-review-governance.md`,
`qa-collaboration.md`): o Reviewer (12) **emite findings, não corrige**; o PM (02) roteia
cada finding ao **agente produtor dono**; o dono corrige; QA/Reviewer **re-validam**; o
ciclo só encerra quando os findings bloqueantes fecham — com **teto** de retrabalho e
**escalonamento** para decisão humana (proibido loop infinito em agentic).

Módulo puro (Pydantic + stdlib), validável isolado da orquestração.
"""

from __future__ import annotations

from enum import Enum
from typing import Any

from pydantic import BaseModel, Field

SCHEMA_VERSION = "1.0.0"


class Severity(str, Enum):
    blocker = "blocker"      # impede Go-Live
    major = "major"          # impede Go-Live (retrabalho obrigatório)
    minor = "minor"          # não bloqueia
    info = "info"


class FindingState(str, Enum):
    open = "open"            # detectado
    assigned = "assigned"    # roteado ao dono pelo PM
    fixed = "fixed"          # dono declarou correção
    verified = "verified"    # QA/Reviewer re-verificou
    closed = "closed"        # fechado (aceite satisfeito)
    escalated = "escalated"  # esgotou o teto → decisão humana


# Catálogo de findings: mapeia cada checagem do Reviewer ao **agente produtor dono**, ao
# escopo afetado (kinds a reconstruir) e à condição de aceite. Ownership é heurística
# documentada (o produtor com maior contexto para corrigir sem quebrar rastreabilidade).
FINDING_CATALOG: dict[str, dict[str, Any]] = {
    "qa_reprovado": {
        "owner": "09-backend-dev", "severity": "blocker",
        "scope": ["backend-app", "frontend-app"], "title": "QA reprovou a aplicação",
        "acceptance": "test-report.verdict == 'passed'"},
    "sem_deploy": {
        "owner": "11-devsecops", "severity": "blocker", "scope": ["deploy"],
        "title": "Aplicação não publicada", "acceptance": "deploy.app_url presente"},
    "entrypoint_frontend": {
        "owner": "08-frontend-dev", "severity": "blocker", "scope": ["frontend-app"],
        "title": "Entrypoint do front-end ausente", "acceptance": "app/frontend/index.html existe"},
    "entrypoint_backend": {
        "owner": "09-backend-dev", "severity": "blocker", "scope": ["backend-app"],
        "title": "Entrypoint do back-end ausente", "acceptance": "app/backend/main.py existe"},
    "seed_ausente": {
        "owner": "09-backend-dev", "severity": "major", "scope": ["backend-app"],
        "title": "Seed de dados ausente", "acceptance": "app/backend/seed.json existe"},
    "seguranca_critica": {
        "owner": "11-devsecops", "severity": "blocker", "scope": ["deploy"],
        "title": "Segurança/privacidade crítica não atendida",
        "acceptance": "score safety_privacy_policy > 1"},
    "docs_incompletas": {
        "owner": "12-reviewer", "severity": "major", "scope": ["review-report"],
        "title": "Documentação do produto incompleta", "acceptance": "overview.md e api.md gerados"},
    "docs_nao_citam_dominio": {
        "owner": "03-uiux", "severity": "major", "scope": ["ux-design"],
        "title": "Documentação não cita o domínio (telas/endpoints)",
        "acceptance": "docs citam telas e endpoints reais"},
    "fidelidade_bc": {
        "owner": "09-backend-dev", "severity": "blocker", "scope": ["backend-app", "data-architecture"],
        "title": "Fidelidade ao business case falhou", "acceptance": "entidades + rotas /v1/ presentes"},
    "fidelidade_navegacao": {
        "owner": "08-frontend-dev", "severity": "blocker", "scope": ["frontend-app"],
        "title": "Fidelidade à navegação falhou", "acceptance": "telas do grafo implementadas"},
    "front_distinto_da_fabrica": {
        "owner": "08-frontend-dev", "severity": "major", "scope": ["frontend-app"],
        "title": "Front-end não é distinto do portal da fábrica",
        "acceptance": "check_isolation ok"},
    "backend_implementa_openapi": {
        "owner": "09-backend-dev", "severity": "blocker", "scope": ["backend-app"],
        "title": "Back-end não implementa o contrato OpenAPI",
        "acceptance": "operações do contrato implementadas e QA verde"},
    "docs_especificas": {
        "owner": "12-reviewer", "severity": "major", "scope": ["review-report"],
        "title": "Docs não específicas do domínio", "acceptance": "docs citam o domínio"},
}

# Agentes de verificação: reexecutam a cada rodada para re-validar (não são "donos").
VERIFIERS = ["10-qa-tester", "12-reviewer"]
_DEFAULT = {"owner": "02-project-manager", "severity": "major", "scope": [],
            "title": "Finding sem catálogo", "acceptance": ""}


class Finding(BaseModel):
    code: str
    title: str
    owner_agent: str
    severity: Severity = Severity.blocker
    evidence: str = ""
    affected_scope: list[str] = Field(default_factory=list)   # kinds a reconstruir
    acceptance: str = ""
    state: FindingState = FindingState.open
    round: int = 0


class ReviewReport(BaseModel):
    schema_version: str = SCHEMA_VERSION
    project_id: str
    go_live: bool
    rubric_weighted_pct: float = 0.0
    residual_risk: str = "alto"
    findings: list[Finding] = Field(default_factory=list)


class Decision(str, Enum):
    done = "done"           # sem bloqueantes abertos → segue para entrega
    rework = "rework"       # há bloqueantes e ainda há orçamento → nova rodada
    escalate = "escalate"   # esgotou o teto → decisão humana


def make_findings(failed: dict[str, str], round_no: int = 0) -> list[Finding]:
    """Constrói findings tipados a partir das checagens falhas do Reviewer ({code: evidência})."""
    out: list[Finding] = []
    for code, evidence in failed.items():
        spec = FINDING_CATALOG.get(code, _DEFAULT)
        out.append(Finding(
            code=code, title=spec["title"], owner_agent=spec["owner"],
            severity=Severity(spec["severity"]), evidence=evidence,
            affected_scope=list(spec["scope"]), acceptance=spec["acceptance"], round=round_no))
    return out


def _as_findings(findings: list[Any]) -> list[Finding]:
    return [f if isinstance(f, Finding) else Finding.model_validate(f) for f in findings]


def open_blockers(findings: list[Any]) -> list[Finding]:
    """Findings bloqueantes (blocker/major) ainda abertos (não verified/closed)."""
    closed = {FindingState.verified, FindingState.closed}
    blocking = {Severity.blocker, Severity.major}
    return [f for f in _as_findings(findings)
            if f.severity in blocking and f.state not in closed]


def route_findings(findings: list[Any]) -> dict[str, list[Finding]]:
    """Agrupa os bloqueantes abertos por agente dono (roteamento do PM)."""
    routed: dict[str, list[Finding]] = {}
    for f in open_blockers(findings):
        routed.setdefault(f.owner_agent, []).append(f)
    return routed


def affected_agent_ids(owner_ids: set[str], agents_meta: list[dict[str, Any]]) -> list[str]:
    """Donos + todo o downstream transitivo (por reads/produces) + verificadores.

    `agents_meta`: [{id, produces, reads}] na ordem do pipeline. Se o dono de um finding
    reconstrói um artefato, todos que o consomem (direta ou transitivamente) reexecutam.
    """
    order = [a["id"] for a in agents_meta]
    produces_of = {a["id"]: a.get("produces") for a in agents_meta}
    reads_of = {a["id"]: set(a.get("reads") or []) for a in agents_meta}
    affected = set(owner_ids)
    changed = True
    while changed:
        changed = False
        produced = {produces_of[a] for a in affected if produces_of.get(a)}
        for aid in order:
            if aid not in affected and reads_of.get(aid, set()) & produced:
                affected.add(aid)
                changed = True
    affected.update(v for v in VERIFIERS if v in order)
    return [aid for aid in order if aid in affected]        # ordem estável do pipeline


def decide(findings: list[Any], round_no: int, max_rework: int) -> Decision:
    """Decisão do loop: encerra, retrabalha ou escala (proíbe loop infinito)."""
    if not open_blockers(findings):
        return Decision.done
    if round_no >= max_rework:
        return Decision.escalate
    return Decision.rework
