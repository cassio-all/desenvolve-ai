#!/usr/bin/env python3
"""Semeia as bases de conhecimento do agente de Intake no ChromaDB.

Ingere os dois packs de consulta (colocados em data/knowledge/) nas coleções que o
evaluator do Intake consulta via RAG:

  data/knowledge/intake_business_case/*.jsonl  ->  kb-01-intake-business-case
  data/knowledge/ux_navigation/*.jsonl         ->  kb-01-intake-ux

Cada critério de avaliação recupera daí a referência (arquivo, autor, página/seção) que
fundamenta a explicação da nota. Requer o serviço `chroma` no ar (`make up`).
"""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))

from factory.intake.scorecards import COLLECTION_BC, COLLECTION_UX  # noqa: E402
from factory.memory.vector import VectorMemory  # noqa: E402

ROOT = Path(__file__).resolve().parents[1]
BC_DIR = ROOT / "data" / "knowledge" / "intake_business_case"
UX_DIR = ROOT / "data" / "knowledge" / "ux_navigation"


def _clean_meta(meta: dict) -> dict:
    """ChromaDB só aceita metadados escalares — achata listas e remove nulos."""
    out: dict = {}
    for k, v in meta.items():
        if v is None:
            continue
        if isinstance(v, (str, int, float, bool)):
            out[k] = v
        elif isinstance(v, list):
            out[k] = ", ".join(str(x) for x in v)
        else:
            out[k] = str(v)
    return out


def _slug(text: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", text.lower()).strip("-")[:60] or "src"


def _read_jsonl(path: Path) -> list[dict]:
    if not path.exists():
        return []
    return [json.loads(line) for line in path.read_text("utf-8").splitlines() if line.strip()]


def seed_business_case(vec: VectorMemory) -> int:
    n = 0
    for rec in _read_jsonl(BC_DIR / "business_model_generation_chromadb.jsonl"):
        text = rec.get("text") or rec.get("document") or ""
        if not text.strip():
            continue
        vec.index(COLLECTION_BC, rec["id"], text, _clean_meta(rec.get("metadata", {})))
        n += 1
    return n


def seed_ux(vec: VectorMemory) -> int:
    n = 0
    # 1) Registros com texto real (notas/exemplos).
    for rec in _read_jsonl(UX_DIR / "sample_records.jsonl"):
        text = rec.get("document") or rec.get("text") or ""
        if not text.strip():
            continue
        vec.index(COLLECTION_UX, rec["id"], text, _clean_meta(rec.get("metadata", {})))
        n += 1
    # 2) Fontes do manifesto (livros local_only) — indexadas como referências resumidas,
    #    preservando autoria/URL/licença para citação (sem copiar conteúdo protegido).
    for src in _read_jsonl(UX_DIR / "sources_manifest.jsonl"):
        title = src.get("source_title", "Fonte UX")
        author = src.get("author_or_org", "")
        tags = ", ".join(src.get("recommended_tags", []))
        doc = (f"{title} — {author}. Referência de UX/navegação/jornada "
               f"({src.get('source_type', 'book')}). Tópicos: {tags}. "
               f"{src.get('ingestion_policy', '')}")
        meta = _clean_meta({
            "source_title": title, "author_or_org": author,
            "source_type": src.get("source_type"), "source_mode": src.get("source_mode"),
            "license": src.get("license"), "url": src.get("url"),
            "tags": src.get("recommended_tags", []), "section_hint": "Fonte recomendada",
            "collection": COLLECTION_UX,
        })
        vec.index(COLLECTION_UX, f"manifest::{_slug(title)}", doc, meta)
        n += 1
    return n


def main() -> None:
    vec = VectorMemory()
    bc = seed_business_case(vec)
    ux = seed_ux(vec)
    print(f"Business Case  → coleção '{COLLECTION_BC}': {bc} chunks "
          f"(total agora: {vec.count(COLLECTION_BC)})")
    print(f"UX/Navegação   → coleção '{COLLECTION_UX}': {ux} registros "
          f"(total agora: {vec.count(COLLECTION_UX)})")
    if bc == 0 and ux == 0:
        print("\n⚠ Nada indexado. Coloque os packs em data/knowledge/ "
              "(intake_business_case/ e ux_navigation/).")


if __name__ == "__main__":
    main()
