"""Scans de segurança/qualidade em stdlib (redesign §28 segredos, §30 placeholders).

Sem dependências externas — roda em qualquer ambiente (inclusive sem rede). SAST/SCA
(bandit/pip-audit) são orquestrados pelo `scripts/security_scan.py` quando instalados.

Convenções:
- `scan_secrets`: procura segredos hardcoded prováveis (§28) fora dos diretórios ignorados.
- `scan_forbidden_placeholders`: procura placeholders/marcadores proibidos (§30) em arquivos
  operacionais/deliverável, ignorando `specs/templates/**` e diretórios de exemplo/análise.
"""
from __future__ import annotations

import re
from dataclasses import dataclass
from pathlib import Path

# Diretórios nunca varridos (gerados, dependências, versionamento, volumes de dados).
_IGNORE_DIRS = {
    ".git", ".venv", "node_modules", "__pycache__", ".ruff_cache", ".pytest_cache",
    ".idea", "data", "artifacts", "volumes",
}

# --- §28: padrões de segredo hardcoded (baixo falso-positivo) ---------------- #
_SECRET_PATTERNS: list[tuple[str, re.Pattern[str]]] = [
    ("private_key", re.compile(r"-----BEGIN (?:RSA |EC |OPENSSH |DSA )?PRIVATE KEY-----")),
    ("aws_access_key", re.compile(r"\bAKIA[0-9A-Z]{16}\b")),
    ("aws_secret", re.compile(r"aws_secret_access_key\s*[=:]\s*['\"][A-Za-z0-9/+=]{40}['\"]")),
    ("github_token", re.compile(r"\bghp_[A-Za-z0-9]{36}\b")),
    ("slack_token", re.compile(r"\bxox[baprs]-[A-Za-z0-9-]{10,}\b")),
    ("openai_key", re.compile(r"\bsk-[A-Za-z0-9]{20,}\b")),
    ("generic_assignment", re.compile(
        r"(?i)(?:api[_-]?key|secret|password|passwd|token)\s*[=:]\s*"
        r"['\"][A-Za-z0-9/+=_\-]{16,}['\"]")),
]

# Valores placeholder/dev conhecidos que NÃO são segredos reais (allowlist).
_SECRET_ALLOW = re.compile(
    r"(?i)(troque-esta-chave|change[_-]?me|example|placeholder|your[_-]|xxx|"
    r"factory:factory|ollama|dummy|\{\{|\$\{|<[^>]+>|redis://|postgres)")

# --- §30: placeholders/marcadores proibidos em entrega -----------------------#
_FORBIDDEN_TOKENS = re.compile(r"TODO_IMPLEMENT|CHANGE_ME|example-secret")
_RAW_PLACEHOLDER = re.compile(r"\{\{[a-z0-9_]+\}\}")

# Arquivos auto-referenciais: DEFINEM os tokens/patterns proibidos (não são violações).
_SELF_REF = ("factory/security/scan.py", "scripts/security_scan.py",
             "tests/test_security_scan.py")


@dataclass
class Finding:
    file: str
    line: int
    kind: str
    detail: str
    severity: str = "high"


def _iter_files(root: Path, rel_globs: list[str] | None = None):
    """Itera arquivos de texto sob `root`, pulando diretórios ignorados."""
    if rel_globs:
        for g in rel_globs:
            for p in root.glob(g):
                if p.is_file() and not any(part in _IGNORE_DIRS for part in p.parts):
                    yield p
        return
    for p in root.rglob("*"):
        if not p.is_file():
            continue
        if any(part in _IGNORE_DIRS for part in p.relative_to(root).parts):
            continue
        if p.suffix in (".bin", ".sqlite3", ".png", ".jpg", ".jpeg", ".pdf", ".zip", ".ico"):
            continue
        yield p


def _read_lines(p: Path) -> list[str]:
    try:
        return p.read_text(encoding="utf-8", errors="replace").splitlines()
    except Exception:  # noqa: BLE001
        return []


def scan_secrets(root: Path) -> list[Finding]:
    """§28 — segredos hardcoded prováveis. Ignora `.env.example` (valores vazios/placeholder)."""
    findings: list[Finding] = []
    for p in _iter_files(root):
        rel = p.relative_to(root).as_posix()
        if rel in (".env.example",) or rel.endswith(".lock"):
            continue
        for i, line in enumerate(_read_lines(p), 1):
            if _SECRET_ALLOW.search(line):
                continue
            for kind, pat in _SECRET_PATTERNS:
                if pat.search(line):
                    findings.append(Finding(rel, i, f"secret:{kind}",
                                            line.strip()[:80], "critical"))
                    break
    return findings


def scan_forbidden_placeholders(root: Path) -> list[Finding]:
    """§30 — placeholders/marcadores proibidos em arquivos operacionais.

    Escopo: config/deliverável (`.env.example`, `Makefile`, `infra/*.yml|*.yaml`,
    `infra/Dockerfile*`, `frontend/**`) — para tokens crus `{{...}}`. Os tokens
    `TODO_IMPLEMENT/CHANGE_ME/example-secret` são procurados também em `src/` e `scripts/`.
    Ignora `specs/templates/**` (placeholders são intencionais) e diretórios de análise.
    """
    findings: list[Finding] = []

    # 1) tokens inequívocos em código/ops
    token_globs = ["src/**/*.py", "scripts/**/*.py", "scripts/**/*.sh", "frontend/**/*",
                   "infra/*.yml", "infra/*.yaml", "infra/Dockerfile*", "Makefile", ".env.example"]
    for p in _iter_files(root, token_globs):
        rel = p.relative_to(root).as_posix()
        if any(rel.endswith(s) for s in _SELF_REF):
            continue  # o scanner define os tokens — não é violação
        for i, line in enumerate(_read_lines(p), 1):
            if _FORBIDDEN_TOKENS.search(line):
                findings.append(Finding(rel, i, "forbidden-token", line.strip()[:80]))

    # 2) placeholders crus {{...}} só em deliverável/config (source .py os usa em regex)
    raw_globs = ["frontend/**/*", "infra/*.yml", "infra/*.yaml", "infra/Dockerfile*",
                 "Makefile", ".env.example"]
    for p in _iter_files(root, raw_globs):
        for i, line in enumerate(_read_lines(p), 1):
            if _RAW_PLACEHOLDER.search(line):
                findings.append(Finding(p.relative_to(root).as_posix(), i,
                                        "raw-placeholder", line.strip()[:80]))
    return findings
