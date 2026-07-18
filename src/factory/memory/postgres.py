"""Backend PostgreSQL do Store (long-term memory + auditoria + FinOps).

Levanta na construção se não conseguir conectar — `get_store()` captura e cai
para o MemoryBackend.
"""

from __future__ import annotations

import json
from datetime import date, datetime
from typing import Any

import psycopg
from psycopg.rows import dict_row
from psycopg_pool import ConnectionPool


class PostgresBackend:
    def __init__(self, dsn: str) -> None:
        self._dsn = dsn
        # Conexão de teste rápida — falha aqui aciona o fallback in-memory em get_store()
        # (o pool com open=True não bloqueia/levanta na construção, então validamos antes).
        with psycopg.connect(dsn, connect_timeout=3) as conn:
            conn.execute("SELECT 1")
        # Pool de conexões: reusa conexões entre requisições em vez de reconectar a cada
        # operação (menos latência) e limita a concorrência contra o Postgres. Cada conexão
        # nasce com dict_row + autocommit (mesma semântica de antes, uma escrita por conexão).
        self._pool = ConnectionPool(
            dsn,
            min_size=1,
            max_size=10,
            kwargs={"row_factory": dict_row, "autocommit": True},
            open=True,
        )
        self._ensure_schema()

    def _conn(self):
        """Contexto de conexão retirada do pool (devolvida ao pool ao sair do `with`)."""
        return self._pool.connection()

    # Migrações idempotentes aplicadas a cada boot. O init.sql do container só roda em base
    # nova (volume vazio); bases já existentes nunca recebem colunas novas por ele. Aqui o
    # próprio código garante que o schema que ele espera existe — sem depender de init.sql
    # nem de um `make migrate` manual (evita "coluna não existe" travando a entrega).
    _MIGRATIONS = (
        "ALTER TABLE projects ADD COLUMN IF NOT EXISTS "
        "catalog_visible BOOLEAN NOT NULL DEFAULT TRUE",
        "ALTER TABLE projects ADD COLUMN IF NOT EXISTS "
        "catalog_featured BOOLEAN NOT NULL DEFAULT FALSE",
        "ALTER TABLE projects ADD COLUMN IF NOT EXISTS "
        "catalog_order INTEGER NOT NULL DEFAULT 0",
        "ALTER TABLE projects ADD COLUMN IF NOT EXISTS "
        "catalog_published_at TIMESTAMPTZ NULL",
        "CREATE INDEX IF NOT EXISTS idx_projects_catalog ON projects "
        "(catalog_visible, catalog_featured DESC, catalog_order, catalog_published_at DESC) "
        "WHERE status = 'delivered'",
        # --- Identidade / autenticação do portal (ADR-004) ---
        "CREATE TABLE IF NOT EXISTS users ("
        "id TEXT PRIMARY KEY, email TEXT NOT NULL, password_hash TEXT NOT NULL, "
        "display_name TEXT NOT NULL DEFAULT '', role TEXT NOT NULL DEFAULT 'user', "
        "created_at TIMESTAMPTZ NOT NULL DEFAULT now(), "
        "updated_at TIMESTAMPTZ NOT NULL DEFAULT now(), disabled_at TIMESTAMPTZ NULL)",
        "CREATE UNIQUE INDEX IF NOT EXISTS users_email_key ON users (email)",
        "CREATE TABLE IF NOT EXISTS sessions ("
        "token TEXT PRIMARY KEY, "
        "user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE, "
        "created_at TIMESTAMPTZ NOT NULL DEFAULT now(), expires_at TIMESTAMPTZ NOT NULL)",
        "CREATE INDEX IF NOT EXISTS idx_sessions_user ON sessions (user_id)",
        "CREATE INDEX IF NOT EXISTS idx_sessions_expires ON sessions (expires_at)",
        "ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_id TEXT NULL",
    )

    def _ensure_schema(self) -> None:
        with self._conn() as c:
            for stmt in self._MIGRATIONS:
                c.execute(stmt)

    # --- Projetos ---
    def create_project(self, project: dict[str, Any]) -> None:
        with self._conn() as c:
            c.execute(
                """INSERT INTO projects (id, name, status, submitted_by, owner_id,
                        business_case, constraints, current_stage)
                   VALUES (%(id)s, %(name)s, %(status)s, %(submitted_by)s, %(owner_id)s,
                           %(business_case)s, %(constraints)s, %(current_stage)s)
                   ON CONFLICT (id) DO NOTHING""",
                {
                    "id": project["id"],
                    "name": project["name"],
                    "status": project.get("status", "submitted"),
                    "submitted_by": project.get("submitted_by", "anon"),
                    "owner_id": project.get("owner_id"),
                    "business_case": project.get("business_case"),
                    "constraints": json.dumps(project.get("constraints", {})),
                    "current_stage": project.get("current_stage"),
                },
            )

    def get_project(self, project_id: str) -> dict[str, Any] | None:
        with self._conn() as c:
            row = c.execute(
                "SELECT * FROM projects WHERE id = %s", (project_id,)
            ).fetchone()
        return _augment_project(row, self) if row else None

    def list_projects(self) -> list[dict[str, Any]]:
        # Agrega tokens/custo por projeto num único LEFT JOIN — sem uma query extra por
        # projeto (evita o N+1 do _augment_project no antigo caminho da listagem).
        with self._conn() as c:
            rows = c.execute(
                """SELECT p.*,
                          COALESCE(u.tokens_in, 0)  AS tokens_in,
                          COALESCE(u.tokens_out, 0) AS tokens_out,
                          COALESCE(u.cost_usd, 0)   AS cost_usd
                   FROM projects p
                   LEFT JOIN (
                       SELECT project_id,
                              sum(tokens_in)  AS tokens_in,
                              sum(tokens_out) AS tokens_out,
                              sum(cost_usd)   AS cost_usd
                       FROM token_usage
                       GROUP BY project_id
                   ) u ON u.project_id = p.id
                   ORDER BY p.created_at DESC"""
            ).fetchall()
        return [_project_with_metrics(dict(r)) for r in rows]

    def update_project(self, project_id: str, **fields: Any) -> None:
        if not fields:
            return
        sets = ", ".join(f"{k} = %({k})s" for k in fields)
        params = dict(fields, id=project_id)
        with self._conn() as c:
            c.execute(
                f"UPDATE projects SET {sets}, updated_at = now() WHERE id = %(id)s",
                params,
            )

    def list_catalog(self, include_hidden: bool = False) -> list[dict[str, Any]]:
        """Vitrine: só status=delivered, na ordem de curadoria (destaque → ordem → recência).

        include_hidden=True (modo admin) traz também os ocultos, para o gerenciamento.
        """
        q = """SELECT p.*,
                      COALESCE(u.tokens_in, 0)  AS tokens_in,
                      COALESCE(u.tokens_out, 0) AS tokens_out,
                      COALESCE(u.cost_usd, 0)   AS cost_usd
               FROM projects p
               LEFT JOIN (
                   SELECT project_id,
                          sum(tokens_in)  AS tokens_in,
                          sum(tokens_out) AS tokens_out,
                          sum(cost_usd)   AS cost_usd
                   FROM token_usage GROUP BY project_id
               ) u ON u.project_id = p.id
               WHERE p.status = 'delivered'"""
        if not include_hidden:
            q += " AND p.catalog_visible = TRUE"
        q += (" ORDER BY p.catalog_featured DESC, p.catalog_order ASC, "
              "p.catalog_published_at DESC NULLS LAST")
        with self._conn() as c:
            rows = c.execute(q).fetchall()
        return [_project_with_metrics(dict(r)) for r in rows]

    # --- Artefatos ---
    def add_artifact(self, artifact: dict[str, Any]) -> None:
        with self._conn() as c:
            c.execute(
                """INSERT INTO artifacts (project_id, agent_id, kind, path, content)
                   VALUES (%s, %s, %s, %s, %s)""",
                (
                    artifact["project_id"],
                    artifact["agent_id"],
                    artifact["kind"],
                    artifact.get("path"),
                    json.dumps(artifact.get("content", {})),
                ),
            )

    def list_artifacts(self, project_id: str) -> list[dict[str, Any]]:
        with self._conn() as c:
            return c.execute(
                "SELECT * FROM artifacts WHERE project_id = %s ORDER BY created_at",
                (project_id,),
            ).fetchall()

    # --- Memória long-term por agente ---
    def memory_put(self, agent_id: str, project_id: str, key: str, value: Any) -> None:
        with self._conn() as c:
            c.execute(
                """INSERT INTO agent_memory (agent_id, project_id, key, value)
                   VALUES (%s, %s, %s, %s)
                   ON CONFLICT (agent_id, project_id, key)
                   DO UPDATE SET value = EXCLUDED.value""",
                (agent_id, project_id, key, json.dumps(value)),
            )

    def memory_get(self, agent_id: str, project_id: str, key: str) -> Any | None:
        with self._conn() as c:
            row = c.execute(
                "SELECT value FROM agent_memory WHERE agent_id=%s AND project_id=%s AND key=%s",
                (agent_id, project_id, key),
            ).fetchone()
        return row["value"] if row else None

    # --- Auditoria ---
    def audit(self, entry: dict[str, Any]) -> None:
        with self._conn() as c:
            c.execute(
                """INSERT INTO audit_log (project_id, agent_id, event, model, provider,
                        tokens_in, tokens_out, cost_usd, latency_ms, status, detail)
                   VALUES (%(project_id)s, %(agent_id)s, %(event)s, %(model)s, %(provider)s,
                        %(tokens_in)s, %(tokens_out)s, %(cost_usd)s, %(latency_ms)s,
                        %(status)s, %(detail)s)""",
                {
                    "project_id": entry.get("project_id"),
                    "agent_id": entry.get("agent_id"),
                    "event": entry["event"],
                    "model": entry.get("model"),
                    "provider": entry.get("provider"),
                    "tokens_in": entry.get("tokens_in", 0),
                    "tokens_out": entry.get("tokens_out", 0),
                    "cost_usd": entry.get("cost_usd", 0),
                    "latency_ms": entry.get("latency_ms"),
                    "status": entry.get("status"),
                    "detail": json.dumps(entry.get("detail", {})),
                },
            )

    def list_audit(self, project_id: str) -> list[dict[str, Any]]:
        with self._conn() as c:
            return c.execute(
                "SELECT * FROM audit_log WHERE project_id = %s ORDER BY created_at",
                (project_id,),
            ).fetchall()

    # --- Identidade / autenticação do portal (ADR-004) ---
    def create_user(self, user: dict[str, Any]) -> None:
        email = str(user["email"]).strip().lower()
        try:
            with self._conn() as c:
                c.execute(
                    """INSERT INTO users (id, email, password_hash, display_name, role)
                       VALUES (%(id)s, %(email)s, %(password_hash)s, %(display_name)s,
                               %(role)s)""",
                    {
                        "id": user["id"],
                        "email": email,
                        "password_hash": user["password_hash"],
                        "display_name": user.get("display_name", ""),
                        "role": user.get("role", "user"),
                    },
                )
        except psycopg.errors.UniqueViolation as exc:
            # Corrida no cadastro: o índice único de email é a autoridade, não o SELECT prévio.
            raise ValueError("email_already_registered") from exc

    def get_user_by_email(self, email: str) -> dict[str, Any] | None:
        norm = str(email).strip().lower()
        with self._conn() as c:
            row = c.execute("SELECT * FROM users WHERE email = %s", (norm,)).fetchone()
        return _isoformat_dates(row) if row else None

    def get_user(self, user_id: str) -> dict[str, Any] | None:
        with self._conn() as c:
            row = c.execute("SELECT * FROM users WHERE id = %s", (user_id,)).fetchone()
        return _isoformat_dates(row) if row else None

    def list_users(self) -> list[dict[str, Any]]:
        with self._conn() as c:
            rows = c.execute("SELECT * FROM users ORDER BY created_at").fetchall()
        return [_isoformat_dates(r) for r in rows]

    def update_user(self, user_id: str, **fields: Any) -> None:
        if not fields:
            return
        if fields.get("email"):
            fields["email"] = str(fields["email"]).strip().lower()
        sets = ", ".join(f"{k} = %({k})s" for k in fields)
        params = dict(fields, id=user_id)
        with self._conn() as c:
            c.execute(
                f"UPDATE users SET {sets}, updated_at = now() WHERE id = %(id)s", params
            )

    def delete_user(self, user_id: str) -> None:
        with self._conn() as c:  # sessions caem por ON DELETE CASCADE
            c.execute("DELETE FROM users WHERE id = %s", (user_id,))

    def count_users(self) -> int:
        with self._conn() as c:
            return int(c.execute("SELECT count(*) AS n FROM users").fetchone()["n"])

    def create_session(self, token: str, user_id: str, expires_at: datetime) -> None:
        with self._conn() as c:
            c.execute(
                "INSERT INTO sessions (token, user_id, expires_at) VALUES (%s, %s, %s)",
                (token, user_id, expires_at),
            )

    def get_session_user(self, token: str) -> dict[str, Any] | None:
        with self._conn() as c:
            row = c.execute(
                """SELECT u.* FROM sessions s JOIN users u ON u.id = s.user_id
                   WHERE s.token = %s AND s.expires_at > now()
                     AND u.disabled_at IS NULL""",
                (token,),
            ).fetchone()
        return _isoformat_dates(row) if row else None

    def delete_session(self, token: str) -> None:
        with self._conn() as c:
            c.execute("DELETE FROM sessions WHERE token = %s", (token,))

    # --- FinOps ---
    def record_usage(self, usage: dict[str, Any]) -> None:
        with self._conn() as c:
            c.execute(
                """INSERT INTO token_usage (project_id, agent_id, model, tokens_in,
                        tokens_out, cost_usd, day)
                   VALUES (%s, %s, %s, %s, %s, %s, %s)""",
                (
                    usage.get("project_id"),
                    usage.get("agent_id"),
                    usage.get("model"),
                    usage.get("tokens_in", 0),
                    usage.get("tokens_out", 0),
                    usage.get("cost_usd", 0),
                    usage.get("day", date.today()),
                ),
            )

    def cost_today(self, project_id: str | None = None) -> float:
        q = "SELECT COALESCE(sum(cost_usd),0) AS s FROM token_usage WHERE day = current_date"
        params: tuple = ()
        if project_id:
            q += " AND project_id = %s"
            params = (project_id,)
        with self._conn() as c:
            return float(c.execute(q, params).fetchone()["s"])

    def cost_month(self) -> float:
        with self._conn() as c:
            row = c.execute(
                "SELECT COALESCE(sum(cost_usd),0) AS s FROM token_usage "
                "WHERE date_trunc('month', day) = date_trunc('month', current_date)"
            ).fetchone()
        return float(row["s"])

    # --- Agregação (Monitoramento) ---
    def usage_rows(self, project_id: str | None = None,
                   since: date | None = None) -> list[dict[str, Any]]:
        q = "SELECT * FROM token_usage"
        clauses, params = [], []
        if project_id:
            clauses.append("project_id = %s")
            params.append(project_id)
        if since:
            clauses.append("day >= %s")
            params.append(since)
        if clauses:
            q += " WHERE " + " AND ".join(clauses)
        q += " ORDER BY created_at"
        with self._conn() as c:
            rows = c.execute(q, tuple(params)).fetchall()
        return [_isoformat_dates(r) for r in rows]

    def audit_rows(self, project_id: str | None = None,
                   since: datetime | None = None,
                   event: str | None = None) -> list[dict[str, Any]]:
        q = "SELECT * FROM audit_log"
        clauses, params = [], []
        if project_id:
            clauses.append("project_id = %s")
            params.append(project_id)
        if since:
            clauses.append("created_at >= %s")
            params.append(since)
        if event:
            clauses.append("event = %s")
            params.append(event)
        if clauses:
            q += " WHERE " + " AND ".join(clauses)
        q += " ORDER BY created_at"
        with self._conn() as c:
            rows = c.execute(q, tuple(params)).fetchall()
        return [_isoformat_dates(r) for r in rows]


