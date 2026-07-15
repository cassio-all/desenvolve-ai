"""Orquestração assíncrona segura via mensageria local (Redis Streams) — MSG-ORCH-001.

Princípio de segurança: a mensageria transporta *trabalho autorizado*; não autoriza
trabalho novo. Só o Orchestrator publica `task.assigned`; workers só publicam
`artifact.ready | task.failed | gate.blocked`. O Store (Postgres) é a fonte da verdade.
"""

from __future__ import annotations

from factory.orchestration.messaging.envelope import (
    Envelope,
    MessageType,
    new_message,
)

__all__ = ["Envelope", "MessageType", "new_message"]
