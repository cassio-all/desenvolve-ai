"""Store da fábrica: projetos, artefatos, memória, auditoria e consumo de tokens.

Dois backends com a mesma interface:
  - PostgresBackend: produção (camada de memória long-term + auditoria + FinOps).
  - MemoryBackend: fallback in-process quando o Postgres não está acessível
    (permite rodar o pipeline sem `make up`).

`get_store()` escolhe o backend automaticamente e faz cache do resultado.
"""

from __future__ import annotations

import threading
from datetime import date, datetime
from typing import Any, Protocol

from factory.config import get_settings
from factory.observability.logging import get_logger

log = get_logger("store")


class Store(Protocol):
    # --- Projetos ---
    def create_project(self, project: dict[str, Any]) -> None: ...
    def get_project(self, project_id: str) -> dict[str, Any] | None: ...
    def list_projects(self) -> list[dict[str, Any]]: ...
    def update_project(self, project_id: str, **fields: Any) -> None: ...
    def list_catalog(self, include_hidden: bool = False) -> list[dict[str, Any]]: ...

    # --- Artefatos ---
    def add_artifact(self, artifact: dict[str, Any]) -> None: ...
    def list_artifacts(self, project_id: str) -> list[dict[str, Any]]: ...

    # --- Memória long-term por agente ---
    def memory_put(self, agent_id: str, project_id: str, key: str, value: Any) -> None: ...
    def memory_get(self, agent_id: str, project_id: str, key: str) -> Any | None: ...

    # --- Identidade / autenticação do portal (ADR-004) ---
    def create_user(self, user: dict[str, Any]) -> None: ...
    def get_user_by_email(self, email: str) -> dict[str, Any] | None: ...
    def get_user(self, user_id: str) -> dict[str, Any] | None: ...
    def list_users(self) -> list[dict[str, Any]]: ...
    def update_user(self, user_id: str, **fields: Any) -> None: ...
    def delete_user(self, user_id: str) -> None: ...
    def count_users(self) -> int: ...
    def create_session(
        self, token: str, user_id: str, expires_at: datetime
    ) -> None: ...
    def get_session_user(self, token: str) -> dict[str, Any] | None: ...
    def delete_session(self, token: str) -> None: ...

    # --- Auditoria (append-only) ---
    def audit(self, entry: dict[str, Any]) -> None: ...
    def list_audit(self, project_id: str) -> list[dict[str, Any]]: ...

    # --- FinOps ---
    def record_usage(self, usage: dict[str, Any]) -> None: ...
    def cost_today(self, project_id: str | None = None) -> float: ...
    def cost_month(self) -> float: ...

    # --- Agregação (Monitoramento) ---
    def usage_rows(
        self, project_id: str | None = None, since: date | None = None
    ) -> list[dict[str, Any]]: ...
    def audit_rows(
        self, project_id: str | None = None, since: datetime | None = None,
        event: str | None = None,
    ) -> list[dict[str, Any]]: ...


