#!/usr/bin/env python3
"""Sobe o processo Orchestrator (MSG-ORCH-001) — o único que publica task.assigned.

Uso:
  FACTORY_ORCH_MODE=async python scripts/run_orchestrator.py

Lê `factory.orchestrator.inbox` e `factory.orchestrator.events` (consumer group `orch`),
aplica o DAG em ondas e agenda os agentes. Requer Redis de pé (streams no DB dedicado
FACTORY__REDIS_STREAMS_URL / redis_streams_url). Ctrl+C encerra.
"""

from __future__ import annotations

import signal
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from factory.observability.logging import configure_logging, get_logger  # noqa: E402
from factory.orchestration.messaging.orchestrator import Orchestrator  # noqa: E402
from factory.orchestration.messaging.streams import RedisStreamsBus  # noqa: E402

log = get_logger("run-orch")


def main() -> None:
    configure_logging()
    signal.signal(signal.SIGINT, lambda *_: sys.exit(0))
    signal.signal(signal.SIGTERM, lambda *_: sys.exit(0))
    orch = Orchestrator(RedisStreamsBus())
    log.info("orchestrator_up")
    orch.run_forever(consumer="orch-1")


if __name__ == "__main__":
    main()
