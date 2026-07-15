"""MSG-ORCH-001 — orquestração assíncrona via mensageria (casos M1–M12).

Usa um bus in-memory e um pump determinístico single-thread (orchestrator ↔ workers),
sem exigir Redis vivo. O Store (conftest = in-memory) é a fonte da verdade.
"""

from __future__ import annotations

import pytest

from factory.memory.store import get_store
from factory.orchestration.agents import AGENTS
from factory.orchestration.messaging import dag, policies, runstate
from factory.orchestration.messaging.envelope import (
    MAX_PAYLOAD_BYTES,
    Envelope,
    MessageType,
    new_message,
)
from factory.orchestration.messaging.orchestrator import Orchestrator
from factory.orchestration.messaging.streams import (
    GROUP_AGENTS,
    GROUP_ORCH,
    STREAM_DLQ,
    STREAM_ORCH_EVENTS,
    STREAM_ORCH_INBOX,
    InMemoryBus,
    agent_inbox,
)
from factory.orchestration.messaging.worker import AgentWorker
from factory.orchestration.router import ModelRouter
from factory.orchestration.service import create_project

RICH_BC = (
    "Problema, dor, impacto e urgencia no reembolso. Estrategia, OKR, crescimento, "
    "eficiencia, risco e vantagem competitiva. Valor, resolve, solucao, diferenciada, unica, "
    "cliente e negocio. Reducao de custo, produtividade, receita, qualidade, 30% e R$. ROI, "
    "payback, VPL, TIR, margem, CAPEX, OPEX, TCO e orcamento. Tecnologia, stack, dados, "
    "processo, equipe e dependencia. Risco, LGPD, seguranca, mitigacao, contingencia e adocao. "
    "Fase, milestone, roadmap, owner, governanca, KPI e criterio de sucesso. Dados, benchmark, "
    "piloto, PoC, entrevista, hipotese, premissa, transparente e fonte."
)


def _project(bc: str = RICH_BC, **extra) -> str:
    return create_project({"business_case": bc, "navigation_spec": "",
                           "navigation_mode": "designed", "auto_cutoff": True,
                           "data_spec": "Reembolsos, despesas, colaboradores.", **extra})


def _submit(bus: InMemoryBus, project_id: str) -> None:
    bus.publish(STREAM_ORCH_INBOX,
                new_message(MessageType.PROJECT_SUBMITTED, project_id=project_id,
                            producer="api", payload={"orch_mode": "async"}))


def _all_workers(bus: InMemoryBus) -> dict[str, AgentWorker]:
    router = ModelRouter()
    store = get_store()
    return {a.id: AgentWorker(a.id, bus, store, router) for a in AGENTS}


def _pump(bus: InMemoryBus, orch: Orchestrator, workers: dict[str, AgentWorker],
          max_rounds: int = 80) -> None:
    for _ in range(max_rounds):
        progressed = False
        for stream in (STREAM_ORCH_INBOX, STREAM_ORCH_EVENTS):
            for env in bus.drain(stream, GROUP_ORCH):
                orch.handle(env)
                progressed = True
        for w in workers.values():
            for env in bus.drain(agent_inbox(w.agent_id), GROUP_AGENTS, f"w-{w.agent_id}"):
                w.process(env)
                progressed = True
        if not progressed:
            return
    raise AssertionError("pump não convergiu (possível loop/barreira presa)")


def _assigned_agents(bus: InMemoryBus) -> set[str]:
    """Agentes que receberam task.assigned (inspeciona todas as inboxes)."""
    out = set()
    for a in dag.all_agents():
        for env in bus.all_of(agent_inbox(a)):
            if env.type == MessageType.TASK_ASSIGNED:
                out.add(env.payload["agent_id"])
    return out


# --------------------------------------------------------------------------- #
# Envelope / infra
# --------------------------------------------------------------------------- #
def test_envelope_roundtrip_e_limite_de_tamanho():
    e = new_message(MessageType.TASK_ASSIGNED, project_id="p", producer="orchestrator",
                    payload={"agent_id": "03-uiux"})
    assert Envelope.from_wire(e.to_wire()).message_id == e.message_id
    huge = new_message(MessageType.ARTIFACT_READY, project_id="p", producer="03-uiux",
                       payload={"blob": "x" * (MAX_PAYLOAD_BYTES + 1)})
    with pytest.raises(ValueError):
        huge.to_wire()


