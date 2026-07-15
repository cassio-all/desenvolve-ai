#!/usr/bin/env python3
"""Semeia a base de conhecimento de DevSecOps (agente 11) no ChromaDB.

Ingere, na coleção `kb-11-devsecops`:
  1. `frameworks_corpus.jsonl`   — resumos curados (offline, sempre indexados);
  2. `sources_manifest.jsonl`    — fontes de referência. Os PDFs de **domínio público**
     (NIST SSDF, DoD Enterprise DevSecOps, NSA/CISA CSI) e de **licença aberta** (OWASP
     Developer Guide, CycloneDX SBOM/CBOM/MBOM) são baixados, extraídos página a página,
     chunkeados e indexados. Livros com copyright (Security Engineering, SRE books) e páginas
     web/repositórios entram como cartão de citação.

Uso:
  python scripts/seed_devsecops_knowledge.py            # completo (baixa os PDFs)
  python scripts/seed_devsecops_knowledge.py --offline  # só corpus + cartões de citação
  python scripts/seed_devsecops_knowledge.py --rebuild  # regenera os JSONL antes de semear

Requer o serviço `chroma` no ar (`make up`). Sem ele, cai no índice in-process (não persiste).
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))

ROOT = Path(__file__).resolve().parents[1]
KNOW = ROOT / "data" / "knowledge" / "devsecops"
COLLECTION = "kb-11-devsecops"


def _read_jsonl(path: Path) -> list[dict]:
    if not path.exists():
        return []
    return [json.loads(line) for line in path.read_text("utf-8").splitlines() if line.strip()]


def seed(*, offline: bool = False, rebuild: bool = True, collection: str = COLLECTION,
         verbose: bool = True) -> dict:
    """Semeia a base de DevSecOps e devolve um resumo. Reutilizável (CLI + bootstrap)."""
    if rebuild or not (KNOW / "frameworks_corpus.jsonl").exists():
        import build_devsecops_corpus  # noqa: PLC0415
        build_devsecops_corpus.main()

    from factory.ingest.references import ReferenceIngestor  # noqa: PLC0415
    from factory.memory.vector import VectorMemory  # noqa: PLC0415

    vec = VectorMemory()
    ing = ReferenceIngestor(collection, vec=vec)

    corpus = _read_jsonl(KNOW / "frameworks_corpus.jsonl")
    manifest = _read_jsonl(KNOW / "sources_manifest.jsonl")

    res_corpus = ing.ingest_manifest(corpus, allow_network=False)
    res_manifest = ing.ingest_manifest(manifest, allow_network=not offline)
    total = vec.count(collection)

    if verbose:
        print(f"\nColeção '{collection}':")
        print(f"  corpus curado : {res_corpus.documents} fontes → {res_corpus.chunks} chunks")
        print(f"  manifesto     : {res_manifest.documents} fontes → {res_manifest.chunks} chunks")
        print(f"  total indexado agora: {total} chunks\n")
        print("Detalhe do manifesto (modo · chunks · fonte):")
        for rep in res_manifest.reports:
            flag = {"full_text": "📄", "reference_only": "🔖", "skipped": "⏭"}.get(rep.mode, "•")
            note = f"  ({rep.note})" if rep.note else ""
            print(f"  {flag} {rep.mode:<14} {rep.chunks:>4}  {rep.source}{note}")

    return {"collection": collection, "corpus_chunks": res_corpus.chunks,
            "manifest_chunks": res_manifest.chunks, "total": total}


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--offline", action="store_true",
                    help="não acessa a rede (não baixa PDFs/URLs; usa só corpus + citações)")
    ap.add_argument("--rebuild", action="store_true",
                    help="regenera os JSONL (build_devsecops_corpus) antes de semear")
    ap.add_argument("--collection", default=COLLECTION)
    args = ap.parse_args()
    seed(offline=args.offline, rebuild=args.rebuild, collection=args.collection)


if __name__ == "__main__":
    main()
