"""Fase 0 (golden, RED até a Fase 1) — Classificador de submissão do Intake.

Contrato alvo (ADR-005): `factory.intake.classifier.classify_submission(submission)` devolve
a natureza da demanda para o Intake decidir se segue o pipeline de produto:

    {
      "classification": "product_bc" | "academic_case" | "news_pr" | "ambiguous",
      "confidence": float,              # 0..1
      "signals_found":   list[str],     # sinais presentes (personas, verbos_fluxo, ...)
      "signals_missing": list[str],     # sinais ausentes
    }

Estes testes falham HOJE porque o módulo ainda não existe (Fase 1). A falha é um
`pytest.fail` explícito (não um ImportError de coleta), então:
  - a coleção do arquivo funciona (imports de topo só usam stdlib + pytest);
  - cada teste falha pela razão certa: "classificador não implementado".

Ordem de execução: Fase 0 (fixtures/testes) → Fase 1 (implementa o classificador).
"""

from __future__ import annotations

from pathlib import Path

import pytest

FIXTURES = Path(__file__).resolve().parent / "fixtures" / "journey_fidelity"
NAV_MARKER = "<!-- navigation_spec -->"

PRODUCT_CLASSES = {"product_bc"}
NON_PRODUCT_CLASSES = {"academic_case", "news_pr", "ambiguous"}
ALL_CLASSES = PRODUCT_CLASSES | NON_PRODUCT_CLASSES

# Sinais canônicos do classificador (ver ADR-005). A Fase 1 deve usar exatamente estes nomes.
CANONICAL_SIGNALS = {
    "personas", "as_is", "escopo", "entregaveis_software",
    "aceite", "entidades", "verbos_fluxo",
}


def _read(name: str) -> str:
    return (FIXTURES / name).read_text(encoding="utf-8")


def _split_bc_nav(text: str) -> tuple[str, str]:
    """Separa business_case e navigation_spec pelo marcador da fixture with_nav."""
    if NAV_MARKER in text:
        bc, nav = text.split(NAV_MARKER, 1)
        return bc.strip(), nav.strip()
    return text.strip(), ""


def _classify(submission: dict) -> dict:
    """Carrega o classificador da Fase 1; enquanto ausente, falha com razão clara."""
    try:
        from factory.intake.classifier import classify_submission
    except ImportError as exc:  # Fase 0: módulo ainda não existe → RED intencional.
        pytest.fail(
            "[Fase 1 pendente] factory.intake.classifier.classify_submission não existe — "
            f"classificador product_bc|academic_case|news_pr|ambiguous não implementado ({exc}).",
            pytrace=False,
        )
    return classify_submission(submission)


# --------------------------------------------------------------------------- #
# Classificação por natureza da demanda                                        #
# --------------------------------------------------------------------------- #
def test_ceibs_pr_article_is_not_a_product_business_case():
    """O artigo CEIBS/POOK é notícia/PR sobre um case acadêmico — NUNCA product_bc."""
    result = _classify({"business_case": _read("ceibs_pook_article.md")})
    assert result["classification"] in {"news_pr", "academic_case"}, result
    assert result["classification"] not in PRODUCT_CLASSES


def test_product_bc_with_textual_flow_is_product():
    """BC de produto com personas + fluxo textual (sem nav explícita) → product_bc."""
    result = _classify({"business_case": _read("product_bc_with_flow.md")})
    assert result["classification"] == "product_bc", result


def test_product_bc_with_navigation_is_product():
    """BC de produto com navigation_spec explícita → product_bc."""
    bc, nav = _split_bc_nav(_read("product_bc_with_nav.md"))
    result = _classify({"business_case": bc, "navigation_spec": nav})
    assert result["classification"] == "product_bc", result


def test_vague_bc_is_ambiguous():
    """BC vago, sem personas/fluxo/escopo → ambiguous (não deve ser reescrito como produto)."""
    result = _classify({"business_case": _read("product_bc_vague.md")})
    assert result["classification"] == "ambiguous", result


# --------------------------------------------------------------------------- #
# Forma do resultado + sinais                                                  #
# --------------------------------------------------------------------------- #
def test_classification_result_shape_and_confidence():
    result = _classify({"business_case": _read("ceibs_pook_article.md")})
    assert result["classification"] in ALL_CLASSES
    assert isinstance(result["confidence"], (int, float))
    assert 0.0 <= float(result["confidence"]) <= 1.0
    assert isinstance(result["signals_found"], list)
    assert isinstance(result["signals_missing"], list)
    # Um sinal não pode estar presente e ausente ao mesmo tempo.
    assert not (set(result["signals_found"]) & set(result["signals_missing"]))


def test_product_signals_include_personas_and_flow_verbs():
    """Para um BC de produto, o classificador deve detectar personas e verbos de fluxo."""
    result = _classify({"business_case": _read("product_bc_with_flow.md")})
    found = set(result["signals_found"])
    assert "personas" in found, found
    assert "verbos_fluxo" in found, found
    # Todos os sinais reportados pertencem ao vocabulário canônico do ADR-005.
    assert found.issubset(CANONICAL_SIGNALS), found - CANONICAL_SIGNALS