class MemoryBackend:
    """Implementação in-process (dicionários protegidos por lock)."""

    def __init__(self) -> None:
        self._lock = threading.RLock()
        self._projects: dict[str, dict] = {}
        self._artifacts: list[dict] = []
        self._memory: dict[tuple, Any] = {}
        self._audit: list[dict] = []
        self._usage: list[dict] = []
        self._users: dict[str, dict] = {}       # id -> user (ADR-004)
        self._sessions: dict[str, dict] = {}     # token -> {user_id, expires_at}

    def create_project(self, project: dict) -> None:
        with self._lock:
            self._projects[project["id"]] = dict(project)

    def _with_usage(self, p: dict) -> dict:
        """Anexa agregados de tokens/custo (paridade com o PostgresBackend)."""
        out = dict(p)
        rows = [u for u in self._usage if u.get("project_id") == p["id"]]
        out["tokens_in"] = sum(int(u.get("tokens_in", 0)) for u in rows)
        out["tokens_out"] = sum(int(u.get("tokens_out", 0)) for u in rows)
        out["cost_usd"] = sum(float(u.get("cost_usd", 0)) for u in rows)
        return out

    def get_project(self, project_id: str) -> dict | None:
        with self._lock:
            p = self._projects.get(project_id)
            return self._with_usage(p) if p else None

    def list_projects(self) -> list[dict]:
        with self._lock:
            return [self._with_usage(p) for p in self._projects.values()]

    def update_project(self, project_id: str, **fields: Any) -> None:
        with self._lock:
            if project_id in self._projects:
                self._projects[project_id].update(fields)
                self._projects[project_id]["updated_at"] = datetime.utcnow().isoformat()

    def list_catalog(self, include_hidden: bool = False) -> list[dict]:
        with self._lock:
            rows = [
                _with_catalog_defaults(self._with_usage(p))
                for p in self._projects.values()
                if p.get("status") == "delivered"
            ]
        if not include_hidden:
            rows = [p for p in rows if p["catalog_visible"]]
        rows.sort(key=_catalog_sort_key)
        return rows

    def add_artifact(self, artifact: dict) -> None:
        with self._lock:
            self._artifacts.append(dict(artifact))

    def list_artifacts(self, project_id: str) -> list[dict]:
        with self._lock:
            return [dict(a) for a in self._artifacts if a["project_id"] == project_id]

    def memory_put(self, agent_id: str, project_id: str, key: str, value: Any) -> None:
        with self._lock:
            self._memory[(agent_id, project_id, key)] = value

    def memory_get(self, agent_id: str, project_id: str, key: str) -> Any | None:
        with self._lock:
            return self._memory.get((agent_id, project_id, key))

    # --- Identidade / autenticação do portal (ADR-004) ---
    def create_user(self, user: dict) -> None:
        with self._lock:
            email = str(user["email"]).strip().lower()
            if any(u["email"] == email for u in self._users.values()):
                raise ValueError("email_already_registered")
            u = dict(user)
            u["email"] = email
            u.setdefault("role", "user")
            u.setdefault("display_name", "")
            u.setdefault("created_at", datetime.utcnow().isoformat())
            u.setdefault("disabled_at", None)
            self._users[u["id"]] = u

    def get_user_by_email(self, email: str) -> dict | None:
        norm = str(email).strip().lower()
        with self._lock:
            for u in self._users.values():
                if u["email"] == norm:
                    return dict(u)
        return None

    def get_user(self, user_id: str) -> dict | None:
        with self._lock:
            u = self._users.get(user_id)
            return dict(u) if u else None

    def list_users(self) -> list[dict]:
        with self._lock:
            return sorted(
                (dict(u) for u in self._users.values()),
                key=lambda u: str(u.get("created_at", "")),
            )

    def update_user(self, user_id: str, **fields: Any) -> None:
        with self._lock:
            if user_id in self._users:
                if "email" in fields and fields["email"]:
                    fields["email"] = str(fields["email"]).strip().lower()
                self._users[user_id].update(fields)
                self._users[user_id]["updated_at"] = datetime.utcnow().isoformat()

    def delete_user(self, user_id: str) -> None:
        with self._lock:
            self._users.pop(user_id, None)
            for tok in [t for t, s in self._sessions.items() if s["user_id"] == user_id]:
                self._sessions.pop(tok, None)

    def count_users(self) -> int:
        with self._lock:
            return len(self._users)

    def create_session(self, token: str, user_id: str, expires_at: datetime) -> None:
        with self._lock:
            self._sessions[token] = {
                "user_id": user_id,
                "expires_at": expires_at.isoformat(),
            }

    def get_session_user(self, token: str) -> dict | None:
        with self._lock:
            sess = self._sessions.get(token)
            if not sess:
                return None
            if str(sess["expires_at"]) <= datetime.utcnow().isoformat():
                self._sessions.pop(token, None)
                return None
            user = self._users.get(sess["user_id"])
            if not user or user.get("disabled_at"):
                return None
            return dict(user)

    def delete_session(self, token: str) -> None:
        with self._lock:
            self._sessions.pop(token, None)

    def audit(self, entry: dict) -> None:
        with self._lock:
            e = dict(entry)
            e.setdefault("created_at", datetime.utcnow().isoformat())
            self._audit.append(e)

    def list_audit(self, project_id: str) -> list[dict]:
        with self._lock:
            return [dict(a) for a in self._audit if a.get("project_id") == project_id]

    def record_usage(self, usage: dict) -> None:
        with self._lock:
            u = dict(usage)
            u.setdefault("day", date.today().isoformat())
            self._usage.append(u)

    def cost_today(self, project_id: str | None = None) -> float:
        today = date.today().isoformat()
        with self._lock:
            return sum(
                float(u.get("cost_usd", 0))
                for u in self._usage
                if u.get("day") == today
                and (project_id is None or u.get("project_id") == project_id)
            )

    def cost_month(self) -> float:
        prefix = date.today().strftime("%Y-%m")
        with self._lock:
            return sum(
                float(u.get("cost_usd", 0))
                for u in self._usage
                if str(u.get("day", "")).startswith(prefix)
            )

    def usage_rows(self, project_id: str | None = None,
                   since: date | None = None) -> list[dict]:
        since_iso = since.isoformat() if since else None
        with self._lock:
            return [
                dict(u) for u in self._usage
                if (project_id is None or u.get("project_id") == project_id)
                and (since_iso is None or str(u.get("day", "")) >= since_iso)
            ]

    def audit_rows(self, project_id: str | None = None,
                   since: datetime | None = None,
                   event: str | None = None) -> list[dict]:
        since_iso = since.isoformat() if since else None
        with self._lock:
            return [
                dict(a) for a in self._audit
                if (project_id is None or a.get("project_id") == project_id)
                and (event is None or a.get("event") == event)
                and (since_iso is None or str(a.get("created_at", "")) >= since_iso)
            ]


