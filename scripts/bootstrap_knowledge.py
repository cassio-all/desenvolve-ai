#!/usr/bin/env python3
"""Bootstrap **idempotente** das bases de conhecimento (RAG) no startup do backend.

Semeia cada coleção do ChromaDB **apenas se estiver vazia**, para que o `make up` já suba
com a base do Solution Architect (agente 05) e as demais prontas — sem re-baixar PDFs a
cada reinício. É seguro rodar em todo boot.

Variáveis de ambiente:
  FACTORY_SEED_ON_START  (default "1")  — desliga tudo se "0".
  FACTORY_SEED_OFFLINE   (default "0")  — se "1", não baixa PDFs/URLs (corpus + citações).
"""

from __future__ import annotations

import os
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))


def _truthy(v: str | None, default: str = "0") -> bool:
    return str(v if v is not None else default).strip().lower() in ("1", "true", "yes", "on")


def main() -> None:
    if not _truthy(os.getenv("FACTORY_SEED_ON_START"), "1"):
        print("[bootstrap] seed desabilitado (FACTORY_SEED_ON_START=0)")
        return

    offline = _truthy(os.getenv("FACTORY_SEED_OFFLINE"), "0")
    from factory.memory.vector import VectorMemory  # noqa: PLC0415

    vec = VectorMemory()

    def _count(col: str) -> int:
        try:
            return vec.count(col)
        except Exception:  # noqa: BLE001
            return 0

    # 1) Base de arquitetura (agente 05) — o foco deste bootstrap.
    arch = "kb-05-solution-architect"
    if _count(arch) == 0:
        print(f"[bootstrap] semeando {arch} (offline={offline}) ...")
        try:
            import seed_architecture_knowledge as sa  # noqa: PLC0415
            res = sa.seed(offline=offline, rebuild=True, verbose=False)
            print(f"[bootstrap] {arch}: {res['total']} chunks indexados")
        except Exception as exc:  # noqa: BLE001
            print(f"[bootstrap] falha ao semear {arch}: {exc!r}")
    else:
        print(f"[bootstrap] {arch} já tem {_count(arch)} chunks — pulado")

    # 2) Base de dados/IA (agente 06).
    data = "kb-06-data-architect"
    if _count(data) == 0:
        print(f"[bootstrap] semeando {data} (offline={offline}) ...")
        try:
            import seed_data_knowledge as sd  # noqa: PLC0415
            res = sd.seed(offline=offline, rebuild=True, verbose=False)
            print(f"[bootstrap] {data}: {res['total']} chunks indexados")
        except Exception as exc:  # noqa: BLE001
            print(f"[bootstrap] falha ao semear {data}: {exc!r}")
    else:
        print(f"[bootstrap] {data} já tem {_count(data)} chunks — pulado")

    # 3) Base de design de API (agente 07).
    api = "kb-07-api-designer"
    if _count(api) == 0:
        print(f"[bootstrap] semeando {api} (offline={offline}) ...")
        try:
            import seed_api_knowledge as sapi  # noqa: PLC0415
            res = sapi.seed(offline=offline, rebuild=True, verbose=False)
            print(f"[bootstrap] {api}: {res['total']} chunks indexados")
        except Exception as exc:  # noqa: BLE001
            print(f"[bootstrap] falha ao semear {api}: {exc!r}")
    else:
        print(f"[bootstrap] {api} já tem {_count(api)} chunks — pulado")

    # 4) Base de front-end (agente 08).
    fe = "kb-08-frontend-dev"
    if _count(fe) == 0:
        print(f"[bootstrap] semeando {fe} (offline={offline}) ...")
        try:
            import seed_frontend_knowledge as sfe  # noqa: PLC0415
            res = sfe.seed(offline=offline, rebuild=True, verbose=False)
            print(f"[bootstrap] {fe}: {res['total']} chunks indexados")
        except Exception as exc:  # noqa: BLE001
            print(f"[bootstrap] falha ao semear {fe}: {exc!r}")
    else:
        print(f"[bootstrap] {fe} já tem {_count(fe)} chunks — pulado")

    # 5) Base de back-end (agente 09).
    be = "kb-09-backend-dev"
    if _count(be) == 0:
        print(f"[bootstrap] semeando {be} (offline={offline}) ...")
        try:
            import seed_backend_knowledge as sbe  # noqa: PLC0415
            res = sbe.seed(offline=offline, rebuild=True, verbose=False)
            print(f"[bootstrap] {be}: {res['total']} chunks indexados")
        except Exception as exc:  # noqa: BLE001
            print(f"[bootstrap] falha ao semear {be}: {exc!r}")
    else:
        print(f"[bootstrap] {be} já tem {_count(be)} chunks — pulado")

    # 6) Base de QA/testes (agente 10).
    qa = "kb-10-qa-tester"
    if _count(qa) == 0:
        print(f"[bootstrap] semeando {qa} (offline={offline}) ...")
        try:
            import seed_qa_knowledge as sqa  # noqa: PLC0415
            res = sqa.seed(offline=offline, rebuild=True, verbose=False)
            print(f"[bootstrap] {qa}: {res['total']} chunks indexados")
        except Exception as exc:  # noqa: BLE001
            print(f"[bootstrap] falha ao semear {qa}: {exc!r}")
    else:
        print(f"[bootstrap] {qa} já tem {_count(qa)} chunks — pulado")

    # 7) Base de DevSecOps (agente 11).
    ds = "kb-11-devsecops"
    if _count(ds) == 0:
        print(f"[bootstrap] semeando {ds} (offline={offline}) ...")
        try:
            import seed_devsecops_knowledge as sds  # noqa: PLC0415
            res = sds.seed(offline=offline, rebuild=True, verbose=False)
            print(f"[bootstrap] {ds}: {res['total']} chunks indexados")
        except Exception as exc:  # noqa: BLE001
            print(f"[bootstrap] falha ao semear {ds}: {exc!r}")
    else:
        print(f"[bootstrap] {ds} já tem {_count(ds)} chunks — pulado")

    # 8) Base de revisão/avaliação de agentes (agente 12).
    rv = "kb-12-reviewer"
    if _count(rv) == 0:
        print(f"[bootstrap] semeando {rv} (offline={offline}) ...")
        try:
            import seed_reviewer_knowledge as srv  # noqa: PLC0415
            res = srv.seed(offline=offline, rebuild=True, verbose=False)
            print(f"[bootstrap] {rv}: {res['total']} chunks indexados")
        except Exception as exc:  # noqa: BLE001
            print(f"[bootstrap] falha ao semear {rv}: {exc!r}")
    else:
        print(f"[bootstrap] {rv} já tem {_count(rv)} chunks — pulado")

    # 9) Base compartilhada (specs/docs).
    if _count("kb-shared") == 0:
        print("[bootstrap] semeando kb-shared ...")
        try:
            import seed_knowledge  # noqa: PLC0415
            seed_knowledge.main()
        except Exception as exc:  # noqa: BLE001
            print(f"[bootstrap] falha ao semear kb-shared: {exc!r}")
    else:
        print(f"[bootstrap] kb-shared já tem {_count('kb-shared')} chunks — pulado")

    # 10) Bases do Intake (Business Case + UX), se os packs estiverem presentes.
    try:
        from factory.intake.scorecards import COLLECTION_BC  # noqa: PLC0415
        if _count(COLLECTION_BC) == 0:
            print("[bootstrap] semeando bases do Intake ...")
            import seed_intake_knowledge  # noqa: PLC0415
            seed_intake_knowledge.main()
        else:
            print(f"[bootstrap] {COLLECTION_BC} já tem {_count(COLLECTION_BC)} chunks — pulado")
    except Exception as exc:  # noqa: BLE001
        print(f"[bootstrap] Intake pulado: {exc!r}")


if __name__ == "__main__":
    main()
