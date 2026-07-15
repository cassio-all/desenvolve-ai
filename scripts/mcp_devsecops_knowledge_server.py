#!/usr/bin/env python3
"""Servidor MCP `devsecops-knowledge` — base de conhecimento de **DevSecOps** (agente 11).

Wrapper fino sobre `factory.ingest.knowledge_server.build_knowledge_server`. Expõe as
ferramentas `devsecops_search / devsecops_sources / devsecops_stats / devsecops_ingest_pdf /
devsecops_ingest_url / devsecops_upsert / devsecops_delete` sobre a coleção `kb-11-devsecops`.

**Acesso cruzado (READABLE):** o DevSecOps operacionaliza a arquitetura (05) e empacota o
back-end (09), então lê essas bases — `devsecops_search` consulta o que vai proteger e publicar.

Cobre: NIST SSDF (SP 800-218), DoD Enterprise DevSecOps (fundamentals/strategy/reference design/
tools/cATO), NSA/CISA CSI (defending CI/CD, k8s hardening, cloud top 10, IaC, app & workload
pillar), OWASP (Developer Guide, ASVS, WSTG, MASVS/MASTG), CycloneDX SBOM/CBOM/MBOM, SRE
(secure & reliable systems), e tooling IaC/policy-as-code (checkov, terrascan, tfsec, kics,
terratest, OPA, conftest).

Contrato e governança: `specs/devsecops/mcp-vector-db-contract.spec.md`.
Requer o pacote `mcp`. Sem ele, o servidor explica como instalá-lo.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

DEFAULT_COLLECTION = "kb-11-devsecops"
KNOWLEDGE_DIR = ROOT / "data" / "knowledge" / "devsecops"
# Leitura cruzada: DevSecOps (própria) + arquitetura (05) + back-end (09) + compartilhada.
READABLE = ("kb-11-devsecops", "kb-05-solution-architect", "kb-09-backend-dev", "kb-shared")
WRITABLE = ("kb-11-devsecops", "kb-devsecops")


def build_server(collection: str = DEFAULT_COLLECTION):
    from factory.ingest.knowledge_server import build_knowledge_server

    return build_knowledge_server(
        name="devsecops-knowledge", collection=collection, knowledge_dir=KNOWLEDGE_DIR,
        tool_prefix="devsecops", readable=READABLE, writable=WRITABLE)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--collection", default=DEFAULT_COLLECTION)
    args = ap.parse_args()
    try:
        server = build_server(args.collection)
    except ModuleNotFoundError:
        print("Pacote 'mcp' não instalado. Rode: pip install mcp", file=sys.stderr)
        raise SystemExit(1)
    server.run()


if __name__ == "__main__":
    main()