def test_dag_produces_sem_drift_do_registry():
    assert dag.AGENT_PRODUCES == {a.id: a.produces for a in AGENTS}


# --------------------------------------------------------------------------- #
# M1 — project.submitted → só 01-intake
# --------------------------------------------------------------------------- #
def test_m1_submitted_agenda_so_intake():
    bus = InMemoryBus()
    orch = Orchestrator(bus, get_store(), can_afford=lambda _p: True)
    pid = _project()
    _submit(bus, pid)
    for env in bus.drain(STREAM_ORCH_INBOX, GROUP_ORCH):
        orch.handle(env)
    assert _assigned_agents(bus) == {"01-intake"}


# --------------------------------------------------------------------------- #
# M2 — Intake blocked → nenhum assign 02+
# --------------------------------------------------------------------------- #
def test_m2_intake_blocked_nao_agenda_02():
    bus = InMemoryBus()
    orch = Orchestrator(bus, get_store(), can_afford=lambda _p: True)
    pid = _project(bc="Fazer um app.")   # BC fraco → Intake bloqueia
    _submit(bus, pid)
    _pump(bus, orch, _all_workers(bus))
    assert _assigned_agents(bus) == {"01-intake"}
    assert get_store().get_project(pid)["status"] in ("blocked", "needs_input")


# --------------------------------------------------------------------------- #
# M3/M5 + DoD — pipeline async completo com 03∥04 e 08∥09 → delivered
# --------------------------------------------------------------------------- #
def test_m3_m5_pipeline_async_completo_delivered():
    bus = InMemoryBus()
    orch = Orchestrator(bus, get_store(), can_afford=lambda _p: True)
    pid = _project()
    _submit(bus, pid)
    _pump(bus, orch, _all_workers(bus))

    assert get_store().get_project(pid)["status"] == "delivered"
    # todos os 12 agentes foram atribuídos (inclui os pares paralelos 03∥04, 08∥09)
    assert _assigned_agents(bus) == set(dag.all_agents())
    run = runstate.load_run(get_store(), pid)
    assert run.agent("03-uiux").status == "ready"
    assert run.agent("04-business-analyst").status == "ready"
    assert run.agent("12-reviewer").status == "ready"
    # project.completed publicado
    completed = [e for e in bus.all_of(STREAM_ORCH_EVENTS)
                 if e.type == MessageType.PROJECT_COMPLETED]
    assert completed and completed[0].payload["status"] == "delivered"


# --------------------------------------------------------------------------- #
# M4 — só 03 ready → onda 3 (05) não inicia
# --------------------------------------------------------------------------- #
def test_m4_barreira_espera_o_par():
    store = get_store()
    orch = Orchestrator(InMemoryBus(), store, can_afford=lambda _p: True)
    run = runstate.create_run(store, "prj-m4")
    run.set_agent("01-intake", runstate.AgentState(status="ready"))
    run.set_agent("02-project-manager", runstate.AgentState(status="ready"))
    run.set_agent("03-uiux", runstate.AgentState(status="ready"))
    # 04 ainda pendente → barreira da onda 2 não satisfeita
    w2 = dag.wave_by_id("wave-2-discovery")
    assert dag.barrier_satisfied(w2, run.ready_agents(), run.frozen_kinds()) is False
    orch._advance(run, causation="x")
    assert orch.bus.all_of(agent_inbox("05-solution-architect")) == []  # 05 não agendado


# --------------------------------------------------------------------------- #
# M6 — task.assigned duplicado → efeito único (idempotência)
# --------------------------------------------------------------------------- #
def test_m6_idempotencia_task_assigned():
    bus = InMemoryBus()
    store = get_store()
    pid = _project()
    worker = AgentWorker("01-intake", bus, store, ModelRouter())
    assign = new_message(MessageType.TASK_ASSIGNED, project_id=pid, producer="orchestrator",
                         payload={"agent_id": "01-intake", "attempt": 1, "wave_id": "wave-0"})
    worker.process(assign)
    worker.process(assign)   # duplicata
    ready = [e for e in bus.all_of(STREAM_ORCH_EVENTS)
             if e.type in (MessageType.ARTIFACT_READY, MessageType.GATE_BLOCKED)]
    assert len(ready) == 1   # um único resultado


