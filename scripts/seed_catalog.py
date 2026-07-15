#!/usr/bin/env python3
"""Semeia a vitrine do Portal de Consumo com projetos delivered para validar a UI.

Cria 3 projetos entregues com estados de curadoria distintos:
  - um em DESTAQUE (featured, visível)
  - um VISÍVEL (aparece na vitrine)
  - um OCULTO  (só no modo admin)

Uso:
  python scripts/seed_catalog.py            # cria os 3 projetos de vitrine
  python scripts/seed_catalog.py --clear    # remove só os projetos criados por este seed

Persiste no store ativo (Postgres se a infra estiver de pé; senão in-memory). Rode com a
fábrica online (`make up-infra` + `make api`) para ver os cards na aba Consumo.
"""

from __future__ import annotations

import argparse
import sys
from datetime import datetime, timedelta, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from factory.memory.store import get_store  # noqa: E402
from factory.orchestration.service import create_project  # noqa: E402

# Marcador para identificar (e limpar) os projetos deste seed sem tocar em outros.
_TAG = "seed-catalog"

# (rótulo, nome, visível, destaque, ordem)
_FIXTURES = [
    ("destaque", "Vitrine — App em Destaque", True, True, 0),
    ("visivel", "Vitrine — App Visível", True, False, 10),
    ("oculto", "Vitrine — App Oculta", False, False, 20),
]


def _seed() -> list[dict]:
    store = get_store()
    now = datetime.now(timezone.utc)
    created = []
    for i, (label, name, visible, featured, order) in enumerate(_FIXTURES):
        pid = create_project({"name": name, "business_case": f"Demo de vitrine ({label}).",
                              "submitted_by": _TAG})
        store.update_project(
            pid, status="delivered", name=name,
            app_url=f"/apps/{pid}/", source_url=f"/api/projects/{pid}/source.zip",
            docs_url=f"/api/projects/{pid}/docs",
            catalog_visible=visible, catalog_featured=featured, catalog_order=order,
            # datas escalonadas para tornar a ordenação por recência observável.
            catalog_published_at=(now - timedelta(minutes=i)).isoformat())
        created.append({"id": pid, "name": name, "visible": visible,
                        "featured": featured, "order": order})
        flag = "★ destaque" if featured else ("visível" if visible else "oculto")
        print(f"[seed-catalog] {pid}  {name}  ({flag})")
    return created


def _clear() -> int:
    store = get_store()
    removed = 0
    for p in store.list_projects():
        if p.get("submitted_by") == _TAG:
            # Não há delete no store; oculta e marca como failed para sair da vitrine.
            store.update_project(p["id"], status="failed", catalog_visible=False)
            print(f"[seed-catalog] aposentado {p['id']}  {p.get('name')}")
            removed += 1
    return removed


def main() -> None:
    ap = argparse.ArgumentParser(description="Semeia a vitrine do Portal de Consumo.")
    ap.add_argument("--clear", action="store_true",
                    help="aposenta (oculta) os projetos criados por este seed")
    args = ap.parse_args()
    if args.clear:
        n = _clear()
        print(f"[seed-catalog] {n} projeto(s) do seed aposentado(s).")
        return
    created = _seed()
    print(f"[seed-catalog] {len(created)} projetos na vitrine. "
          "Abra a aba Consumo e ative 'Modo admin' para curar.")


if __name__ == "__main__":
    main()
