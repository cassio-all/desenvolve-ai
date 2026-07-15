"""Estado da run (§7) — a fonte da verdade vive no Store, não nas mensagens.

MVP: uma run por projeto (run_id == project_id). O estado é um documento estruturado
persistido no Store (namespace `_orch`), com paridade nos dois backends (memória/Postgres),
evitando novas tabelas/migrações. Também mora aqui o dedup de idempotência (§4.1).
"""

from __future__ import annotations

from dataclasses import asdict, dataclass, field
from datetime import datetime, timezone
from typing import Any

from factory.memory.store import Store

_ORCH_SCOPE = "_orch"
_PROCESSED_SCOPE = "_processed"


def _now() -> str:
    return datetime.now(timezone.utc).isoformat()


@dataclass
class AgentState:
    status: str = "pending"      # pending|assigned|running|ready|failed|skipped|stale
    attempt: int = 0
    last_message_id: str | None = None
    artifact_kinds: list[str] = field(default_factory=list)
    error: str | None = None


@dataclass
class RunState:
    project_id: str
    orch_mode: str = "async"
    status: str = "running"      # espelha projects.status (running|blocked|delivered|failed|…)
    current_wave: str = ""
    rework_count: int = 0
    agents: dict[str, dict] = field(default_factory=dict)   # agent_id → AgentState (dict)
    frozen: dict[str, dict] = field(default_factory=dict)   # kind → {path, hash, frozen_at}
    # Sinais de entrega acumulados dos agentes (go_live, app_url, source_url, docs_url).
    signals: dict[str, Any] = field(default_factory=dict)
    created_at: str = field(default_factory=_now)
    updated_at: str = field(default_factory=_now)

    # --- helpers ---
    def agent(self, agent_id: str) -> AgentState:
        return AgentState(**self.agents.get(agent_id, {}))

    def set_agent(self, agent_id: str, st: AgentState) -> None:
        self.agents[agent_id] = asdict(st)

    def ready_agents(self) -> set[str]:
        return {a for a, s in self.agents.items() if s.get("status") == "ready"}

    def ran_agents(self) -> set[str]:
        return {a for a, s in self.agents.items()
                if s.get("status") in ("ready", "running", "failed")}

    def frozen_kinds(self) -> set[str]:
        return set(self.frozen)


def load_run(store: Store, project_id: str) -> RunState | None:
    raw = store.memory_get(_ORCH_SCOPE, project_id, "run")
    return RunState(**raw) if raw else None


def save_run(store: Store, run: RunState) -> None:
    run.updated_at = _now()
    store.memory_put(_ORCH_SCOPE, run.project_id, "run", asdict(run))


def create_run(store: Store, project_id: str, orch_mode: str = "async") -> RunState:
    run = RunState(project_id=project_id, orch_mode=orch_mode)
    save_run(store, run)
    return run


# --- Idempotência (§4.1): dedup por message_id + agente ---------------------- #
def is_processed(store: Store, agent_id: str, message_id: str) -> bool:
    return store.memory_get(_PROCESSED_SCOPE, agent_id, message_id) is not None


def mark_processed(store: Store, agent_id: str, project_id: str, message_id: str) -> None:
    store.memory_put(_PROCESSED_SCOPE, agent_id, message_id,
                     {"project_id": project_id, "processed_at": _now()})
