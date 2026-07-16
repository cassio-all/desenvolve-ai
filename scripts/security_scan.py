#!/usr/bin/env python3
"""Scan de segurança/qualidade da fábrica (redesign §25.5, §28, §30 / gate §26).

Executa, em ordem:
  1. §28  — segredos hardcoded (stdlib, sempre roda);
  2. §30  — placeholders/marcadores proibidos em arquivos operacionais (stdlib);
  3. SAST — `bandit` (se instalado; senão NOT_AVAILABLE);
  4. SCA  — `pip-audit` (se instalado; senão NOT_AVAILABLE).

Exit != 0 se houver segredo detectado, placeholder proibido, ou vulnerabilidade/finding
crítico do bandit — coerente com os quality gates (§26). NOT_AVAILABLE não bloqueia.

Uso:
    python scripts/security_scan.py [--evidence artifacts/redesign/evidence/security-scan.txt]
"""
from __future__ import annotations

import argparse
import shutil
import subprocess
import sys
from datetime import datetime, timezone
from pathlib import Path

REPO = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO / "src"))
from factory.security import scan_forbidden_placeholders, scan_secrets  # noqa: E402


def _run_tool(name: str, args: list[str]) -> tuple[str, int, str]:
    """Roda uma ferramenta se presente. Retorna (status, exit, resumo)."""
    if not (shutil.which(name) or (REPO / ".venv" / "bin" / name).exists()):
        return "NOT_AVAILABLE", 0, f"{name} não instalado (offline/sandbox)"
    exe = str(REPO / ".venv" / "bin" / name)
    exe = exe if Path(exe).exists() else name
    try:
        p = subprocess.run([exe, *args], cwd=REPO, capture_output=True, text=True, timeout=180)
    except Exception as exc:  # noqa: BLE001
        return "ERROR", 1, f"{name}: {exc}"
    tail = (p.stdout + p.stderr).strip().splitlines()[-3:]
    status = "PASSED" if p.returncode == 0 else "FINDINGS"
    return status, p.returncode, " | ".join(tail)[:300]


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--evidence", default="")
    args = ap.parse_args()

    lines: list[str] = [f"# security-scan — {datetime.now(timezone.utc).isoformat()}"]
    blocking = 0

    # 1) §28 — segredos
    secrets = scan_secrets(REPO)
    lines.append(f"\n## §28 segredos hardcoded: {'FALHOU' if secrets else 'OK'} "
                 f"({len(secrets)} achado(s))")
    for f in secrets[:20]:
        lines.append(f"  [{f.severity}] {f.file}:{f.line} {f.kind} — {f.detail}")
    blocking += len(secrets)

    # 2) §30 — placeholders proibidos
    placeholders = scan_forbidden_placeholders(REPO)
    lines.append(f"\n## §30 placeholders proibidos: {'FALHOU' if placeholders else 'OK'} "
                 f"({len(placeholders)} achado(s))")
    for f in placeholders[:20]:
        lines.append(f"  [{f.severity}] {f.file}:{f.line} {f.kind} — {f.detail}")
    blocking += len(placeholders)

    # 3) SAST — bandit
    st, rc, summary = _run_tool("bandit", ["-r", "src", "-q", "-ll"])
    lines.append(f"\n## SAST (bandit): {st} — {summary}")
    if st == "FINDINGS":
        blocking += 1

    # 4) SCA — pip-audit
    st, rc, summary = _run_tool("pip-audit", ["-r", "requirements.txt"])
    lines.append(f"\n## SCA (pip-audit): {st} — {summary}")
    # SCA vulnerabilidade também é gate; conta como bloqueante se FINDINGS.
    if st == "FINDINGS":
        blocking += 1

    verdict = "FAILED" if blocking else "PASSED"
    lines.append(f"\nRESULT: {verdict} (bloqueantes={blocking})")
    report = "\n".join(lines)
    print(report)
    if args.evidence:
        out = Path(args.evidence)
        out.parent.mkdir(parents=True, exist_ok=True)
        out.write_text(report + "\n", encoding="utf-8")
    return 1 if blocking else 0


if __name__ == "__main__":
    raise SystemExit(main())