def _with_catalog_defaults(p: dict[str, Any]) -> dict[str, Any]:
    """Normaliza os campos de curadoria (projetos antigos podem não tê-los)."""
    out = dict(p)
    out["catalog_visible"] = bool(out.get("catalog_visible", True))
    out["catalog_featured"] = bool(out.get("catalog_featured", False))
    out["catalog_order"] = int(out.get("catalog_order") or 0)
    pub = out.get("catalog_published_at")
    out["catalog_published_at"] = pub.isoformat() if hasattr(pub, "isoformat") else pub
    return out


def _catalog_sort_key(p: dict[str, Any]) -> tuple:
    """Destaque primeiro, depois ordem asc, depois publicação desc (nulos por último)."""
    pub = p.get("catalog_published_at")
    ts: float | None = None
    if pub:
        try:
            ts = datetime.fromisoformat(str(pub).replace("Z", "+00:00")).timestamp()
        except ValueError:
            ts = None
    return (
        0 if p.get("catalog_featured") else 1,
        int(p.get("catalog_order") or 0),
        0 if ts is not None else 1,        # nulos por último
        -(ts or 0.0),                       # mais recente primeiro
    )


_store: Store | None = None
_store_lock = threading.Lock()


def get_store() -> Store:
    """Retorna o Store ativo (Postgres se acessível, senão in-memory)."""
    global _store
    if _store is not None:
        return _store
    with _store_lock:
        if _store is not None:
            return _store
        try:
            from factory.memory.postgres import PostgresBackend

            backend: Store = PostgresBackend(get_settings().postgres_dsn)
            log.info("store_selected", backend="postgres")
        except Exception as exc:  # noqa: BLE001
            log.warning("store_fallback_memory", reason=repr(exc))
            backend = MemoryBackend()
        _store = backend
        return _store


def reset_store() -> None:
    """Usado em testes para forçar um backend limpo."""
    global _store
    _store = None
