#!/usr/bin/env python
"""Emite os JSON Schemas dos contratos tipados a partir dos modelos Pydantic — fonte única,
evita drift entre modelo e schema. Rode após alterar os modelos em factory.contracts.*:

    python scripts/export_contract_schemas.py

Inclui a chave ``$schema`` (draft 2020-12, igual aos demais schemas de specs/contracts/),
exigida por tests/test_artifact_schemas.py::test_schemas_are_well_formed.
"""

from __future__ import annotations

import json
import sys
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(_ROOT / "src"))

from factory.contracts.handoff import (  # noqa: E402
    HandoffContract,
    ProjectBaseline,
    WorkPackageContract,
)
from factory.contracts.remediation import ReviewReport  # noqa: E402

DRAFT = "https://json-schema.org/draft/2020-12/schema"
OUT = _ROOT / "specs" / "contracts"

MODELS = {
    "handoff-contract.schema.json": HandoffContract,
    "work-package-contract.schema.json": WorkPackageContract,
    "project-baseline.schema.json": ProjectBaseline,
    "review-report.schema.json": ReviewReport,
}


def main() -> None:
    for fname, model in MODELS.items():
        schema = {"$schema": DRAFT, **model.model_json_schema()}
        schema.setdefault("type", "object")
        (OUT / fname).write_text(json.dumps(schema, ensure_ascii=False, indent=2) + "\n", "utf-8")
        print(f"emitido {fname} (type={schema['type']}, title={schema.get('title')})")


if __name__ == "__main__":
    main()
