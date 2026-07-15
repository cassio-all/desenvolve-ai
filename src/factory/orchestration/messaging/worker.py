"""Worker genérico de agente (§3, §8.2) — reusa `make_node`/builders atuais.

Consome só a própria inbox (`task.assigned` do Orchestrator), reconstrói o estado do
projeto a partir do Store, executa o nó do agente e publica o resultado em
`factory.orchestrator.events` — apenas `artifact.ready | task.failed | gate.blocked`.
NUNCA publica `task.assigned` (barrado por `policies.assert_can_publish`). Idempotente
por `message_id`.
"""

from __future__ import annotations

from typing import Any

from factory.memory.store import Store, get_store
from factory.observability.logging import get_logger
from factory.orchestration.agents import AGENTS
from factory.orchestration.agents.base import AgentSpec, make_node
from factory.orchestration.messaging import policies, runstate
from factory.orchestration.messaging.envelope import Envelope, MessageType, new_message
from factory.orchestration.messaging.streams import (
    GROUP_AGENTS,
    STREAM_ORCH_EVENTS,
    Bus,
    agent_inbox,
)
from factory.orchestration.router import ModelRouter

log = get_logger("worker")

_SPECS: dict[str, AgentSpec] = {a.id: a for a in AGENTS}
_SIGNAL_KEYS = ("go_live", "app_url", "source_url", "docs_url")


def _classify_error(exc: Exception) -> tuple[str, bool]:
    """(error_class, retryable) a partir do tipo da exceção (§8.4)."""
    if isinstance(exc, TimeoutError):
        return "timeout", True
    name = type(exc).__name__.lower()
    if any(k in name for k in ("model", "rate", "connection", "api")):
        return "model", True
    return "internal", True


class AgentWorker:
    def __init__(self, agent_id: str, bus: Bus, store: Store | None = None,
                 router: ModelRouter | None = None) -> None:
        if agent_id not in _SPECS:
            raise ValueError(f"agente desconhecido: {agent_id}")
        self.agent_id = agent_id
        self.spec = _SPECS[agent_id]
        self.bus = bus
        self.store = store or get_store()
        self.router = router or ModelRouter()

    # ------------------------------------------------------------------ #
    def process(self, env: Envelope) -> None:
        """Processa uma `task.assigned` (idempotente; publica exatamente um resultado)."""
        if env.type != MessageType.TASK_ASSIGNED:
            return
        if env.payload.get("agent_id") != self.agent_id:
            return  # não é para este worker
        if runstate.is_processed(self.store, self.agent_id, env.message_id):
            return  # duplicata → no-op (o efeito de negócio não se repete)

        attempt = int(env.payload.get("attempt", 1))
        try:
            update = self._run_node(env.project_id)
        except Exception as exc:  # noqa: BLE001 — falha do agente vira task.failed
            self._publish_failed(env, attempt, exc)
            runstate.mark_processed(self.store, self.agent_id, env.project_id, env.message_id)
            return

        if update.get("blocked"):
            self._publish_blocked(env, update)
        else:
            self._publish_ready(env, update)
        # ACK lógico: marca processado só depois de persistir (make_node já gravou no Store)
        # e publicar o evento de conclusão.
        runstate.mark_processed(self.store, self.agent_id, env.project_id, env.message_id)

    def _run_node(self, project_id: str) -> dict[str, Any]:
        node = make_node(self.spec, self.router)
        return node(self._build_state(project_id))

    def _build_state(self, project_id: str) -> dict[str, Any]:
        submission = self.store.memory_get("_system", project_id, "submission") or {}
        artifacts = [
            {"project_id": project_id, "agent_id": a.get("agent_id"),
             "kind": a.get("kind"), "path": a.get("path"), "content": a.get("content", {})}
            for a in self.store.list_artifacts(project_id)
        ]
        return {"project_id": project_id, "submission": submission,
                "artifacts": artifacts, "events": [], "blocked": False}

    # ------------------------------------------------------------------ #
    def _publish(self, env: Envelope, msg_type: MessageType, payload: dict) -> None:
        policies.assert_can_publish(self.agent_id, msg_type)   # barra task.assigned
        out = new_message(msg_type, project_id=env.project_id, producer=self.agent_id,
                          causation_id=env.message_id, payload=payload)
        self.bus.publish(STREAM_ORCH_EVENTS, out)

    def _publish_ready(self, env: Envelope, update: dict) -> None:
        arts = update.get("artifacts", [])
        paths = [a.get("path") for a in arts if a.get("path")]
        signals = {k: update[k] for k in _SIGNAL_KEYS if k in update}
        self._publish(env, MessageType.ARTIFACT_READY, {
            "agent_id": self.agent_id, "kind": self.spec.produces,
            "artifact_paths": paths, "wave_id": env.payload.get("wave_id"),
            "blocked": False, "signals": signals})
        log.info("worker_done", agent_id=self.agent_id, project_id=env.project_id)

    def _publish_blocked(self, env: Envelope, update: dict) -> None:
        self._publish(env, MessageType.GATE_BLOCKED, {
            "agent_id": self.agent_id,
            "blocked_status": update.get("blocked_status", "blocked"),
            "reason": update.get("block_reason", ""), "gaps": []})
        log.info("worker_blocked", agent_id=self.agent_id, project_id=env.project_id)

    def _publish_failed(self, env: Envelope, attempt: int, exc: Exception) -> None:
        error_class, retryable = _classify_error(exc)
        self._publish(env, MessageType.TASK_FAILED, {
            "agent_id": self.agent_id, "attempt": attempt,
            "error_class": error_class, "error": repr(exc)[:500], "retryable": retryable})
        log.warning("worker_failed", agent_id=self.agent_id, project_id=env.project_id,
                    error_class=error_class)

    # ------------------------------------------------------------------ #
    def run_forever(self, consumer: str | None = None,  # pragma: no cover
                    block_ms: int = 5000) -> None:
        stream = agent_inbox(self.agent_id)
        consumer = consumer or f"worker-{self.agent_id}-1"
        self.bus.ensure_group(stream, GROUP_AGENTS)
        log.info("worker_loop_start", agent_id=self.agent_id, consumer=consumer)
        import os
        while os.environ.get("FACTORY_ORCH_STOP") != "1":
            for sid, env in self.bus.read(stream, GROUP_AGENTS, consumer,
                                          count=1, block_ms=block_ms):
                try:
                    self.process(env)
                except Exception as exc:  # noqa: BLE001
                    log.warning("worker_loop_error", reason=repr(exc))
                finally:
                    self.bus.ack(stream, GROUP_AGENTS, sid)