# --------------------------------------------------------------------------- #
# M7 — worker NÃO pode publicar task.assigned (§8.1)
# --------------------------------------------------------------------------- #
def test_m7_worker_nao_publica_task_assigned():
    assert policies.can_publish("03-uiux", MessageType.TASK_ASSIGNED) is False
    assert policies.can_publish("orchestrator", MessageType.TASK_ASSIGNED) is True
    with pytest.raises(policies.PolicyViolation):
        policies.assert_can_publish("09-backend-dev", MessageType.TASK_ASSIGNED)


# --------------------------------------------------------------------------- #
# M8 — falha de modelo esgota retries → DLQ + failed
# --------------------------------------------------------------------------- #
def test_m8_retries_esgotam_para_dlq():
    bus = InMemoryBus()
    store = get_store()
    orch = Orchestrator(bus, store, can_afford=lambda _p: True)
    pid = _project()
    runstate.create_run(store, pid)
    orch._on_ready  # noqa: B018 — só para clareza
    # 3 falhas de modelo (attempt 1,2,3): as 2 primeiras reatribuem, a 3ª → DLQ.
    for attempt in (1, 2, 3):
        fail = new_message(MessageType.TASK_FAILED, project_id=pid, producer="09-backend-dev",
                           payload={"agent_id": "09-backend-dev", "attempt": attempt,
                                    "error_class": "model", "error": "boom", "retryable": True})
        orch.handle(fail)
    dlq = [e for e in bus.all_of(STREAM_DLQ)]
    assert dlq, "esperava mensagem na DLQ após esgotar retries"
    assert get_store().get_project(pid)["status"] == "failed"


# --------------------------------------------------------------------------- #
# M9 — rework do 08 invalida frontend-app → 08 e dependentes stale/reassigned
# --------------------------------------------------------------------------- #
def test_m9_rework_reassign_e_stale():
    bus = InMemoryBus()
    store = get_store()
    orch = Orchestrator(bus, store, can_afford=lambda _p: True)
    pid = _project()
    run = runstate.create_run(store, pid)
    for a in ("08-frontend-dev", "09-backend-dev", "10-qa-tester"):
        run.set_agent(a, runstate.AgentState(status="ready"))
    run.frozen["frontend-app"] = {"path": "x"}
    runstate.save_run(store, run)

    rework = new_message(MessageType.REWORK_REQUESTED, project_id=pid, producer="orchestrator",
                         payload={"target_agent_id": "08-frontend-dev",
                                  "requested_by": "10-qa-tester",
                                  "invalidates": ["frontend-app"]})
    orch.handle(rework)
    run2 = runstate.load_run(store, pid)
    assert run2.rework_count == 1
    assert run2.agent("10-qa-tester").status == "stale"        # dependente marcado stale
    assert "frontend-app" not in run2.frozen                   # freeze removido
    assert "08-frontend-dev" in _assigned_agents(bus)          # 08 reatribuído


# --------------------------------------------------------------------------- #
# M10 — rework acima do cap → stop (needs_input)
# --------------------------------------------------------------------------- #
def test_m10_rework_acima_do_cap_para():
    bus = InMemoryBus()
    store = get_store()
    orch = Orchestrator(bus, store, can_afford=lambda _p: True, rework_cap=1)
    pid = _project()
    run = runstate.create_run(store, pid)
    run.rework_count = 1   # já no cap
    runstate.save_run(store, run)
    rework = new_message(MessageType.REWORK_REQUESTED, project_id=pid, producer="orchestrator",
                         payload={"requested_by": "12-reviewer", "invalidates": ["frontend-app"]})
    orch.handle(rework)
    assert get_store().get_project(pid)["status"] == "needs_input"


# --------------------------------------------------------------------------- #
# M11 — sem orçamento FinOps → não agenda
# --------------------------------------------------------------------------- #
def test_m11_budget_exhausted_nao_agenda():
    bus = InMemoryBus()
    orch = Orchestrator(bus, get_store(), can_afford=lambda _p: False)   # sem budget
    pid = _project()
    _submit(bus, pid)
    for env in bus.drain(STREAM_ORCH_INBOX, GROUP_ORCH):
        orch.handle(env)
    assert _assigned_agents(bus) == set()                 # nada agendado
    assert get_store().get_project(pid)["status"] == "blocked"


# --------------------------------------------------------------------------- #
# M12 — modo sync é o default (regressão zero)
# --------------------------------------------------------------------------- #
def test_m12_default_mode_is_sync():
    # O DEFAULT do código é sync (regressão zero) — robusto a override de .env/ambiente.
    from factory.config import Settings
    assert Settings.model_fields["factory_orch_mode"].default == "sync"
