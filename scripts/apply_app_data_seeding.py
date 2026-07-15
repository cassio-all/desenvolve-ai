#!/usr/bin/env python3
"""Aplica / verifica a capacidade de seed de dados da fábrica nas apps geradas.

Uso:
  python scripts/apply_app_data_seeding.py --verify
  python scripts/apply_app_data_seeding.py --project-id prj-xxxxx
  python scripts/apply_app_data_seeding.py --project-id prj-xxxxx --records 12
  python scripts/apply_app_data_seeding.py --demo   # gera seed em data/projects/prj-seed-demo

O pipeline dos agentes 06/09 já gera o seed automaticamente. Este script:
  1) verifica se a capacidade está instalada na fábrica;
  2) (re)gera seed para um projeto existente a partir da submission/artefatos.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from factory.data.synthetic import build_seed_bundle, has_real_data_sources, infer_entities  # noqa: E402
from factory.memory.store import get_store  # noqa: E402
from factory.orchestration.agents.base import workspace  # noqa: E402


REQUIRED_MODULES = (
    "factory.data.synthetic",
    "factory.orchestration.agents.registry",
)
REQUIRED_SKILL = ROOT / ".claude" / "skills" / "seed-app-data" / "SKILL.md"


def verify_capability() -> list[str]:
    """Retorna lista de problemas; vazia = OK."""
    problems: list[str] = []
    for mod in REQUIRED_MODULES:
        try:
            __import__(mod)
        except Exception as exc:  # noqa: BLE001
            problems.append(f"módulo ausente/quebrado: {mod} ({exc})")
    if not REQUIRED_SKILL.is_file():
        problems.append(f"skill ausente: {REQUIRED_SKILL}")
    # Garante que o registry conhece a skill no catálogo.
    try:
        from factory.orchestration.agents import registry as reg

        catalog = getattr(reg, "_CATALOG_SKILLS", set())
        if "seed-app-data" not in catalog:
            problems.append("seed-app-data não está em _CATALOG_SKILLS do PM")
    except Exception as exc:  # noqa: BLE001
        problems.append(f"falha ao inspecionar registry: {exc}")
    return problems


def _load_submission(project_id: str) -> dict:
    store = get_store()
    sub = store.memory_get("_system", project_id, "submission")
    if sub:
        return sub
    # Fallback: ler business_case do workspace.
    ws = workspace(project_id)
    bc = ""
    bc_path = ws / "input" / "business_case.md"
    if bc_path.is_file():
        bc = bc_path.read_text(encoding="utf-8")
    nav = ""
    nav_path = ws / "input" / "navigation_spec.md"
    if nav_path.is_file():
        nav = nav_path.read_text(encoding="utf-8")
    return {"business_case": bc, "navigation_spec": nav, "name": project_id}


def _load_data_architecture(project_id: str) -> dict:
    art = workspace(project_id) / "artifacts" / "06-data-architect.json"
    if art.is_file():
        try:
            return json.loads(art.read_text(encoding="utf-8"))
        except Exception:  # noqa: BLE001
            return {}
    store = get_store()
    for a in store.list_artifacts(project_id):
        if a.get("kind") == "data-architecture":
            return a.get("content") or {}
    return {}


def apply_to_project(project_id: str, records: int = 8) -> dict:
    submission = _load_submission(project_id)
    data_arch = _load_data_architecture(project_id)
    bundle = build_seed_bundle(
        project_id, submission, data_arch, records_per_entity=records)
    ws = workspace(project_id)
    written: list[str] = []
    for rel, text in bundle["files"].items():
        dest = ws / rel
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_text(text, encoding="utf-8")
        try:
            written.append(str(dest.relative_to(ROOT)))
        except ValueError:
            written.append(str(dest))
    # Marca artefato leve no workspace.
    meta = {
        "kind": "app-data-seed",
        "project_id": project_id,
        "catalog": bundle["catalog"],
        "files": written,
    }
    meta_path = ws / "artifacts" / "app-data-seed.json"
    meta_path.parent.mkdir(parents=True, exist_ok=True)
    meta_path.write_text(json.dumps(meta, ensure_ascii=False, indent=2), encoding="utf-8")
    try:
        get_store().add_artifact({
            "project_id": project_id,
            "agent_id": "06-data-architect",
            "kind": "app-data-seed",
            "path": str(meta_path),
            "content": meta,
        })
    except Exception:  # noqa: BLE001
        pass
    return {"project_id": project_id, "catalog": bundle["catalog"], "files": written}


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--verify", action="store_true",
                    help="Verifica se a capacidade está instalada na fábrica")
    ap.add_argument("--project-id", help="Gera/aplica seed no workspace do projeto")
    ap.add_argument("--records", type=int, default=8, help="Registros por entidade")
    ap.add_argument("--demo", action="store_true",
                    help="Cria projeto demo prj-seed-demo com seed sintético")
    args = ap.parse_args()

    if args.verify or (not args.project_id and not args.demo):
        problems = verify_capability()
        if problems:
            print("FAIL — capacidade incompleta:")
            for p in problems:
                print(f"  - {p}")
            return 1
        print("OK — capacidade de seed de dados instalada")
        print(f"  skill: {REQUIRED_SKILL}")
        print("  módulo: factory.data.synthetic")
        print("  agentes: 06 (gera) · 09 (embute no backend)")
        if not args.project_id and not args.demo:
            return 0

    if args.demo:
        pid = "prj-seed-demo"
        ws = workspace(pid)
        (ws / "input").mkdir(parents=True, exist_ok=True)
        (ws / "input" / "business_case.md").write_text(
            "Portal de Reembolsos. Problema: planilhas manuais de despesa.\n",
            encoding="utf-8",
        )
        result = apply_to_project(pid, records=args.records)
        print(json.dumps(result, ensure_ascii=False, indent=2))
        print(f"entities inferidas: {infer_entities({'business_case': 'reembolso despesa'})}")
        print(f"synthetic esperado: {not has_real_data_sources({})}")
        return 0

    if args.project_id:
        result = apply_to_project(args.project_id, records=args.records)
        print(json.dumps(result, ensure_ascii=False, indent=2))
        return 0

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
