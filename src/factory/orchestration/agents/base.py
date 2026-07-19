"""Infra comum dos nós de agente do grafo.

Cada agente é descrito por um `AgentSpec`. `make_node()` transforma o spec num nó do
LangGraph que:
  1. monta o prompt e o artefato estruturado (lógica de domínio do agente — `builder`);
  2. chama o `ModelRouter` (roteamento + fallback + tokens/auditoria);
  3. grava os arquivos gerados no workspace do projeto (data/projects/<id>/);
  4. persiste o artefato no Store e na memória própria do agente;
  5. aplica o gate (Intake/Reviewer podem bloquear o fluxo);
  6. devolve a atualização de estado.
"""

from __future__ import annotations

import json
import time
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any, Callable

from factory.contracts.handoff import work_package_prompt
from factory.governance.audit import AuditTrail
from factory.memory.agent_memory import AgentMemory
from factory.memory.store import get_store
from factory.observability.logging import get_logger
from factory.orchestration.router import ModelRouter
from factory.orchestration.state import FactoryState

log = get_logger("agent")

# Resultado do builder: prompt p/ o modelo, conteúdo estruturado, arquivos a gravar,
# e um resumo curto.
BuilderOut = tuple[str, dict[str, Any], dict[str, str], str]
GateOut = tuple[bool, str]  # (bloqueado?, motivo)


@dataclass
class AgentSpec:
    id: str                       # ex: 05-solution-architect
    name: str                     # nome legível
    system: str                   # system prompt do agente
    produces: str                 # kind do artefato principal
    handoff_to: list[str]         # agentes com quem troca informação
    builder: Callable[[FactoryState], BuilderOut]
    gate: Callable[[FactoryState, dict[str, Any]], GateOut] | None = None
    reads: list[str] = field(default_factory=list)   # kinds/agentes de que depende


def workspace(project_id: str) -> Path:
    p = Path("data") / "projects" / project_id
    p.mkdir(parents=True, exist_ok=True)
    return p


def _artifacts_index(state: FactoryState) -> dict[str, dict]:
    """Mapa kind -> último artefato daquele kind (para leitura entre agentes)."""
    idx: dict[str, dict] = {}
    for a in state.get("artifacts", []):
        idx[a.get("kind", "")] = a
    return idx


def make_node(spec: AgentSpec, router: ModelRouter) -> Callable[[FactoryState], dict]:
    def node(state: FactoryState) -> dict:
        project_id = state["project_id"]
        mem = AgentMemory(spec.id, project_id)
        store = get_store()
        store.update_project(project_id, current_stage=spec.id, status="running")
        t0 = time.perf_counter()

        prompt, content, files, summary = spec.builder(state)

        # Campos tipados de estado que o builder queira propagar (ex.: 01 → handoff_contract,
        # 02 → baseline/work_packages). Removidos do content persistido; entram no update.
        extra_state = content.pop("__state__", None) if isinstance(content, dict) else None

        # Consumo do contrato: se o PM emitiu um work-package para este agente, injeta-o no
        # prompt (contexto direcionado). Só afeta o enriquecimento do modelo — a lógica
        # determinística do builder permanece inalterada.
        wp = (state.get("work_packages") or {}).get(spec.id)
        if wp:
            prompt = work_package_prompt(wp) + "\n\n" + prompt

        # Enriquecimento pelo modelo (via router: fallback + governança de tokens).
        route = router.route(
            agent_id=spec.id, project_id=project_id, system=spec.system, prompt=prompt)
        content["analysis"] = route.text
        content["model_used"] = route.model
        content["route_status"] = route.status

        # Grava arquivos do agente no workspace do projeto.
        ws = workspace(project_id)
        written: list[str] = []
        for rel, text in files.items():
            dest = ws / rel
            dest.parent.mkdir(parents=True, exist_ok=True)
            dest.write_text(text, encoding="utf-8")
            written.append(str(dest.relative_to("data")))

        # Persiste o artefato principal (JSON) + registro no Store.
        art_path = ws / "artifacts" / f"{spec.id}.json"
        art_path.parent.mkdir(parents=True, exist_ok=True)
        art_path.write_text(json.dumps(content, ensure_ascii=False, indent=2), "utf-8")
        store.add_artifact({
            "project_id": project_id, "agent_id": spec.id,
            "kind": spec.produces, "path": str(art_path), "content": content,
        })
        mem.save(spec.produces, content)
        mem.learn(f"{spec.id}:{spec.produces}", summary, {"agent": spec.id})

        # Nome sugerido pelo Intake vira o nome oficial do projeto.
        suggested = content.get("suggested_name")
        if suggested and suggested != "Business case incompleto":
            store.update_project(project_id, name=suggested)

        # Gate (Intake/Reviewer podem bloquear).
        blocked, reason = (False, "")
        if spec.gate:
            blocked, reason = spec.gate(state, content)

        update: dict[str, Any] = {
            "artifacts": [{
                "project_id": project_id, "agent_id": spec.id, "kind": spec.produces,
                "path": str(art_path), "content": content,
            }],
            "events": [f"{spec.id} ({spec.name}) → {summary} "
                       f"[modelo={route.model}, status={route.status}]"],
            "current_stage": spec.id,
        }
        if written:
            update["events"].append(f"{spec.id} gerou: {', '.join(written)}")
        if blocked:
            update["blocked"] = True
            update["needs_more_info"] = True
            update["block_reason"] = reason
            # O builder/gate pode pedir um status específico (ex.: Intake manual →
            # "awaiting_decision"; PM com specs incompletas → "needs_input"). Propaga o
            # status no estado para a finalização do grafo não sobrescrevê-lo.
            status = content.get("blocked_status", "blocked")
            update["blocked_status"] = status
            update["awaiting_decision"] = status == "awaiting_decision"
            store.update_project(project_id, status=status)
        # Entregáveis (definidos pelo DevSecOps/Reviewer via content).
        for key in ("app_url", "source_url", "docs_url", "go_live"):
            if key in content:
                update[key] = content[key]

        # Campos tipados de estado (handoff_contract/baseline/work_packages) propagados.
        if extra_state:
            update.update(extra_state)

        # Telemetria de estágio (append-only): latência wall do nó, status e modelo usado.
        # Alimenta o Monitoramento (latência por agente, Loop Rate, Handoff, trajetória).
        AuditTrail().log_event(
            "stage_completed", project_id=project_id, agent_id=spec.id,
            model=route.model, provider=route.provider,
            latency_ms=int((time.perf_counter() - t0) * 1000),
            status="blocked" if blocked else "ok",
            detail={"produces": spec.produces, "route_status": route.status,
                    "blocked_status": content.get("blocked_status") if blocked else None})
        return update

    node.__name__ = spec.id.replace("-", "_")
    return node
