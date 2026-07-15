"""Testes da avaliação do Intake: dois scorecards, corte 80%, explicações + RAG,
persistência, nota de corte automática e decisão manual do usuário."""

from factory.intake.scorecards import (
    BUSINESS_CASE_CRITERIA,
    CUTOFF,
    NAVIGABILITY_CRITERIA,
)
from factory.memory.agent_memory import AgentMemory
from factory.intake.evaluator import evaluate_submission
from factory.memory.store import get_store
from factory.orchestration.service import create_project, run

RICH_BC = (
    "Problema, dor, impacto e urgência. Estratégia, OKR, crescimento, eficiência, risco e "
    "vantagem competitiva. Valor, resolve, solução, diferenciada, única, cliente e negócio. "
    "Redução de custo, produtividade, receita, qualidade, 30% e R$. ROI, payback, VPL, TIR, "
    "margem, CAPEX, OPEX, TCO e orçamento. Tecnologia, stack, dados, processo, equipe e "
    "dependência. Risco, LGPD, segurança, mitigação, contingência e adoção. Fase, milestone, "
    "roadmap, owner, governança, KPI e critério de sucesso. Dados, benchmark, piloto, PoC, "
    "entrevista, hipótese, premissa, transparente e fonte."
)
RICH_NAV = (
    "- Login\n- Escolher, selecionar, preencher\n- Confirmar, acompanhar, status. Menu, botão, "
    "voltar, próximo, tela, página. Produto, app, plataforma, simples, foco, mvp, intuitivo, "
    "claro. MVP viável, primeira versão, escopo, futuro, fase 2. Campos: nome, status, preço, "
    "documento, preencher. Erro, exceção, inválido, sem acesso, validação, feedback. Usuário, "
    "cliente, gestor, admin, persona. Conversão, métrica, satisfação, sucesso."
)


def _sub(auto_cutoff=True, **extra):
    return {"business_case": RICH_BC, "navigation_spec": RICH_NAV,
            "ui_sketches": ["input/x.png"], "data_spec": "nome, status",
            "auto_cutoff": auto_cutoff, **extra}


def test_cutoff_and_weights():
    assert CUTOFF == 80
    assert sum(c.weight for c in BUSINESS_CASE_CRITERIA) == 100
    assert sum(c.weight for c in NAVIGABILITY_CRITERIA) == 100
    assert len(BUSINESS_CASE_CRITERIA) == 9 and len(NAVIGABILITY_CRITERIA) == 9


def test_two_scorecards_with_reasons_and_references():
    ev = evaluate_submission(_sub(), AgentMemory("01-intake", "prj-sc"))
    for card_key in ("business_case", "navigability"):
        card = ev[card_key]
        assert 0 <= card["total"] <= 100
        assert len(card["criteria"]) == 9
        for c in card["criteria"]:
            assert c["reason"]                       # explicação do motivo existe
            assert "source" in c["reference"]        # referência (arquivo/autor/página)
            assert "collection" in c["reference"]


def test_persistence_on_resubmission():
    mem = AgentMemory("01-intake", "prj-persist")
    first = evaluate_submission(_sub(), mem)
    assert all(not c["persisted"] for c in first["business_case"]["criteria"])
    second = evaluate_submission(_sub(), mem)   # mesmo conteúdo → reaproveita explicações
    assert all(c["persisted"] for c in second["business_case"]["criteria"])


def test_auto_cutoff_blocks_weak():
    pid = create_project({"business_case": "Fazer um app.", "auto_cutoff": True})
    final = run(pid)
    assert final.get("blocked") is True
    assert get_store().get_project(pid)["status"] == "blocked"


def test_manual_mode_awaits_user_decision():
    # Mesmo com case forte, se a nota automática está desmarcada, o usuário decide.
    pid = create_project(_sub(auto_cutoff=False))
    final = run(pid)
    assert final.get("awaiting_decision") is True
    assert get_store().get_project(pid)["status"] == "awaiting_decision"
    # Não avançou para engenharia.
    kinds = {a["agent_id"] for a in final.get("artifacts", [])}
    assert "08-frontend-dev" not in kinds


def test_user_approval_resumes_pipeline():
    pid = create_project(_sub(auto_cutoff=False))
    run(pid)
    assert get_store().get_project(pid)["status"] == "awaiting_decision"
    # Usuário aprova → override e re-run completa o pipeline.
    submission = get_store().memory_get("_system", pid, "submission")
    submission["user_approved"] = True
    get_store().memory_put("_system", pid, "submission", submission)
    final = run(pid)
    assert final.get("go_live") is True
    assert get_store().get_project(pid)["status"] == "delivered"
