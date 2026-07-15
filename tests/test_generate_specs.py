"""Testes do gerador de especificações (generate-spec)."""

from pathlib import Path

from factory.specs.generator import generate_specs, validate_specs_inputs


def _copy_templates(tmp_path, monkeypatch):
    monkeypatch.chdir(tmp_path)
    (tmp_path / "specs" / "templates").mkdir(parents=True)
    for name in ("business-case.md", "ui-navigation.md", "data-spec.md", "api-contract.md"):
        src = Path(__file__).resolve().parents[1] / "specs" / "templates" / name
        (tmp_path / "specs" / "templates" / name).write_text(
            src.read_text(encoding="utf-8"), encoding="utf-8"
        )


def test_generate_specs_from_submission(tmp_path, monkeypatch):
    _copy_templates(tmp_path, monkeypatch)
    submission = {
        "business_case": "Portal de Reembolsos. Problema: planilhas manuais.",
        "navigation_spec": "- Login\n- Formulário\n- Confirmação",
        "constraints": {"lgpd": "mascarar CPF"},
        "data_spec": "notas fiscais, colaborador",
    }
    files, _gaps = generate_specs("prj-test", submission, "Portal de Reembolsos")

    assert "specs/business-case.md" in files
    assert "specs/ui-navigation.md" in files
    assert "specs/data-spec.md" in files
    assert "specs/api-contract.md" in files
    assert "Portal de Reembolsos" in files["specs/business-case.md"]
    assert "Login" in files["specs/ui-navigation.md"]
    assert "mascarar CPF" in files["specs/data-spec.md"]


def test_specs_derive_content_from_business_case(tmp_path, monkeypatch):
    """O problema informado no BC aparece na spec (não vira TODO)."""
    _copy_templates(tmp_path, monkeypatch)
    submission = {
        "business_case": ("Portal de Reembolsos. Problema: colaboradores perdem horas com "
                          "planilhas manuais, gerando retrabalho. Proposta de valor: fluxo "
                          "digital reduz o tempo de ciclo. Meta: reduzir de 10 para 2 dias."),
        "navigation_spec": "- Login\n- Solicitar reembolso\n- Acompanhar status",
        "data_spec": "notas fiscais, reembolso, colaborador",
    }
    files, gaps = generate_specs("prj-x", submission, "Portal de Reembolsos")
    bc = files["specs/business-case.md"]
    # A seção Problema é preenchida com o texto do domínio, não com TODO.
    assert "planilhas manuais" in bc
    assert "TODO: Qual dor" not in bc
    # A meta numérica vira KPI derivado.
    assert "2 dias" in bc
    # A navegação lista as telas informadas, não placeholders.
    nav = files["specs/ui-navigation.md"]
    assert "Solicitar reembolso" in nav
    assert "Acompanhar status" in nav
    # As entidades do domínio aparecem na spec de dados/API.
    assert "reembolso" in files["specs/data-spec.md"].lower()


def test_validate_specs_inputs_complete_ok():
    submission = {
        "business_case": ("Portal de Reembolsos. Problema: planilhas manuais geram retrabalho "
                          "e atraso no fluxo de aprovação de despesas dos colaboradores."),
        "navigation_spec": "- Login\n- Solicitar\n- Acompanhar",
        "data_spec": "reembolso, colaborador",
    }
    res = validate_specs_inputs(submission)
    assert res["ok"] is True
    assert res["needs_input"] is False
    assert res["missing"] == []


def test_validate_specs_inputs_missing_navigation():
    # user_provided sem telas → navegação continua obrigatória (NAV-OPT-001).
    submission = {"business_case": "Portal de Reembolsos. Problema: planilhas manuais " * 3,
                  "navigation_spec": "", "navigation_mode": "user_provided"}
    res = validate_specs_inputs(submission)
    assert res["needs_input"] is True
    assert "navegacao" in res["missing"]


def test_validate_specs_inputs_designed_nao_exige_navegacao():
    # designed (nav omitida) → o 03 desenha; navegação NÃO é insumo obrigatório do usuário.
    submission = {"business_case": "Portal de Reembolsos. Problema: planilhas manuais " * 3,
                  "navigation_spec": "", "navigation_mode": "designed", "data_spec": "reembolso"}
    res = validate_specs_inputs(submission)
    assert "navegacao" not in res["missing"]
    assert res["ok"] is True


def test_validate_specs_inputs_empty_submission_needs_input():
    # Submissão vazia default → designed: navegação não conta, mas problema/domínio faltam.
    res = validate_specs_inputs({"business_case": "app", "navigation_spec": ""})
    assert res["ok"] is False
    assert "problema" in res["missing"]
    assert "navegacao" not in res["missing"]
