"""Grafo de dependências em ondas (§6) — DAG VERSIONADO, não inferido em runtime.

O Orchestrator carrega estas ondas e decide ordem/paralelismo. Agentes nunca decidem
quem roda em seguida. Barreira = todos os agentes da onda `ready` + artefatos frozen
exigidos presentes.
"""

from __future__ import annotations

from dataclasses import dataclass, field

# Kind do artefato principal produzido por cada agente (fonte: registry AGENTS.produces —
# um teste de drift garante que este mapa não diverge do registry).
AGENT_PRODUCES: dict[str, str] = {
    "01-intake": "intake-assessment",
    "02-project-manager": "skills-plan",
    "03-uiux": "ux-design",
    "04-business-analyst": "business-analysis",
    "05-solution-architect": "solution-architecture",
    "06-data-architect": "data-architecture",
    "07-api-designer": "api-contract",
    "08-frontend-dev": "frontend-app",
    "09-backend-dev": "backend-app",
    "10-qa-tester": "test-report",
    "11-devsecops": "deploy",
    "12-reviewer": "review-report",
}


@dataclass(frozen=True)
class Wave:
    id: str
    agents: tuple[str, ...]
    # Kinds de artefato que precisam estar FROZEN antes de liberar esta onda (§6.2/§7).
    requires_frozen: tuple[str, ...] = field(default_factory=tuple)


# DAG MVP (§6.1). 03∥04 e 08∥09 são os únicos pares paralelos.
WAVES: tuple[Wave, ...] = (
    Wave("wave-0-intake", ("01-intake",)),
    Wave("wave-1-pm", ("02-project-manager",)),
    Wave("wave-2-discovery", ("03-uiux", "04-business-analyst")),
    Wave("wave-3-solution", ("05-solution-architect",)),
    Wave("wave-4-data", ("06-data-architect",)),
    Wave("wave-5-api", ("07-api-designer",)),
    # Engenharia só libera com o contrato de API frozen (§7).
    Wave("wave-6-engineering", ("08-frontend-dev", "09-backend-dev"),
         requires_frozen=("api-contract",)),
    Wave("wave-7-qa", ("10-qa-tester",)),
    Wave("wave-8-devsecops", ("11-devsecops",)),
    Wave("wave-9-review", ("12-reviewer",)),
)

# Kinds "frozen" ao ficarem ready (congelam a entrada da engenharia). api-contract sempre;
# navigation-graph quando presente (NAV-OPT coexiste) — freeze best-effort no orchestrator.
FREEZE_ON_READY: frozenset[str] = frozenset({"api-contract", "navigation-graph", "data-architecture"})

_ALL_AGENTS: tuple[str, ...] = tuple(a for w in WAVES for a in w.agents)


def all_agents() -> tuple[str, ...]:
    return _ALL_AGENTS


def first_wave() -> Wave:
    return WAVES[0]


def wave_by_id(wave_id: str) -> Wave | None:
    return next((w for w in WAVES if w.id == wave_id), None)


def wave_index_of(agent_id: str) -> int:
    for i, w in enumerate(WAVES):
        if agent_id in w.agents:
            return i
    raise KeyError(agent_id)


def wave_of(agent_id: str) -> Wave:
    return WAVES[wave_index_of(agent_id)]


def wave_after(wave: Wave) -> Wave | None:
    idx = WAVES.index(wave)
    return WAVES[idx + 1] if idx + 1 < len(WAVES) else None


def is_last_wave(wave: Wave) -> bool:
    return WAVES.index(wave) == len(WAVES) - 1


def barrier_satisfied(wave: Wave, ready_agents: set[str], frozen_kinds: set[str]) -> bool:
    """Onda concluída: todos os agentes `ready` E os kinds exigidos frozen (§6.2)."""
    if not all(a in ready_agents for a in wave.agents):
        return False
    return all(k in frozen_kinds for k in wave.requires_frozen)


def pending_in_wave(wave: Wave, ready_agents: set[str]) -> list[str]:
    return [a for a in wave.agents if a not in ready_agents]


def rework_targets(invalidated_kinds: list[str], ran_agents: set[str]) -> list[str]:
    """Onda mínima de rework (§9): reexecuta o agente que produz cada kind invalidado e
    TODOS os agentes já executados em ondas posteriores (dependentes), em ordem de pipeline.
    Ex.: invalidar `api-contract` → 07 + (08,09,10,11,12 que já rodaram)."""
    producers = [AGENT_PRODUCES_INV.get(k) for k in invalidated_kinds]
    producers = [p for p in producers if p]
    if not producers:
        return []
    start = min(wave_index_of(p) for p in producers)
    targets: list[str] = []
    for i, w in enumerate(WAVES):
        if i < start:
            continue
        for a in w.agents:
            if a in ran_agents or a in producers:
                targets.append(a)
    # Dedup preservando ordem.
    seen: set[str] = set()
    return [a for a in targets if not (a in seen or seen.add(a))]


AGENT_PRODUCES_INV: dict[str, str] = {v: k for k, v in AGENT_PRODUCES.items()}
