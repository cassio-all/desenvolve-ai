"""Envelope comum das mensagens (§4.1) — schema + validação Pydantic.

Regras: `message_id` único global (UUID v4). Payloads pequenos (só ids/paths/refs — nunca
segredos, business case inteiro ou blobs grandes; workers leem do Store). O envelope é
serializado como um único campo `data` (JSON) no Redis Stream.
"""

from __future__ import annotations

import json
import uuid
from datetime import datetime, timezone
from enum import Enum
from typing import Any

from pydantic import BaseModel, Field

SCHEMA_VERSION = 1

# Limite defensivo do corpo (§18: mensagem grande → só refs). Excedeu → erro no produtor.
MAX_PAYLOAD_BYTES = 16 * 1024


class MessageType(str, Enum):
    PROJECT_SUBMITTED = "project.submitted"
    TASK_ASSIGNED = "task.assigned"
    ARTIFACT_READY = "artifact.ready"
    TASK_FAILED = "task.failed"
    GATE_BLOCKED = "gate.blocked"
    REWORK_REQUESTED = "rework.requested"
    PROJECT_COMPLETED = "project.completed"
    # Eventos vindos da API (decisão manual / reenvio) — retomam a run.
    USER_DECISION = "user.decision"
    PROJECT_RESUBMIT = "project.resubmit"


def _now_iso() -> str:
    return datetime.now(timezone.utc).isoformat()


class Envelope(BaseModel):
    schema_version: int = SCHEMA_VERSION
    message_id: str = Field(default_factory=lambda: str(uuid.uuid4()))
    correlation_id: str                       # project_id (== run_id no MVP)
    causation_id: str | None = None           # message_id pai
    project_id: str
    type: MessageType
    ts: str = Field(default_factory=_now_iso)
    producer: str                             # api | orchestrator | 01-intake | …
    payload: dict[str, Any] = Field(default_factory=dict)

    def to_wire(self) -> dict[str, str]:
        """Serializa para os campos do Redis Stream (um único campo `data`)."""
        body = self.model_dump(mode="json")
        raw = json.dumps(body, ensure_ascii=False)
        if len(raw.encode("utf-8")) > MAX_PAYLOAD_BYTES:
            raise ValueError(
                f"mensagem {self.type} excede {MAX_PAYLOAD_BYTES} bytes — use refs, não blobs")
        return {"data": raw}

    @classmethod
    def from_wire(cls, fields: dict[str, Any]) -> Envelope:
        raw = fields.get("data") or fields.get(b"data")  # type: ignore[assignment]
        if isinstance(raw, bytes):
            raw = raw.decode("utf-8")
        return cls.model_validate(json.loads(raw))


def new_message(
    type: MessageType | str,
    *,
    project_id: str,
    payload: dict[str, Any] | None = None,
    producer: str,
    correlation_id: str | None = None,
    causation_id: str | None = None,
) -> Envelope:
    """Cria um envelope novo (message_id/ts automáticos). correlation_id default = project_id."""
    return Envelope(
        message_id=str(uuid.uuid4()),
        correlation_id=correlation_id or project_id,
        causation_id=causation_id,
        project_id=project_id,
        type=MessageType(type),
        producer=producer,
        payload=payload or {},
    )
