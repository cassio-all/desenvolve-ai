"""Ponte da API para a mensageria (§11). A API só ENFILEIRA — nunca roda o pipeline
inline no modo async. Se o broker (Redis Streams) estiver indisponível, o chamador
decide o fallback (tipicamente executar sync), para não perder submissões.
"""

from __future__ import annotations

from factory.observability.logging import get_logger
from factory.orchestration.messaging.envelope import MessageType, new_message
from factory.orchestration.messaging.streams import STREAM_ORCH_INBOX, RedisStreamsBus

log = get_logger("orch-client")


def enqueue_submitted(project_id: str, orch_mode: str = "async") -> str:
    """Publica `project.submitted` na inbox do Orchestrator. Levanta se o broker falhar."""
    bus = RedisStreamsBus()
    env = new_message(MessageType.PROJECT_SUBMITTED, project_id=project_id, producer="api",
                      payload={"submission_ref": "_system/submission", "orch_mode": orch_mode})
    sid = bus.publish(STREAM_ORCH_INBOX, env)
    log.info("orch_enqueued", project_id=project_id, message_id=env.message_id)
    return sid
