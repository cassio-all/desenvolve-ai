#!/usr/bin/env python3
"""Migration idempotente do banco da fábrica (redesign §15.1 / §22 `make migrate`).

Aplica infra/postgres/init.sql (100% idempotente: CREATE TABLE IF NOT EXISTS, ALTER ...
IF NOT EXISTS, CREATE INDEX IF NOT EXISTS, CREATE OR REPLACE VIEW) ao Postgres apontado por
POSTGRES_DSN. Seguro para reexecutar. Exige o Postgres no ar (make up-infra).

Uso:
    python scripts/migrate.py            # aplica o schema
    python scripts/migrate.py --check    # só verifica conectividade + tabelas esperadas

Exit codes: 0 sucesso; 2 banco inacessível; 3 schema incompleto (no --check).
"""
from __future__ import annotations

import argparse
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[1]
INIT_SQL = REPO / "infra" / "postgres" / "init.sql"
EXPECTED_TABLES = {
    "projects", "artifacts", "agent_memory", "audit_log", "token_usage",
    "users", "sessions",   # identidade/autenticação do portal (ADR-004)
}


def _dsn() -> str:
    # Importa config só aqui para não exigir o pacote quando o script roda isolado.
    sys.path.insert(0, str(REPO / "src"))
    from factory.config import get_settings
    return get_settings().postgres_dsn


def main() -> int:
    parser = argparse.ArgumentParser(description="Aplica o schema do banco (idempotente).")
    parser.add_argument("--check", action="store_true", help="apenas verifica (não aplica)")
    args = parser.parse_args()

    try:
        import psycopg
    except ImportError:
        print("ERRO: psycopg não instalado — rode `make setup`.", file=sys.stderr)
        return 2

    dsn = _dsn()
    try:
        conn = psycopg.connect(dsn, connect_timeout=5)
    except Exception as exc:  # noqa: BLE001
        print(f"ERRO: Postgres inacessível em {dsn.split('@')[-1]}: {exc}\n"
              f"Suba a infra primeiro: make up-infra", file=sys.stderr)
        return 2

    with conn:
        if not args.check:
            sql = INIT_SQL.read_text(encoding="utf-8")
            with conn.cursor() as cur:
                cur.execute(sql)
            print(f"schema aplicado (idempotente) a partir de {INIT_SQL.relative_to(REPO)}")
        with conn.cursor() as cur:
            cur.execute("SELECT table_name FROM information_schema.tables "
                        "WHERE table_schema='public'")
            present = {r[0] for r in cur.fetchall()}
    missing = EXPECTED_TABLES - present
    if missing:
        print(f"schema INCOMPLETO — tabelas ausentes: {sorted(missing)}", file=sys.stderr)
        return 3
    print(f"tabelas OK: {sorted(EXPECTED_TABLES & present)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
