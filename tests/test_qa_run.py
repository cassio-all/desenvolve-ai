"""Testes do QA executável (10) — veredito real — e do gerador de testes da app (FASE 6)."""

from __future__ import annotations

import json
from pathlib import Path

from factory.codegen.app_backend import build_validation, render_backend
from factory.codegen.app_tests import render_app_tests
from factory.codegen.smoke import run_qa

DOMAIN_MODEL = {"entities": [{"name": "reembolso", "label": "Reembolso", "fields": [
    {"name": "id", "type": "integer", "required": False},
    {"name": "valor", "type": "number", "required": True},
    {"name": "nome", "type": "string", "required": True},
]}]}
SLUGS = [("reembolso", "reembolso")]


def _materialize(ws: Path, validation: dict) -> None:
    (ws / "app" / "backend").mkdir(parents=True, exist_ok=True)
    (ws / "specs").mkdir(parents=True, exist_ok=True)
    seed = {"reembolso": [{"id": 1, "valor": 50, "nome": "Ana"}]}
    (ws / "app" / "backend" / "main.py").write_text(
        render_backend(SLUGS, seed, validation), "utf-8")
    (ws / "specs" / "domain-model.json").write_text(json.dumps(DOMAIN_MODEL), "utf-8")


def test_run_qa_passes_when_rules_enforced(tmp_path):
    _materialize(tmp_path, build_validation(DOMAIN_MODEL))
    res = run_qa(tmp_path)
    assert res["verdict"] == "passed"
    assert res["cases_total"] > 3
    assert res["cases_failed"] == 0
    assert any("valor>0" in c["name"] for c in res["cases"])   # regra de negócio exercitada


def test_run_qa_fails_when_rules_not_enforced(tmp_path):
    # Backend sem validação, mas o domínio exige `valor` obrigatório e > 0 → casos reprovam.
    _materialize(tmp_path, {})
    res = run_qa(tmp_path)
    assert res["verdict"] == "failed"
    assert res["cases_failed"] >= 1


def test_run_qa_fails_without_backend(tmp_path):
    res = run_qa(tmp_path)
    assert res["verdict"] == "failed"


def test_render_app_tests_is_valid_pytest():
    src = render_app_tests(SLUGS, DOMAIN_MODEL)
    compile(src, "test_app.py", "exec")                        # é Python válido
    assert "from backend.main import app" in src
    assert "def test_create_reembolso_valido" in src
    assert "def test_create_reembolso_valor_positivo_422" in src
