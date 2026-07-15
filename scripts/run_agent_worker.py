#!/usr/bin/env python3
"""Sobe um worker de agente (MSG-ORCH-001). Consome só a própria inbox.

Uso:
  FACTORY_ORCH_MODE=async python scripts/run_agent_worker.py --agent 03-uiux
  # todos os agentes num único processo (dev):
  FACTORY_ORCH_MODE=async python scripts/run_agent_worker.py --all

O worker reusa make_node/builders atuais e publica só artifact.ready | task.failed |
gate.blocked. Nunca publica task.assigned (barrado por política). Requer Redis de pé.
"""

from __future__ import annotations

import argparse
import signal
import sys
import threading
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from factory.observability.logging import configure_logging, get_logger  # noqa: E402
from factory.orchestration.agents import AGENTS  # noqa: E402
from factory.orchestration.messaging.streams import RedisStreamsBus  # noqa: E402
from factory.orchestration.messaging.worker import AgentWorker  # noqa: E402

log = get_logger("run-worker")


def main() -> None:
    configure_logging()
    ap = argparse.ArgumentParser(description="Worker de agente da fábrica.")
    ap.add_argument("--agent", help="id do agente (ex.: 03-uiux)")
    ap.add_argument("--all", action="store_true", help="roda todos os agentes (uma thread cada)")
    args = ap.parse_args()

    signal.signal(signal.SIGINT, lambda *_: sys.exit(0))
    signal.signal(signal.SIGTERM, lambda *_: sys.exit(0))

    agent_ids = [a.id for a in AGENTS] if args.all else ([args.agent] if args.agent else [])
    if not agent_ids:
        ap.error("informe --agent <id> ou --all")

    # Cada worker tem seu próprio bus (conexão Redis) para não compartilhar socket entre threads.
    threads = []
    for aid in agent_ids:
        worker = AgentWorker(aid, RedisStreamsBus())
        t = threading.Thread(target=worker.run_forever, name=f"worker-{aid}", daemon=True)
        t.start()
        threads.append(t)
        log.info("worker_started", agent_id=aid)

    for t in threads:
        t.join()


if __name__ == "__main__":
    main()
