#!/usr/bin/env python3
"""Hook de governança (opcional): bloqueia execuções se o orçamento diário estourou.

Wire manualmente em `.claude/settings.json` (não fazemos isso automaticamente para não
alterar permissões):

  "hooks": {
    "PreToolUse": [
      { "matcher": "Bash",
        "hooks": [{ "type": "command",
                    "command": "python .claude/hooks/finops-guard.py" }] }
    ]
  }

O hook lê o JSON do evento no stdin; se o custo diário >= orçamento, retorna decisão de
bloqueio (exit 2). Caso contrário, libera (exit 0).
"""

from __future__ import annotations

import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "src"))


def main() -> int:
    try:
        json.load(sys.stdin)  # payload do hook (não usado aqui, mas consumido)
    except Exception:
        pass
    try:
        from factory.config import get_settings
        from factory.governance.finops import FinOps

        finops = FinOps()
        if finops.cost_today() >= get_settings().finops_daily_budget_usd:
            print("⛔ Orçamento diário de tokens excedido — execução bloqueada.",
                  file=sys.stderr)
            return 2
    except Exception as exc:  # noqa: BLE001 — nunca travar por erro do próprio hook
        print(f"(finops-guard ignorado: {exc})", file=sys.stderr)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
