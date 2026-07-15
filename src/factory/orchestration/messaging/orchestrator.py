"""Orchestrator (§3, §6, §8, §9) — o ÚNICO que publica `task.assigned`.

Interpreta eventos dos workers, aplica o DAG em ondas com barreiras, congela artefatos,
faz o gate de FinOps antes de cada assign, controla retries/DLQ e rework com cap. O estado
da run vive no Store (fonte da verdade); as mensagens são só transporte.

Os handlers são síncronos e determinísticos (testáveis sem Redis). `run_forever()` só
adiciona o laço de leitura dos streams por cima de `handle()`.
"""

from __future__ import annotations

import os
from pathlib import Path
from typing import Callable

from factory.config import get_settings
from factory.governance.audit import AuditTrail
from factory.governance.finops import FinOps
from factory.memory.store import Store, get_store
from factory.observability.logging import get_logger
from factory.orchestration.graph import finalize_project
from factory.orchestration.messaging import dag, policies, runstate
from factory.orchestration.messaging.envelope import Envelope, MessageType, new_message
from factory.orchestration.messaging.streams import (
    GROUP_ORCH,
    STREAM_DLQ,
    STREAM_ORCH_EVENTS,
    STREAM_ORCH_INBOX,
    Bus,
    agent_inbox,
)
from factory.orchestration.messaging.runstate import RunState

log = get_logger("orch")

# Estimativa conservadora de custo por assign, usada só no gate de FinOps (§8.6).
_ASSIGN_COST_ESTIMATE_USD = 0.05


def _default_can_afford(project_id: str) -> bool:
    return FinOps().can_spend(project_id, _ASSIGN_COST_ESTIMATE_USD)


