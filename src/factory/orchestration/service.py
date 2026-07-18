"""Serviço de aplicação: cria projetos a partir de submissões e dispara o pipeline."""

from __future__ import annotations

import threading
import uuid
from typing import Any

from factory.config import get_settings
from factory.governance.audit import AuditTrail
from factory.memory.store import get_store
from factory.observability.logging import get_logger
from factory.orchestration.agents.base import workspace
from factory.orchestration.graph import run_project

log = get_logger("service")

# Proteção contra dupla execução do mesmo projeto (item 10) + limite de projetos
# concorrentes (item 11). Lock/semaphore in-memory (por processo) — suficiente no MVP.
_INFLIGHT: set[str] = set()
_INFLIGHT_LOCK = threading.Lock()
_PROJECTS_SEM = threading.BoundedSemaphore(
    max(1, get_settings().factory_max_projects_concurrent))


def create_project(submission: dict[str, Any]) -> str:
    """Registra um novo projeto (Portal de Submissão) e retorna seu id."""
    store = get_store()
    project_id = f"prj-{uuid.uuid4().hex[:10]}"
    store.create_project({
        "id": project_id,
        # Nome provisório até o Intake sugerir um a partir do business case.
        "name": submission.get("name") or "Avaliando business case…",
        "status": "submitted",
        "submitted_by": submission.get("submitted_by", "anon"),
        "owner_id": submission.get("owner_id"),
        "business_case": submission.get("business_case", ""),
        "constraints": submission.get("constraints", {}),
    })
    # A submissão completa fica na memória de sistema do projeto.
    store.memory_put("_system", project_id, "submission", submission)
    # Guarda o business case como arquivo no workspace.
    ws = workspace(project_id)
    (ws / "input").mkdir(exist_ok=True)
    (ws / "input" / "business_case.md").write_text(
        submission.get("business_case", ""), encoding="utf-8")
    AuditTrail().log_event("project_submitted", project_id=project_id,
                           detail={"name": submission.get("name")})
    return project_id


def run(project_id: str) -> dict[str, Any]:
    """Executa o pipeline dos 12 agentes (async por ondas). Protege contra dupla execução
    simultânea do mesmo projeto e limita projetos concorrentes."""
    with _INFLIGHT_LOCK:
        if project_id in _INFLIGHT:
            log.warning("project_already_running", project_id=project_id)
            return {"project_id": project_id, "status": "already_running"}
        _INFLIGHT.add(project_id)
    try:
        with _PROJECTS_SEM:                     # backpressure de projetos concorrentes
            return run_project(project_id)
    finally:
        with _INFLIGHT_LOCK:
            _INFLIGHT.discard(project_id)
