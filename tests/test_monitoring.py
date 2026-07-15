"""Testes de agregação do Monitoramento (escopo global vs por solução, status honesto)."""

from factory.governance.finops import FinOps
from factory.governance.monitoring import Monitoring
from factory.memory.store import get_store


def _seed(b):
    """Dois projetos (1 entregue, 1 falho) com consumo, chamadas, fallback e erro."""
    b.create_project({"id": "p1", "name": "A", "status": "delivered"})
    b.create_project({"id": "p2", "name": "B", "status": "failed"})
    b.add_artifact({"project_id": "p1", "agent_id": "12-reviewer", "kind": "review-report",
                    "content": {"rubric_weighted_pct": 90.0}})
    for pid, aid, ti, to, cost in [
        ("p1", "05-solution-architect", 100, 50, 0.2),
        ("p1", "09-backend-dev", 200, 80, 0.3),
        ("p2", "05-solution-architect", 50, 20, 0.1),
    ]:
        b.record_usage({"project_id": pid, "agent_id": aid, "model": "m",
                        "tokens_in": ti, "tokens_out": to, "cost_usd": cost})
        b.audit({"event": "model_call", "project_id": pid, "agent_id": aid,
                 "status": "ok", "latency_ms": 300})
    b.audit({"event": "model_call", "project_id": "p2", "agent_id": "09-backend-dev",
             "status": "fallback", "latency_ms": 500})
    b.audit({"event": "model_error", "project_id": "p2", "agent_id": "09-backend-dev",
             "status": "error"})
    b.audit({"event": "stage_completed", "project_id": "p1",
             "agent_id": "05-solution-architect", "status": "ok", "latency_ms": 800})
    return b


def _mon():
    b = _seed(get_store())
    return Monitoring(store=b, finops=FinOps(b))


def test_consumption_global_vs_project_diverge():
    mon = _mon()
    g = mon.consumption("global")
    p = mon.consumption("project", "p1")
    # Global soma os dois projetos; a solução p1 isola só o seu consumo.
    assert g["tokens_total"] == 500          # p1: 150+280 ; p2: 70
    assert p["tokens_total"] == 430          # só p1
    assert g["tokens_total"] > p["tokens_total"]
    assert g["cost_period"] == 0.6 and p["cost_period"] == 0.5


def test_consumption_breakdown_por_agente():
    g = _mon().consumption("global")
    agents = {a["agent_id"]: a for a in g["agents"]}
    assert agents["09-backend-dev"]["tokens_in"] == 200
    assert agents["05-solution-architect"]["calls"] == 2     # p1 + p2
    assert agents["05-solution-architect"]["avg_latency_ms"] == 300.0


def test_dashboard_live_metrics_calculadas():
    d = _mon().dashboard("global")
    by = {m["key"]: m for m in d["core"] + d["multiagent"]}
    assert by["task_success"]["value"] == 50.0 and by["task_success"]["status"] == "live"
    assert by["user_acceptance"]["value"] == 50.0            # 1 delivered / 2 projetos
    assert by["retry_rate"]["value"] == 25.0                 # 1 fallback / 4 model_calls
    assert d["projects"]["by_status"] == {"delivered": 1, "failed": 1}


def test_dashboard_instrumented_e_planned_sao_honestos():
    by = {m["key"]: m for m in _mon().dashboard("global")["core"]}
    # instrumented: proxy real (rubrica do reviewer)
    assert by["output_quality"]["value"] == 90.0
    assert by["output_quality"]["status"] == "instrumented"
    # planned: NUNCA inventa número
    assert by["groundedness"]["value"] is None
    assert by["groundedness"]["status"] == "planned"
    assert by["argument_accuracy"]["value"] is None


def test_project_scope_muda_os_numeros():
    mon = _mon()
    g = {m["key"]: m for m in mon.dashboard("global")["core"]}
    p = {m["key"]: m for m in mon.dashboard("project", "p1")["core"]}
    assert g["user_acceptance"]["value"] == 50.0             # global
    assert p["user_acceptance"]["value"] == 100.0            # p1 sozinho (entregue)
    assert mon.dashboard("global")["projects"]["total"] == 2
    assert mon.dashboard("project", "p1")["projects"]["total"] == 1


def test_catalog_tem_dez_grupos_com_status_valido():
    cat = Monitoring().catalog()
    assert len(cat["groups"]) == 10
    assert [g["group"] for g in cat["groups"]] == list(range(1, 11))
    for g in cat["groups"]:
        for m in g["metrics"]:
            assert m["status"] in ("live", "instrumented", "planned")


def test_metrics_filtra_por_grupo():
    res = _mon().metrics("global", group=8)
    assert res["metrics"]
    assert all(m["group"] == 8 for m in res["metrics"])
