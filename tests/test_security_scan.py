"""Testes dos scans de segurança/qualidade (redesign §28 segredos, §30 placeholders).

Inclui os gates reais: o repositório NÃO pode conter segredos hardcoded nem placeholders
proibidos em arquivos operacionais.
"""

from __future__ import annotations

from pathlib import Path

from factory.security import scan_forbidden_placeholders, scan_secrets

REPO = Path(__file__).resolve().parents[1]


def test_secret_scan_detects_planted_secret(tmp_path):
    # Chave privada montada em runtime para NÃO casar como literal no fonte deste teste.
    fake = "-----BEGIN " + "PRIVATE KEY-----\nQUJDRA==\n-----END " + "PRIVATE KEY-----"
    (tmp_path / "leak.txt").write_text(fake, encoding="utf-8")
    findings = scan_secrets(tmp_path)
    assert findings, "esperava detectar a chave privada plantada"
    assert findings[0].severity == "critical"


def test_placeholder_scan_detects_forbidden(tmp_path):
    (tmp_path / ".env.example").write_text(
        "SECRET=" + "CHANGE" + "_ME\nURL={{rota}}\n", encoding="utf-8")
    findings = scan_forbidden_placeholders(tmp_path)
    kinds = {f.kind for f in findings}
    assert "forbidden-token" in kinds
    assert "raw-placeholder" in kinds


def test_repo_has_no_hardcoded_secrets():
    """Gate §28/§26 — nenhum segredo versionado no repositório da fábrica."""
    findings = scan_secrets(REPO)
    assert not findings, "segredos hardcoded: " + "; ".join(
        f"{f.file}:{f.line} {f.kind}" for f in findings[:5])


def test_repo_has_no_forbidden_placeholders():
    """Gate §30 — sem placeholders/marcadores proibidos em arquivos operacionais."""
    findings = scan_forbidden_placeholders(REPO)
    assert not findings, "placeholders proibidos: " + "; ".join(
        f"{f.file}:{f.line} {f.kind}" for f in findings[:5])
