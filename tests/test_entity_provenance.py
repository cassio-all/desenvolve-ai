"""Fase 0 (golden, RED até a Fase 2) — Proveniência de entidades e fim da contaminação.

Contrato alvo (ADR-005) para `factory.data.synthetic.infer_entities`:

  - Compatível: `infer_entities(submission)` continua devolvendo `list[str]` (canônicas).
  - Novo: `infer_entities(submission, rich=True)` devolve candidatos com proveniência:
        [{"name","confidence","source","evidence"}, ...]
  - Corpora separados na submissão: `business_case_original` vs `business_case_adapted`.
    A inferência de domínio usa o ORIGINAL e IGNORA o adapted (texto gerado pelo advisor).
    Quando `business_case_original` é ausente, `business_case` é tratado como o original.
  - Promoção a canônica só com evidência (data_spec, ≥N ocorrências no original, ou
    user_confirmed). Um único keyword do advisor NÃO promove entidade silenciosamente.

Estado dos testes:
  - RED hoje (Fase 0): `rich=True` (TypeError), separação de corpora e fim da contaminação.
  - GUARD (pode passar hoje): domínio legítimo de reembolso citado no ORIGINAL continua
    inferindo colaborador/solicitação — protege contra sobrecorreção na Fase 2.
"""

from __future__ import annotations

from pathlib import Path

import pytest

from factory.data.synthetic import infer_entities

FIXTURES = Path(__file__).resolve().parent / "fixtures" / "journey_fidelity"
NAV_MARKER = "<!-- navigation_spec -->"

# Texto "adaptado" pelo advisor: contém o gatilho léxico "financeiro" (hint de domínio hoje),
# mas NENHUM termo do domínio real de origem. Espelha a contaminação que a Fase 2 elimina.
ADAPTED_FINANCIAL = (
    "Em termos financeiros, projetamos economia anual e ganho de produtividade da equipe. "
    "ROI acima de 100%, payback em 6-9 meses, VPL positivo e TIR acima do custo de capital. "
    "CAPEX inicial enxuto e OPEX recorrente considerados no orçamento e no TCO."
)

# Entidades que o hint léxico 'financeiro' promove HOJE (a contaminação a ser eliminada).
CONTAMINATION = {"colaborador", "solicitacao", "aprovacao", "anexo"}


def _read(name: str) -> str:
    return (FIXTURES / name).read_text(encoding="utf-8")


def _bc_only(name: str) -> str:
    text = _read(name)
    return text.split(NAV_MARKER, 1)[0].strip() if NAV_MARKER in text else text.strip()


# --------------------------------------------------------------------------- #
# Compatibilidade da API                                                       #
# --------------------------------------------------------------------------- #
def test_default_api_still_returns_list_of_strings():
    ents = infer_entities({"business_case": _read("product_bc_with_flow.md")})
    assert isinstance(ents, list) and ents
    assert all(isinstance(e, str) for e in ents), ents


# --------------------------------------------------------------------------- #
# Nova API de proveniência (RED até a Fase 2)                                  #
# --------------------------------------------------------------------------- #
def test_rich_mode_returns_candidates_with_provenance():
    sub = {"business_case": _read("product_bc_with_flow.md")}
    try:
        candidates = infer_entities(sub, rich=True)
    except TypeError as exc:  # Fase 0: parâmetro `rich` ainda não existe → RED intencional.
        pytest.fail(
            "[Fase 2 pendente] infer_entities(..., rich=True) não implementado — "
            f"API de proveniência {{name,confidence,source,evidence}} ausente ({exc}).",
            pytrace=False,
        )
    assert isinstance(candidates, list) and candidates
    for c in candidates:
        assert isinstance(c, dict)
        assert {"name", "confidence", "source", "evidence"} <= set(c), c
        assert 0.0 <= float(c["confidence"]) <= 1.0


# --------------------------------------------------------------------------- #
# Fim da contaminação: advisor 'financeiro' NÃO promove reembolso sem evidência #
# --------------------------------------------------------------------------- #
def test_adapted_financial_terms_do_not_contaminate_ceibs_original():
    """CEIBS original (sem hint de domínio) + texto adaptado com 'financeiro' NÃO pode virar
    colaborador/solicitação/aprovação/anexo."""
    sub = {
        "business_case": ADAPTED_FINANCIAL,          # o que hoje fica gravado após o advice
        "business_case_original": _read("ceibs_pook_article.md"),
        "business_case_adapted": ADAPTED_FINANCIAL,
        "data_spec": "",
    }
    ents = set(infer_entities(sub))
    assert not (ents & CONTAMINATION), f"contaminação financeiro→reembolso: {ents & CONTAMINATION}"


def test_domain_inference_uses_original_not_adapted():
    """A inferência deve refletir o ORIGINAL (clínica) e ignorar o adapted (financeiro)."""
    sub = {
        "business_case": ADAPTED_FINANCIAL,
        "business_case_original": (
            "Plataforma de agendamento de consultas: pacientes marcam consultas com "
            "profissionais de saúde; a recepção organiza a agenda e as salas da clínica."
        ),
        "business_case_adapted": ADAPTED_FINANCIAL,
        "data_spec": "",
    }
    ents = set(infer_entities(sub))
    assert not (ents & CONTAMINATION), f"não pode inferir do adapted: {ents & CONTAMINATION}"
    assert ents & {"paciente", "profissional", "agendamento", "sala"}, \
        f"deveria inferir do original (clínica), obtido: {ents}"


# --------------------------------------------------------------------------- #
# Guard de não-regressão: reembolso legítimo citado no ORIGINAL continua       #
# --------------------------------------------------------------------------- #
def test_legit_reimbursement_domain_in_original_still_inferred():
    """Quando o domínio de reembolso está no BC ORIGINAL (evidência real), as entidades do
    domínio continuam sendo inferidas — sem regressão."""
    bc_original = _bc_only("product_bc_with_nav.md")  # produto de reembolso, cita o domínio
    sub = {"business_case": bc_original, "business_case_original": bc_original}
    ents = set(infer_entities(sub))
    assert ents & {"colaborador", "solicitacao", "aprovacao"}, \
        f"domínio de reembolso legítimo deveria inferir suas entidades, obtido: {ents}"
