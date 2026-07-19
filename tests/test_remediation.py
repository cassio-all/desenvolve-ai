"""Testes do loop de remediação (factory.contracts.remediation).

Cobre a governança de revisão: findings tipados com dono/severidade, filtragem de
bloqueantes abertos, roteamento por dono, cálculo do subconjunto afetado (dono +
downstream transitivo + verificadores) e a decisão do loop (done/rework/escalate com
teto). Módulo puro — não depende de infra nem do chromadb.
"""

from factory.contracts.remediation import (
    Decision,
    FindingState,
    Severity,
    affected_agent_ids,
    decide,
    make_findings,
    open_blockers,
    route_findings,
)

_META = [
    {"id": "01-intake", "produces": "intake-assessment", "reads": []},
    {"id": "02-project-manager", "produces": "skills-plan", "reads": ["intake-assessment"]},
    {"id": "03-uiux", "produces": "ux-design", "reads": ["skills-plan"]},
    {"id": "04-business-analyst", "produces": "business-analysis", "reads": ["skills-plan"]},
    {"id": "05-solution-architect", "produces": "solution-architecture",
     "reads": ["ux-design", "business-analysis"]},
    {"id": "06-data-architect", "produces": "data-architecture",
     "reads": ["solution-architecture", "business-analysis"]},
    {"id": "07-api-designer", "produces": "api-contract", "reads": ["data-architecture", "ux-design"]},
    {"id": "08-frontend-dev", "produces": "frontend-app",
     "reads": ["ux-design", "api-contract", "data-architecture"]},
    {"id": "09-backend-dev", "produces": "backend-app",
     "reads": ["api-contract", "solution-architecture", "data-architecture"]},
    {"id": "10-qa-tester", "produces": "test-report", "reads": ["frontend-app", "backend-app"]},
    {"id": "11-devsecops", "produces": "deploy", "reads": ["test-report", "frontend-app", "backend-app"]},
    {"id": "12-reviewer", "produces": "review-report", "reads": ["deploy", "test-report"]},
]


def test_make_findings_roteia_dono_e_severidade():
    fs = make_findings({"qa_reprovado": "verdict!=passed", "sem_deploy": "sem url"}, round_no=1)
    byc = {f.code: f for f in fs}
    assert byc["qa_reprovado"].owner_agent == "09-backend-dev"
    assert byc["sem_deploy"].owner_agent == "11-devsecops"
    assert byc["qa_reprovado"].severity is Severity.blocker
    assert all(f.round == 1 and f.state is FindingState.open for f in fs)


def test_open_blockers_ignora_verified_e_minor():
    fs = [f.model_dump() for f in make_findings({"qa_reprovado": "x", "sem_deploy": "y"})]
    fs[0]["state"] = "verified"                       # dá por fechado o QA
    codes = {f.code for f in open_blockers(fs)}
    assert "qa_reprovado" not in codes                # verified sai
    assert "sem_deploy" in codes


def test_route_findings_agrupa_por_dono():
    fs = [f.model_dump() for f in make_findings(
        {"fidelidade_navegacao": "a", "backend_implementa_openapi": "b", "sem_deploy": "c"})]
    routed = route_findings(fs)
    assert set(routed) == {"08-frontend-dev", "09-backend-dev", "11-devsecops"}


def test_affected_inclui_downstream_transitivo_e_verificadores():
    # Corrigir a arquitetura de dados (06) força 07/08/09 a reconstruir e 10/11/12 a re-verificar.
    aff = affected_agent_ids({"06-data-architect"}, _META)
    assert aff == ["06-data-architect", "07-api-designer", "08-frontend-dev",
                   "09-backend-dev", "10-qa-tester", "11-devsecops", "12-reviewer"]
    # Corrigir só o deploy (11) ainda re-verifica QA (10) e Reviewer (12).
    assert affected_agent_ids({"11-devsecops"}, _META) == \
        ["10-qa-tester", "11-devsecops", "12-reviewer"]


def test_decide_respeita_o_teto_de_retrabalho():
    blocker = [make_findings({"sem_deploy": "x"})[0].model_dump()]
    assert decide([], 0, 2) is Decision.done              # sem bloqueantes → entrega
    assert decide(blocker, 0, 2) is Decision.rework        # há bloqueante e há orçamento
    assert decide(blocker, 2, 2) is Decision.escalate      # esgotou o teto → humano