class Orchestrator:
    def __init__(
        self,
        bus: Bus,
        store: Store | None = None,
        *,
        can_afford: Callable[[str], bool] | None = None,
        rework_cap: int | None = None,
    ) -> None:
        self.bus = bus
        self.store = store or get_store()
        self._can_afford = can_afford or _default_can_afford
        self._audit = AuditTrail(self.store)
        self._cap = rework_cap if rework_cap is not None \
            else get_settings().factory_max_rework_per_project

    # ------------------------------------------------------------------ #
    # Entrada única
    # ------------------------------------------------------------------ #
    def handle(self, env: Envelope) -> None:
        """Processa uma mensagem (idempotente por message_id)."""
        if runstate.is_processed(self.store, "orchestrator", env.message_id):
            return
        handler = {
            MessageType.PROJECT_SUBMITTED: self._on_submitted,
            MessageType.ARTIFACT_READY: self._on_ready,
            MessageType.TASK_FAILED: self._on_failed,
            MessageType.GATE_BLOCKED: self._on_blocked,
            MessageType.REWORK_REQUESTED: self._on_rework,
            MessageType.USER_DECISION: self._on_user_resume,
            MessageType.PROJECT_RESUBMIT: self._on_user_resume,
        }.get(env.type)
        if handler:
            handler(env)
        runstate.mark_processed(self.store, "orchestrator", env.project_id, env.message_id)

    # ------------------------------------------------------------------ #
    # Handlers
    # ------------------------------------------------------------------ #
    def _on_submitted(self, env: Envelope) -> None:
        run = runstate.create_run(self.store, env.project_id,
                                  orch_mode=env.payload.get("orch_mode", "async"))
        self.store.update_project(env.project_id, status="running")
        self._audit.log_event("orch_run_created", project_id=env.project_id, status="ok")
        self._assign_wave(run, dag.first_wave(), causation=env.message_id)
        runstate.save_run(self.store, run)

    def _on_ready(self, env: Envelope) -> None:
        run = runstate.load_run(self.store, env.project_id)
        if not run:
            return
        agent_id = env.payload["agent_id"]
        st = run.agent(agent_id)
        st.status = "ready"
        st.last_message_id = env.message_id
        st.artifact_kinds = [env.payload.get("kind")] if env.payload.get("kind") else []
        st.error = None
        run.set_agent(agent_id, st)
        # Congela artefatos que travam ondas seguintes (§7): kind principal + navigation-graph.
        self._freeze_from_ready(run, env.payload)
        # Acumula sinais de entrega (go_live/urls) dos agentes 11/12.
        for k in ("go_live", "app_url", "source_url", "docs_url"):
            if k in (env.payload.get("signals") or {}):
                run.signals[k] = env.payload["signals"][k]
        self._audit.log_event("artifact_ready", project_id=env.project_id, agent_id=agent_id,
                              status="ok", detail={"kind": env.payload.get("kind")})
        self._advance(run, causation=env.message_id)
        runstate.save_run(self.store, run)

    def _on_blocked(self, env: Envelope) -> None:
        run = runstate.load_run(self.store, env.project_id)
        if not run:
            return
        agent_id = env.payload["agent_id"]
        blocked_status = env.payload.get("blocked_status", "blocked")
        st = run.agent(agent_id)
        st.status = "failed"
        st.error = env.payload.get("reason")
        run.set_agent(agent_id, st)
        run.status = blocked_status
        # Gate de negócio: NÃO agenda mais nada; status no Store; fim da run (§4.2).
        finalize_project(self.store, env.project_id,
                         {"blocked": True, "blocked_status": blocked_status,
                          "block_reason": env.payload.get("reason")})
        self._audit.log_event("gate_blocked", project_id=env.project_id, agent_id=agent_id,
                              status="blocked", detail={"blocked_status": blocked_status})
        runstate.save_run(self.store, run)

    def _on_failed(self, env: Envelope) -> None:
        run = runstate.load_run(self.store, env.project_id)
        if not run:
            return
        agent_id = env.payload["agent_id"]
        attempt = int(env.payload.get("attempt", 1))
        error_class = env.payload.get("error_class", "internal")
        st = run.agent(agent_id)
        if policies.should_retry(error_class, attempt):
            # Reatribui (backoff é informativo no MVP — pump determinístico não dorme).
            st.status = "assigned"
            st.attempt = attempt + 1
            run.set_agent(agent_id, st)
            self._assign(run, agent_id, dag.wave_of(agent_id), causation=env.message_id,
                         attempt=attempt + 1)
            self._audit.log_event("task_retry", project_id=env.project_id, agent_id=agent_id,
                                  status="fallback", detail={"attempt": attempt + 1})
        else:
            st.status = "failed"
            st.error = env.payload.get("error")
            run.set_agent(agent_id, st)
            self._to_dlq(env, reason=f"retries esgotados ({error_class})")
            # validação → needs_input; demais → failed.
            final_status = "needs_input" if error_class == "validation" else "failed"
            run.status = final_status
            finalize_project(self.store, env.project_id,
                             {"blocked": final_status == "needs_input",
                              "blocked_status": final_status} if final_status == "needs_input"
                             else {"blocked": False, "go_live": False})
            self._audit.log_event("task_failed_final", project_id=env.project_id,
                                  agent_id=agent_id, status="error",
                                  detail={"error_class": error_class})
        runstate.save_run(self.store, run)

    def _on_rework(self, env: Envelope) -> None:
        run = runstate.load_run(self.store, env.project_id)
        if not run:
            return
        p = env.payload
        requested_by = p.get("requested_by", "")
        # Só agentes de gate de qualidade (10, 12) pedem rework (§9).
        if requested_by not in ("10-qa-tester", "12-reviewer"):
            self._audit.log_event("rework_rejected", project_id=env.project_id,
                                  status="blocked", detail={"requested_by": requested_by,
                                                            "reason": "não é gate de qualidade"})
            return
        if not policies.can_rework(run.rework_count, self._cap):
            # Cap atingido → hard stop em needs_input (§6.3/§9).
            run.status = "needs_input"
            finalize_project(self.store, env.project_id,
                             {"blocked": True, "blocked_status": "needs_input"})
            self._audit.log_event("rework_capped", project_id=env.project_id, status="blocked",
                                  detail={"rework_count": run.rework_count, "cap": self._cap})
            runstate.save_run(self.store, run)
            return
        run.rework_count += 1
        invalidates = p.get("invalidates", [])
        # Remove o freeze dos kinds invalidados e marca os alvos como stale.
        for kind in invalidates:
            run.frozen.pop(kind, None)
        targets = dag.rework_targets(invalidates, run.ran_agents())
        for a in targets:
            st = run.agent(a)
            st.status = "stale"
            run.set_agent(a, st)
        # Reatribui a onda mínima (o 1º alvo na ordem de pipeline).
        if targets:
            first = targets[0]
            self._assign(run, first, dag.wave_of(first), causation=env.message_id)
        self._audit.log_event("rework_started", project_id=env.project_id, status="ok",
                              detail={"targets": targets, "rework_count": run.rework_count})
        runstate.save_run(self.store, run)

    def _on_user_resume(self, env: Envelope) -> None:
        """Decisão manual / reenvio pela API: retoma da onda 0 (Intake reavalia)."""
        run = runstate.load_run(self.store, env.project_id) \
            or runstate.create_run(self.store, env.project_id)
        run.status = "running"
        self.store.update_project(env.project_id, status="running")
        self._assign_wave(run, dag.first_wave(), causation=env.message_id)
        runstate.save_run(self.store, run)

    # ------------------------------------------------------------------ #
    # Avanço de onda / atribuição
    # ------------------------------------------------------------------ #
    def _advance(self, run: RunState, causation: str) -> None:
        """Avança para a onda corrente: se tudo ready → completa; senão, agenda os agentes
        pendentes da onda (respeitando os artefatos frozen exigidos)."""
        wave = self._current_wave(run)
        if wave is None:                       # todas as ondas ready → entrega
            self._complete(run, causation)
            return
        # Por definição de _current_wave, todas as ondas anteriores estão ready (barreira de
        # agentes satisfeita). Só falta liberar esta: aguarda os artefatos frozen exigidos.
        if not all(k in run.frozen_kinds() for k in wave.requires_frozen):
            return
        self._assign_wave(run, wave, causation)

    def _current_wave(self, run: RunState) -> dag.Wave | None:
        for w in dag.WAVES:
            if not all(run.agent(a).status == "ready" for a in w.agents):
                return w
        return None

    def _assign_wave(self, run: RunState, wave: dag.Wave, causation: str) -> None:
        run.current_wave = wave.id
        # Só agentes que ainda precisam rodar (pending/stale); assigned/running estão em voo.
        to_assign = [a for a in wave.agents
                     if run.agent(a).status in ("pending", "stale")]
        for agent_id in to_assign:
            if not self._can_afford(run.project_id):
                self._budget_block(run, agent_id)
                return
            self._assign(run, agent_id, wave, causation)

    def _assign(self, run: RunState, agent_id: str, wave: dag.Wave, causation: str,
                attempt: int | None = None) -> None:
        st = run.agent(agent_id)
        st.status = "assigned"
        st.attempt = attempt if attempt is not None else max(st.attempt, 1)
        run.set_agent(agent_id, st)
        deps = [a for w in dag.WAVES[: dag.WAVES.index(wave)] for a in w.agents]
        env = new_message(
            MessageType.TASK_ASSIGNED, project_id=run.project_id, producer="orchestrator",
            causation_id=causation,
            payload={"agent_id": agent_id, "attempt": st.attempt, "wave_id": wave.id,
                     "deps_satisfied": deps})
        policies.assert_can_publish("orchestrator", MessageType.TASK_ASSIGNED)
        self.bus.publish(agent_inbox(agent_id), env)
        self._audit.log_event("task_assigned", project_id=run.project_id, agent_id=agent_id,
                              status="ok", detail={"wave_id": wave.id, "attempt": st.attempt})

    def _budget_block(self, run: RunState, agent_id: str) -> None:
        run.status = "blocked"
        self.store.update_project(run.project_id, status="blocked")
        self._audit.log_event("budget_exhausted", project_id=run.project_id, agent_id=agent_id,
                              status="blocked")

    def _complete(self, run: RunState, causation: str) -> None:
        final = {"blocked": False,
                 "go_live": bool(run.signals.get("go_live")),
                 "app_url": run.signals.get("app_url"),
                 "source_url": run.signals.get("source_url"),
                 "docs_url": run.signals.get("docs_url")}
        status = finalize_project(self.store, run.project_id, final)
        run.status = status
        env = new_message(MessageType.PROJECT_COMPLETED, project_id=run.project_id,
                          producer="orchestrator", causation_id=causation,
                          payload={"status": status, "go_live": final["go_live"],
                                   "app_url": final.get("app_url")})
        policies.assert_can_publish("orchestrator", MessageType.PROJECT_COMPLETED)
        self.bus.publish(STREAM_ORCH_EVENTS, env)
        self._audit.log_event("project_completed", project_id=run.project_id, status="ok",
                              detail={"status": status})

    # ------------------------------------------------------------------ #
    # Helpers
    # ------------------------------------------------------------------ #
    def _freeze_from_ready(self, run: RunState, payload: dict) -> None:
        kind = payload.get("kind")
        if kind in dag.FREEZE_ON_READY:
            run.frozen.setdefault(kind, {"path": None, "frozen_at": runstate._now()})
        for path in payload.get("artifact_paths", []):
            stem = Path(path).stem
            if stem in dag.FREEZE_ON_READY:
                run.frozen.setdefault(stem, {"path": path, "frozen_at": runstate._now()})

    def _to_dlq(self, env: Envelope, reason: str) -> None:
        dlq = new_message(env.type, project_id=env.project_id, producer="orchestrator",
                          causation_id=env.message_id,
                          payload={**env.payload, "dlq_reason": reason})
        # DLQ é escrita do orchestrator; ignora o gate de tipos (é um espelho pra replay/ops).
        self.bus.publish(STREAM_DLQ, dlq)
        self._audit.log_event("poison_message", project_id=env.project_id, status="error",
                              detail={"reason": reason, "type": env.type.value})

    # ------------------------------------------------------------------ #
    # Laço (produção)
    # ------------------------------------------------------------------ #
    def run_forever(self, consumer: str = "orch-1", block_ms: int = 5000) -> None:  # pragma: no cover
        for stream in (STREAM_ORCH_INBOX, STREAM_ORCH_EVENTS):
            self.bus.ensure_group(stream, GROUP_ORCH)
        log.info("orch_loop_start", consumer=consumer)
        while not _stop_requested():
            for stream in (STREAM_ORCH_INBOX, STREAM_ORCH_EVENTS):
                for sid, env in self.bus.read(stream, GROUP_ORCH, consumer,
                                              count=1, block_ms=block_ms):
                    try:
                        self.handle(env)
                    except Exception as exc:  # noqa: BLE001
                        log.warning("orch_handle_error", reason=repr(exc),
                                    message_id=env.message_id)
                    finally:
                        self.bus.ack(stream, GROUP_ORCH, sid)


def _stop_requested() -> bool:  # pragma: no cover
    return os.environ.get("FACTORY_ORCH_STOP") == "1"
