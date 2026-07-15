"""Testes do roteamento, fallback e FinOps."""

from factory.governance.finops import FinOps
from factory.governance.policies import Capability, policy_for_agent
from factory.orchestration.router import ModelRouter


def test_policy_tiers():
    # Agentes de código exigem tier EXPERT; discovery, STANDARD.
    assert policy_for_agent("08-frontend-dev").min_capability == Capability.EXPERT
    assert policy_for_agent("01-intake").min_capability == Capability.STANDARD


def test_router_returns_ok_offline():
    router = ModelRouter()
    r = router.route(agent_id="01-intake", project_id="prj-test",
                     system="s", prompt="avalie isto")
    assert r.text
    assert r.status in ("ok", "fallback", "safe")
    assert r.tokens_in > 0 and r.tokens_out > 0


def test_budget_block_forces_fallback():
    # Orçamento por projeto minúsculo → só a resposta segura (custo 0) passa.
    finops = FinOps()
    finops._s.finops_per_project_budget_usd = 0.0
    router = ModelRouter()
    r = router.route(agent_id="09-backend-dev", project_id="prj-poor",
                     system="s", prompt="gere o back")
    assert r.model == "policy-template"   # caiu para a resposta segura
    assert r.cost_usd == 0.0
    finops._s.finops_per_project_budget_usd = 10.0


def test_finops_records_and_alerts():
    finops = FinOps()
    router = ModelRouter()
    router.route(agent_id="05-solution-architect", project_id="prj-cost",
                 system="s", prompt="arquitete")
    assert finops.cost_project("prj-cost") > 0
