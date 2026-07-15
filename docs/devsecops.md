# Agente 11 — DevSecOps: conhecimento, ingestão e MCP

Aprimoramento do **DevSecOps expert** da fábrica: base de conhecimento (RAG) de DevSecOps,
**acesso cruzado** às bases dos agentes 05 e 09, pipeline de ingestão (PDF → ChromaDB) e
consumo no pipeline. Reusa a infraestrutura dos agentes anteriores.

## Fontes e política de ingestão
Catálogo em `data/knowledge/devsecops/sources_manifest.jsonl` (gerado por
`scripts/build_devsecops_corpus.py`):

| `ingestion` | O que acontece | Exemplos |
|---|---|---|
| `full_text` | Baixa/lê, extrai **página a página**, chunkeia e indexa | **NIST SP 800-218 (SSDF)**, **DoD Enterprise DevSecOps** (Fundamentals/Strategy/Reference Design/Tools/cATO), **NSA/CISA CSI** (Defending CI/CD, K8s Hardening, Cloud Top 10 ×2, Zero Trust App & Workload), **OWASP Developer Guide**, **CycloneDX SBOM/CBOM/MBOM** — 15 PDFs |
| `reference_only` | Indexa só um **cartão de citação** | Security Engineering (Anderson), SRE books (O'Reilly), OWASP ASVS/WSTG/MAS, checkov/terrascan/tfsec/KICS/Terratest/OPA/conftest |

Total típico em `kb-11-devsecops`: **~1447 chunks** (18 resumos curados + 15 PDFs full-text +
16 cartões de citação). **Licença:** NIST/DoD/NSA/CISA são obras do governo dos EUA (domínio
público) e OWASP/CycloneDX têm licença aberta → texto integral com fonte citada; livros com
copyright só como citação.

## Acesso cruzado (o DevSecOps protege e publica tudo)
O `devsecops-knowledge` tem `READABLE` = kb-05/09/11 + kb-shared, e o `_devsecops_builder` faz
`kb_search` em `kb-05` (NFRs de segurança/operação) e `kb-09` (back-end a empacotar) no
pipeline, citando essas fontes.

## MCP `devsecops-knowledge` (`scripts/mcp_devsecops_knowledge_server.py`)
Wrapper fino sobre o builder genérico compartilhado. Ferramentas `devsecops_*` (busca citável
com leitura cruzada, filtro por framework, ingestão write-gated). Wired em
`.claude/mcps/11-devsecops.json`.

## Semeadura
```bash
make seed-devsecops          # completo: baixa e ingere os PDFs NIST/DoD/NSA/OWASP/CycloneDX
make seed-devsecops-offline  # sem rede: corpus curado + cartões de citação
```
No `make up`, `scripts/bootstrap_knowledge.py` semeia `kb-11-devsecops` no startup (só se vazia).

## Consumo no pipeline (agente 11)
`_devsecops_builder` (`src/factory/orchestration/agents/registry.py`): recupera de `kb-11`, faz
leitura cruzada de `kb-05`/`kb-09`, e gera uma **esteira segura** (`app/ci.yml` com secret-scan/
SAST/SCA/IaC-scan/image-scan, build único, **SBOM CycloneDX**, assinatura+proveniência,
policy-as-code) e um **Dockerfile endurecido** (não-root). Preenche `pipeline`, `security_scans`,
`supply_chain`, `hardening`, `ssdf_aligned`, `release_gates`, `applied_frameworks` e `references`,
registra um **ADR** e materializa `app/docs/security-pipeline.md`; publica em `/apps/<id>/`.

## Contexto instalado
Skill `factory-devsecops` (+12 skills e 5 tasks do pack como referências + tooling-matrix),
8 rules de DevSecOps (ci-cd-security, supply-chain-security, iac-security,
container-kubernetes-security, secrets-data, python-security, mobile-security, security-baseline),
`specs/devsecops/` (control-baseline, security-gates, risk-model, contratos finding/handoff/task,
tool-policy, mcp-policy + exemplos).
