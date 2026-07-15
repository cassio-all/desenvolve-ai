"""NAV-OPT-001 — navegação opcional com o Design (03) gerando o fluxo.

Cobre os casos T1–T7 da spec: inferência do modo, navegabilidade adiada no Intake,
grafo do 03 (designed vs user_provided), gate de grafo inválido e advisor no modo designed.
"""

from __future__ import annotations

from factory.intake.business_case_advisor import build_business_case_advice
from factory.intake.evaluator import evaluate_submission
from factory.memory.agent_memory import AgentMemory
from factory.memory.store import get_store
from factory.models.schemas import (
    NAV_MODE_DESIGNED,
    NAV_MODE_USER,
    infer_navigation_mode,
)
from factory.orchestration.agents.registry import (
    _intake_builder,
    _intake_gate,
    _uiux_builder,
    _uiux_gate,
)
from factory.orchestration.service import create_project
from factory.specs.generator import validate_specs_inputs

# BC forte (≈96/100) — passa o corte sozinho; BC fraco (≈40) — bloqueia por BC.
RICH_BC = (
    "Problema, dor, impacto e urgencia. Estrategia, OKR, crescimento, eficiencia, risco e "
    "vantagem competitiva. Valor, resolve, solucao, diferenciada, unica, cliente e negocio. "
    "Reducao de custo, produtividade, receita, qualidade, 30% e R$. ROI, payback, VPL, TIR, "
    "margem, CAPEX, OPEX, TCO e orcamento. Tecnologia, stack, dados, processo, equipe e "
    "dependencia. Risco, LGPD, seguranca, mitigacao, contingencia e adocao. Fase, milestone, "
    "roadmap, owner, governanca, KPI e criterio de sucesso. Dados, benchmark, piloto, PoC, "
    "entrevista, hipotese, premissa, transparente e fonte."
)
WEAK_BC = "Fazer um app simples para uso interno."


def _state(sub: dict) -> dict:
    return {"project_id": "prj-nav", "submission": sub, "artifacts": []}


def _designed_sub(bc: str = RICH_BC) -> dict:
    return {"business_case": bc, "navigation_spec": "", "navigation_mode": NAV_MODE_DESIGNED,
            "auto_cutoff": True, "data_spec": "Reembolsos, despesas, colaboradores."}


# --- T1 -------------------------------------------------------------------- #
def test_t1_nav_vazia_designed_e_intake_nao_bloqueia_por_nav():
    assert infer_navigation_mode("") == NAV_MODE_DESIGNED
    assert infer_navigation_mode("- Login") == NAV_MODE_USER

    sub = _designed_sub()
    ev = evaluate_submission(sub, AgentMemory("01-intake", "prj-t1"))
    assert ev["navigation_mode"] == NAV_MODE_DESIGNED
    nav = ev["navigability"]
    assert nav["deferred"] is True and nav["total"] is None
    assert nav["approved"] is True                    # não usa nav vazia como falha

    _, content, _, _ = _intake_builder(_state(sub))
    assert content["navigation_mode"] == NAV_MODE_DESIGNED
    assert content["navigation_deferred"] is True
    blocked, _reason = _intake_gate(_state(sub), content)
    assert blocked is False                           # BC forte governa o gate sozinho


# --- T2 -------------------------------------------------------------------- #
def test_t2_nav_preenchida_user_provided_avalia_navegabilidade():
    sub = {"business_case": RICH_BC, "navigation_spec": "- Login\n- Pedido\n- Status",
           "navigation_mode": NAV_MODE_USER, "auto_cutoff": True}
    ev = evaluate_submission(sub, AgentMemory("01-intake", "prj-t2"))
    assert ev["navigation_mode"] == NAV_MODE_USER
    assert ev["navigability"].get("deferred") is not True
    assert isinstance(ev["navigability"]["total"], (int, float))
    assert len(ev["navigability"]["criteria"]) == 9   # navegabilidade avaliada como hoje


# --- T3 -------------------------------------------------------------------- #
def test_t3_designed_gera_grafo_valido_com_arquivo():
    _, content, files, _ = _uiux_builder(_state(_designed_sub()))
    g = content["navigation_graph"]
    assert content["navigation_mode"] == NAV_MODE_DESIGNED
    assert g["entry"] and len(g["screens"]) >= 2
    assert g["transitions"] and g["happy_path"]
    assert "artifacts/navigation-graph.json" in files
    assert "specs/ui-navigation.md" in files
    assert _uiux_gate(_state(_designed_sub()), content) == (False, "")


# --- T4 -------------------------------------------------------------------- #
def test_t4_user_provided_preserva_intencao_das_telas():
    sub = {"business_case": RICH_BC, "navigation_spec": "Login\nPedido\nStatus",
           "navigation_mode": NAV_MODE_USER, "data_spec": "pedido, cliente"}
    _, content, _, _ = _uiux_builder(_state(sub))
    titles = [s["name"] for s in content["screens"]]
    ids = [s["id"] for s in content["screens"]]
    assert titles == ["Login", "Pedido", "Status"]     # títulos preservam a intenção
    assert ids == ["login", "pedido", "status"]        # ids derivados dos títulos


# --- T5 -------------------------------------------------------------------- #
def test_t5_designed_menciona_o_dominio():
    sub = _designed_sub()  # domínio: reembolso
    _, content, _, _ = _uiux_builder(_state(sub))
    titles = " ".join(s["name"] for s in content["screens"]).lower()
    purposes = " ".join(s.get("purpose", "") for s in content["screens"]).lower()
    assert "reembolso" in titles                       # não é genérico ("Ação principal")
    assert "reembolso" in purposes


# --- T6 -------------------------------------------------------------------- #
def test_t6_grafo_invalido_bloqueia():
    # Grafo degenerado (1 tela, sem transições) → gate do 03 bloqueia em needs_input.
    content = {"navigation_graph": {"entry": "x", "screens": [{"id": "x"}],
                                    "transitions": [], "happy_path": ["x"]}}
    blocked, reason = _uiux_gate(_state({}), content)
    assert blocked is True
    assert content["blocked_status"] == "needs_input"
    assert "2 telas" in reason or "transições" in reason


# --- T7 -------------------------------------------------------------------- #
def test_t7_advisor_designed_nao_inventa_nav():
    sub = _designed_sub(WEAK_BC)                       # BC fraco → advisor reescreve o BC
    pid = create_project({"business_case": WEAK_BC, "navigation_mode": NAV_MODE_DESIGNED})
    store = get_store()
    store.memory_put("_system", pid, "submission", sub)
    _, content, _, _ = _intake_builder({"project_id": pid, "submission": sub, "artifacts": []})
    store.add_artifact({"project_id": pid, "agent_id": "01-intake",
                        "kind": "intake-assessment", "content": content})

    advice = build_business_case_advice(pid, persist=False)
    # não inventa navegação e não trata ausência de nav como gap do usuário
    assert advice["adapted_navigation_spec"] == ""
    assert not advice["complements_by_criterion"]["navigability"]
    assert advice["adapted_business_case"]             # o BC, sim, é reescrito


# --- guarda de regressão: designed não é penalizado no gate de specs (PM) --- #
def test_designed_nao_marca_navegacao_faltando_no_pm():
    assert "navegacao" not in validate_specs_inputs(_designed_sub())["missing"]
    # já user_provided sem telas continua exigindo navegação
    v = validate_specs_inputs({"business_case": RICH_BC, "navigation_spec": "",
                               "navigation_mode": NAV_MODE_USER})
    assert "navegacao" in v["missing"]
