"""Políticas de segurança da mensageria (§8, §9).

Enforcement no código: `assert_can_publish` barra qualquer produtor que tente publicar
um tipo fora do seu papel — em especial, um agent worker NUNCA publica `task.assigned`
(só o Orchestrator). Retries e cap de rework também vivem aqui.
"""

from __future__ import annotations

import re

from factory.orchestration.messaging.envelope import MessageType as T

# Tipos que cada papel PODE publicar (§8.1).
_API_TYPES = {T.PROJECT_SUBMITTED, T.USER_DECISION, T.PROJECT_RESUBMIT}
_ORCH_TYPES = {T.TASK_ASSIGNED, T.PROJECT_COMPLETED, T.REWORK_REQUESTED}
_AGENT_TYPES = {T.ARTIFACT_READY, T.TASK_FAILED, T.GATE_BLOCKED}

_AGENT_RE = re.compile(r"^\d{2}-[a-z-]+$")   # ex.: 03-uiux


def producer_role(producer: str) -> str:
    if producer == "api":
        return "api"
    if producer == "orchestrator":
        return "orchestrator"
    if _AGENT_RE.match(producer or ""):
        return "agent"
    return "unknown"


def can_publish(producer: str, msg_type: T | str) -> bool:
    t = T(msg_type)
    role = producer_role(producer)
    if role == "api":
        return t in _API_TYPES
    if role == "orchestrator":
        return t in _ORCH_TYPES
    if role == "agent":
        return t in _AGENT_TYPES
    return False


class PolicyViolation(RuntimeError):
    """Tentativa de publicar um tipo fora do papel do produtor (violação de §8.1)."""


def assert_can_publish(producer: str, msg_type: T | str) -> None:
    if not can_publish(producer, msg_type):
        raise PolicyViolation(
            f"produtor '{producer}' não pode publicar '{T(msg_type).value}'")


# --- Retries (§8.4) --------------------------------------------------------- #
# error_class → (máx. de retentativas, backoffs em segundos)
RETRY_POLICY: dict[str, tuple[int, tuple[int, ...]]] = {
    "model": (2, (5, 30)),
    "timeout": (2, (5, 30)),
    "validation": (0, ()),      # → gate.blocked / needs_input (não retenta)
    "internal": (1, (10,)),
}


def retry_plan(error_class: str) -> tuple[int, tuple[int, ...]]:
    return RETRY_POLICY.get(error_class, RETRY_POLICY["internal"])


def should_retry(error_class: str, attempt: int) -> bool:
    """attempt é o nº da tentativa que acabou de falhar (1-based)."""
    max_retries, _ = retry_plan(error_class)
    return attempt <= max_retries


def backoff_seconds(error_class: str, attempt: int) -> int:
    _max, backoffs = retry_plan(error_class)
    if not backoffs:
        return 0
    return backoffs[min(attempt - 1, len(backoffs) - 1)]


# --- Rework (§9) ------------------------------------------------------------ #
def can_rework(rework_count: int, cap: int) -> bool:
    return rework_count < cap
