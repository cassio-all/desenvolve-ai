"""SMOKE-RACE-001 — o gate do 09 (backend) não pode reprovar por front ausente.

Em wave-6, 08 (front) e 09 (back) rodam em paralelo. O gate do 09 usa `smoke_backend`
(sem exigir index.html); o E2E completo (com front) roda só no gate do QA (10).
"""

from __future__ import annotations

from pathlib import Path

from factory.codegen.app_backend import render_backend
from factory.codegen.smoke import smoke_backend, smoke_e2e
from factory.orchestration.agents.base import workspace
from factory.orchestration.agents.registry import _backend_gate, _qa_gate

SLUGS = [("reembolso", "reembolso")]
SEED = {"reembolso": [{"id": 1, "valor": 100, "nome": "Ana", "email": "a@x"}]}
VALIDATION = {"reembolso": {"required": ["valor", "nome", "email"], "positive": ["valor"]}}


def _write_backend(ws: Path) -> None:
    (ws / "app" / "backend").mkdir(parents=True, exist_ok=True)
    src = render_backend(SLUGS, SEED, VALIDATION, title="App de Teste")
    (ws / "app" / "backend" / "main.py").write_text(src, encoding="utf-8")


def _write_frontend(ws: Path) -> None:
    (ws / "app" / "frontend").mkdir(parents=True, exist_ok=True)
    (ws / "app" / "frontend" / "index.html").write_text("<html>ok</html>", encoding="utf-8")


# --- smoke_backend vs smoke_e2e ------------------------------------------- #
def test_backend_only_passa_smoke_backend_mas_falha_e2e(tmp_path):
    _write_backend(tmp_path)                      # sem frontend
    assert smoke_backend(tmp_path)["ok"] is True  # backend válido → ok
    e2e = smoke_e2e(tmp_path)
    assert e2e["ok"] is False                     # E2E exige o front
    assert any("index.html" in f for f in e2e["failures"])


def test_front_e_back_validos_passam_e2e(tmp_path):
    _write_backend(tmp_path)
    _write_frontend(tmp_path)
    assert smoke_e2e(tmp_path)["ok"] is True


def test_smoke_backend_falha_com_backend_quebrado(tmp_path):
    (tmp_path / "app" / "backend").mkdir(parents=True, exist_ok=True)
    (tmp_path / "app" / "backend" / "main.py").write_text(
        "import modulo_inexistente_xyz\napp = None\n", encoding="utf-8")
    assert smoke_backend(tmp_path)["ok"] is False


# --- gate do 09 (backend) ------------------------------------------------- #
def test_backend_gate_nao_falha_por_front_ausente():
    pid = "prj-smokerace-ok"
    _write_backend(workspace(pid))                # backend válido, SEM front
    content: dict = {}
    blocked, _reason = _backend_gate({"project_id": pid}, content)
    assert blocked is False                       # 09 NÃO reprova só por falta de front
    assert content["smoke_backend"]["ok"] is True


def test_backend_gate_falha_com_backend_quebrado():
    pid = "prj-smokerace-bad"
    ws = workspace(pid)
    (ws / "app" / "backend").mkdir(parents=True, exist_ok=True)
    (ws / "app" / "backend" / "main.py").write_text(
        "import modulo_inexistente_xyz\n", encoding="utf-8")
    content: dict = {}
    blocked, _reason = _backend_gate({"project_id": pid}, content)
    assert blocked is True                        # backend quebrado ainda reprova o 09
    assert content["blocked_status"] == "failed"


# --- gate do 10 (QA/E2E) -------------------------------------------------- #
def test_qa_gate_reprova_quando_e2e_falha():
    content = {"smoke_e2e": {"ok": False,
                             "failures": ["app/frontend/index.html ausente ou vazio"]}}
    blocked, reason = _qa_gate({"project_id": "x"}, content)
    assert blocked is True
    assert content["blocked_status"] == "failed"
    assert "Smoke E2E falhou (pós 08+09)" in reason


def test_qa_gate_passa_quando_e2e_ok():
    assert _qa_gate({"project_id": "x"}, {"smoke_e2e": {"ok": True, "failures": []}}) == (False, "")
