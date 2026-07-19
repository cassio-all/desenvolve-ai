"""Grafo LangGraph que orquestra os 12 agentes (Orquestrador de Agentes).

Fluxo (linear com gates):
  01 Intake ──(aprovado)──▶ 02 PM ▶ 03 UX ▶ 04 BA ▶ 05 Arq.Solução ▶ 06 Arq.Dados
     └──(bloqueado)──▶ END           ▶ 07 API ▶ 08 Front ▶ 09 Back ▶ 10 QA
                                      ▶ 11 DevSecOps ▶ 12 Reviewer ─(go-live)─▶ END
"""

from __future__ import annotations

import asyncio
from datetime import datetime, timezone
from typing import Any

from factory.config import get_settings
from factory.governance.audit import AuditTrail
from factory.memory.store import get_store
from factory.observability.logging import get_logger
from factory.orchestration.agents import AGENTS
from factory.orchestration.agents.base import AgentSpec, make_node
from factory.orchestration.router import ModelRouter
from factory.orchestration.state import FactoryState

log = get_logger("graph")

# Ordem sequencial dos agentes no pipeline.
_SEQUENCE = [a.id for a in AGENTS]


def _checkpointer():
    """Checkpointer do LangGraph: Postgres se disponível, senão em memória."""
    try:
        from langgraph.checkpoint.memory import MemorySaver

        return MemorySaver()
    except Exception:  # pragma: no cover
        return None


def build_graph(router: ModelRouter | None = None):
    from langgraph.graph import END, StateGraph

    router = router or ModelRouter()
    g = StateGraph(FactoryState)

    for spec in AGENTS:
        g.add_node(spec.id, make_node(spec, router))

    g.set_entry_point(_SEQUENCE[0])

    # Gate genérico após cada nó: bloqueado (Intake/PM/…) → END; senão segue ao próximo.
    # Antes só o Intake (01) tinha gate; agora qualquer bloqueio (ex.: PM em needs_input)
    # interrompe o pipeline, para a engenharia não rodar sobre spec incompleta.
    def _route_after(next_id: str):
        def _route(state: FactoryState) -> str:
            return END if state.get("blocked") else next_id
        return _route

    for src, dst in zip(_SEQUENCE, _SEQUENCE[1:]):
        g.add_conditional_edges(src, _route_after(dst), {END: END, dst: dst})
    g.add_edge(_SEQUENCE[-1], END)

    cp = _checkpointer()
    return g.compile(checkpointer=cp) if cp else g.compile()


def _merge(state: FactoryState, update: dict) -> None:
    """Aplica o update de um nó ao estado (append em listas, overwrite no resto)."""
    for key, value in update.items():
        if key in ("artifacts", "events"):
            state[key] = state.get(key, []) + value  # type: ignore[assignment]
        else:
            state[key] = value  # type: ignore[literal-required]


def _run_sequential(initial: FactoryState, router: ModelRouter | None = None) -> FactoryState:
    """Executor sequencial (fallback quando o LangGraph não está instalado).

    Honra o gate do Intake e a cadeia linear 02→12, reproduzindo o comportamento do grafo.
    """
    router = router or ModelRouter()
    state: FactoryState = dict(initial)  # type: ignore[assignment]
    for spec in AGENTS:
        _merge(state, make_node(spec, router)(state))
        if state.get("blocked"):
            break  # bloqueio em qualquer nó (Intake/PM/…) → encerra o pipeline
    return state


def compute_waves(agents: list[AgentSpec]) -> list[list[AgentSpec]]:
    """Ondas de execução derivadas das dependências EXPLÍCITAS (`reads` → `produces`).

    Cada onda contém os agentes cujas dependências já foram satisfeitas por ondas
    anteriores — agentes independentes caem na mesma onda e rodam em paralelo. Levanta
    se houver ciclo (dependência não resolúvel).
    """
    by_id = {a.id: a for a in agents}
    order = [a.id for a in agents]
    produces_to_id = {a.produces: a.id for a in agents}
    deps: dict[str, set[str]] = {
        a.id: {produces_to_id[k] for k in a.reads if k in produces_to_id} for a in agents
    }
    placed: set[str] = set()
    remaining = set(by_id)
    waves: list[list[AgentSpec]] = []
    while remaining:
        ready = [aid for aid in remaining if deps[aid] <= placed]
        if not ready:
            raise ValueError(f"ciclo/dependência irresolúvel nos agentes: {sorted(remaining)}")
        ready.sort(key=order.index)                       # ordem estável do pipeline
        waves.append([by_id[aid] for aid in ready])
        placed |= set(ready)
        remaining -= set(ready)
    return waves


def _wave_snapshot(state: FactoryState) -> dict[str, Any]:
    """Snapshot consolidado passado à onda (cópia dos artefatos; `blocked` limpo).

    Encaminha também os contratos tipados (handoff/baseline/work_packages) para que o
    work-package de cada agente chegue à onda mesmo no executor assíncrono.
    """
    return {
        "project_id": state["project_id"],
        "submission": state.get("submission", {}),
        "artifacts": list(state.get("artifacts", [])),   # cópia: agentes só leem
        "handoff_contract": state.get("handoff_contract", {}),
        "baseline": state.get("baseline", {}),
        "work_packages": state.get("work_packages", {}),
        "events": [], "blocked": False,
    }


