#!/usr/bin/env python3
"""Valida os artefatos de um projeto contra os JSON Schemas de `specs/contracts/` (§21).

O pipeline deve validar os artefatos ANTES que os agentes consumidores rodem (§21). Este
script materializa essa checagem para um projeto já gerado (ou para o mapa passado), casando
cada artefato real ao seu schema:

    artifacts/navigation-graph.json  → navigation-graph.schema.json
    specs/domain-model.json          → entity-catalog.schema.json
    artifacts/app-contract.json      → app-contract.schema.json
    artifacts/04-ba-rules.json       → business-rules.schema.json

Uso:
    python scripts/validate_artifacts.py <dir-do-projeto>     # ex.: data/projects/prj-abc
    python scripts/validate_artifacts.py --latest             # último projeto em data/projects

Exit codes: 0 tudo válido; 1 artefato inválido; 2 nada para validar / schema ausente.
"""
from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO / "src"))
from factory.contracts.validation import load_schema, validate_json  # noqa: E402

# artefato (relativo ao projeto) → schema
ARTIFACT_SCHEMAS = {
    "artifacts/navigation-graph.json": "navigation-graph.schema.json",
    "specs/domain-model.json": "entity-catalog.schema.json",
    "artifacts/app-contract.json": "app-contract.schema.json",
    "artifacts/04-ba-rules.json": "business-rules.schema.json",
}


def validate_project(project_dir: Path) -> tuple[list[str], list[str]]:
    """Retorna (ok[], erros[]) validando os artefatos presentes contra os schemas."""
    ok: list[str] = []
    errors: list[str] = []
    for rel, schema_name in ARTIFACT_SCHEMAS.items():
        path = project_dir / rel
        if not path.exists():
            continue  # nem todo projeto produz todos (ex.: bloqueado no intake)
        schema = load_schema(schema_name)
        data = json.loads(path.read_text(encoding="utf-8"))
        issues = validate_json(data, schema)
        if issues:
            errors.extend(f"{rel} [{msg}]" for msg in issues[:5])
        else:
            ok.append(f"{rel} ✓ ({schema_name})")
    return ok, errors


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("project_dir", nargs="?", help="diretório do projeto (data/projects/prj-...)")
    ap.add_argument("--latest", action="store_true", help="usa o projeto mais recente")
    args = ap.parse_args()

    if args.latest:
        projects = sorted((REPO / "data" / "projects").glob("prj-*"),
                          key=lambda p: p.stat().st_mtime, reverse=True)
        if not projects:
            print("nenhum projeto em data/projects", file=sys.stderr)
            return 2
        project_dir = projects[0]
    elif args.project_dir:
        project_dir = Path(args.project_dir)
    else:
        print("informe <dir-do-projeto> ou --latest", file=sys.stderr)
        return 2

    ok, errors = validate_project(project_dir)
    print(f"# validação de artefatos — {project_dir.name}")
    for line in ok:
        print(f"  [OK] {line}")
    for line in errors:
        print(f"  [ERRO] {line}")
    if errors:
        print(f"RESULT: FAILED ({len(errors)} problema(s))")
        return 1
    if not ok:
        print("RESULT: nada validado (artefatos ausentes)")
        return 2
    print(f"RESULT: PASSED ({len(ok)} artefato(s) válido(s))")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