def _isoformat_dates(row: dict[str, Any]) -> dict[str, Any]:
    """Serializa colunas date/datetime para ISO (JSON-friendly p/ a API)."""
    out = dict(row)
    for k, v in list(out.items()):
        if isinstance(v, (datetime, date)):
            out[k] = v.isoformat()
    return out


def _project_with_metrics(out: dict[str, Any]) -> dict[str, Any]:
    """Serializa datas e normaliza os agregados de tokens/custo já presentes na linha."""
    for k, v in list(out.items()):
        if isinstance(v, (datetime, date)):
            out[k] = v.isoformat()
    out["tokens_in"] = int(out.get("tokens_in") or 0)
    out["tokens_out"] = int(out.get("tokens_out") or 0)
    out["cost_usd"] = float(out.get("cost_usd") or 0)
    return out


def _augment_project(row: dict[str, Any], backend: PostgresBackend) -> dict[str, Any]:
    """Anexa métricas agregadas de tokens/custo a um projeto (get_project, um por vez)."""
    with backend._conn() as c:
        agg = c.execute(
            """SELECT COALESCE(sum(tokens_in),0) ti, COALESCE(sum(tokens_out),0) too,
                      COALESCE(sum(cost_usd),0) cost
               FROM token_usage WHERE project_id = %s""",
            (row["id"],),
        ).fetchone()
    out = dict(row)
    out["tokens_in"] = agg["ti"]
    out["tokens_out"] = agg["too"]
    out["cost_usd"] = agg["cost"]
    return _project_with_metrics(out)