async def _run_wave(wave: list[AgentSpec], snapshot: dict[str, Any],
                    router: ModelRouter, sem: asyncio.Semaphore) -> list[tuple[str, Any]]:
    """Roda os agentes de uma onda em paralelo (cada um síncrono, via `to_thread`).

    Retorna [(agent_id, update|Exception)]. O snapshot é imutável durante a onda; os
    updates são mesclados pelo chamador só depois que a onda inteira termina (§7).
    """
    async def _one(spec: AgentSpec) -> tuple[str, Any]:
        async with sem:                                   # limita agentes concorrentes
            node = make_node(spec, router)
            try:
                # Fase 1: agente síncrono em thread. Fase 3 (preparada, não obrigatória):
                # trocar por um nó async nativo (router.aroute/acomplete) sem mudar a
                # estrutura de ondas — o seam de paralelismo já está aqui.
                return spec.id, await asyncio.to_thread(node, dict(snapshot))
            except Exception as exc:  # noqa: BLE001 — devolvido p/ o chamador decidir
                return spec.id, exc
    return await asyncio.gather(*(_one(s) for s in wave))


async def run_project_async(project_id: str, router: ModelRouter | None = None) -> dict[str, Any]:
    """Executor assíncrono real por ondas (DAG). Agentes independentes rodam em paralelo;
    o estado é consolidado ao fim de cada onda; gates param o pipeline; exceção → failed."""
    store = get_store()
    project = store.get_project(project_id)
    if not project:
        raise ValueError(f"projeto não encontrado: {project_id}")
    submission = store.memory_get("_system", project_id, "submission") or {
        "name": project["name"], "business_case": project.get("business_case", ""),
    }
    router = router or ModelRouter()
    state: FactoryState = {
        "project_id": project_id, "submission": submission,
        "artifacts": [], "events": [], "blocked": False,
        "running_stages": [], "completed_stages": [], "failed_stages": [],
    }
    sem = asyncio.Semaphore(max(1, get_settings().factory_max_agents_concurrent))

    for wave in compute_waves(AGENTS):
        ids = [s.id for s in wave]
        store.update_project(project_id, status="running", current_stage=ids[-1])
        results = await _run_wave(wave, _wave_snapshot(state), router, sem)

        # Exceção em qualquer agente → falha controlada (nunca fica preso em running).
        for agent_id, res in results:
            if isinstance(res, Exception):
                return _fail_run(store, project_id, agent_id, res, state)

        # Consolida os updates (na ordem da onda) e registra progresso.
        for agent_id, update in results:
            _merge(state, update)
        state["completed_stages"] = state.get("completed_stages", []) + ids

        # Gate: se algum agente da onda bloqueou, para antes das próximas ondas.
        if state.get("blocked"):
            break

    finalize_project(store, project_id, state)
    log.info("project_finished", project_id=project_id,
             status=store.get_project(project_id)["status"])
    return state


def _fail_run(store, project_id: str, agent_id: str, exc: Exception,
              state: FactoryState) -> dict[str, Any]:
    """Item 12: exceção de agente → auditoria + motivo persistido + status=failed."""
    reason = repr(exc)[:500]
    AuditTrail(store).log_event("agent_failed", project_id=project_id, agent_id=agent_id,
                                status="error", detail={"error": reason})
    store.memory_put("_system", project_id, "error", {"agent_id": agent_id, "error": reason})
    state["failed_stages"] = state.get("failed_stages", []) + [agent_id]
    finalize_project(store, project_id, {"blocked": False, "go_live": False})
    log.warning("agent_exception", agent_id=agent_id, project_id=project_id, error=reason)
    return {**state, "failed": True, "error": reason, "go_live": False}


def run_project(project_id: str, router: ModelRouter | None = None) -> dict[str, Any]:
    """Entrada síncrona (retrocompat): executa o pipeline async por ondas via asyncio.run."""
    return asyncio.run(run_project_async(project_id, router))


def finalize_project(store, project_id: str, final: dict[str, Any]) -> str:
    """Aplica o status final + entregáveis a partir do resultado do pipeline.

    Compartilhado pelo executor sync (grafo) e pelo Orchestrator async — mesma regra de
    entrega resiliente (status/URLs primeiro; carimbo de vitrine best-effort). Retorna o
    status final gravado.
    """
    if final.get("blocked"):
        # Honra o status específico do nó que bloqueou (needs_input/awaiting_decision),
        # caindo para "blocked" quando não informado.
        status = final.get("blocked_status") or (
            "awaiting_decision" if final.get("awaiting_decision") else "blocked")
        store.update_project(project_id, status=status)
        return status
    if final.get("go_live"):
        # Entrega primeiro (status + URLs) — isto NUNCA pode falhar por causa da vitrine.
        store.update_project(
            project_id, status="delivered",
            app_url=final.get("app_url"), source_url=final.get("source_url"),
            docs_url=final.get("docs_url"))
        # Carimbo de publicação na vitrine: best-effort e só na 1ª entrega. Uma falha aqui
        # (ex.: schema antigo sem as colunas catalog_*) não pode reverter a entrega nem
        # deixar o projeto preso em "running" — apenas registra o aviso e segue.
        try:
            if not (store.get_project(project_id) or {}).get("catalog_published_at"):
                store.update_project(
                    project_id, catalog_published_at=datetime.now(timezone.utc))
        except Exception as exc:  # noqa: BLE001
            log.warning("catalog_publish_skipped", project_id=project_id, reason=repr(exc))
        return "delivered"
    store.update_project(project_id, status="failed")
    return "failed"
