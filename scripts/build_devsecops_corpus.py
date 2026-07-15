#!/usr/bin/env python3
"""Gera o **corpus de conhecimento de DevSecOps** do DevSecOps (agente 11).

Emite dois arquivos em `data/knowledge/devsecops/`:

  1. `sources_manifest.jsonl` — catálogo de fontes (NIST SSDF, DoD Enterprise DevSecOps,
     NSA/CISA CSI, OWASP, CycloneDX SBOM/CBOM/MBOM, SRE, OWASP MAS, tooling IaC/policy),
     com metadados de governança e **política de ingestão**.

  2. `frameworks_corpus.jsonl` — resumos curados, **autorais e livres de cópia protegida**,
     de cada tema, com citação da fonte (conhecimento offline).

Licença: NIST/DoD/NSA/CISA são obras do governo dos EUA (domínio público) e OWASP/CycloneDX são
de licença aberta → os PDFs entram em texto integral com a fonte citada. Livros com copyright
(Security Engineering, SRE books da O'Reilly) e páginas web/repos entram como cartão de citação.
"""

from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "data" / "knowledge" / "devsecops"

MANIFEST: list[dict] = [
    # ---- PDFs de domínio público / licença aberta (full_text) ----
    {"id": "nist-ssdf-800-218", "source_title": "NIST SP 800-218 — Secure Software Development Framework (SSDF)",
     "owner": "NIST (U.S. Dept. of Commerce)", "framework": "NIST SSDF", "domain": "secure-sdlc",
     "url": "https://nvlpubs.nist.gov/nistpubs/specialpublications/nist.sp.800-218.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "U.S. Government work (public domain)",
     "classification": "public", "topics": ["prepare-org", "protect-software",
      "produce-secured", "respond-vuln"]},
    {"id": "owasp-developer-guide", "source_title": "OWASP Developer Guide",
     "owner": "OWASP", "framework": "OWASP Developer Guide", "domain": "secure-sdlc",
     "url": "https://owasp.org/www-project-developer-guide/assets/exports/OWASP_Developer_Guide.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "CC BY-SA 4.0",
     "classification": "public", "topics": ["secure-design", "threat-modeling", "controls",
      "verification"]},
    {"id": "nsa-defending-cicd", "source_title": "CSI — Defending CI/CD Environments (NSA/CISA)",
     "owner": "NSA/CISA", "framework": "NSA CSI", "domain": "cicd-security",
     "url": "https://media.defense.gov/2023/Jun/28/2003249466/-1/-1/0/CSI_DEFENDING_CI_CD_ENVIRONMENTS.PDF",
     "type": "pdf", "ingestion": "full_text", "license": "U.S. Government work (public domain)",
     "classification": "public", "topics": ["pipeline-threats", "hardening", "least-privilege",
      "supply-chain"]},
    {"id": "dod-devsecops-fundamentals", "source_title": "DoD Enterprise DevSecOps Fundamentals v2.5",
     "owner": "DoD CIO", "framework": "DoD DevSecOps", "domain": "devsecops",
     "url": "https://dodcio.defense.gov/Portals/0/Documents/Library/DoD%20Enterprise%20DevSecOps%20Fundamentals%20v2.5.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "U.S. Government work (public domain)",
     "classification": "public", "topics": ["culture", "pipeline", "software-factory", "cato"]},
    {"id": "dod-devsecops-tools", "source_title": "DoD DevSecOps Activities & Tools Guidebook",
     "owner": "DoD CIO", "framework": "DoD DevSecOps", "domain": "devsecops",
     "url": "https://dodcio.defense.gov/Portals/0/Documents/Library/DevSecOpsActivitesToolsGuidebook.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "U.S. Government work (public domain)",
     "classification": "public", "topics": ["activities", "tools", "phases", "controls"]},
    {"id": "dod-devsecops-strategy", "source_title": "DoD Enterprise DevSecOps Strategy Guide",
     "owner": "DoD CIO", "framework": "DoD DevSecOps", "domain": "devsecops",
     "url": "https://dodcio.defense.gov/Portals/0/Documents/Library/DoDEnterpriseDevSecOpsStrategyGuide.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "U.S. Government work (public domain)",
     "classification": "public", "topics": ["strategy", "governance", "adoption"]},
    {"id": "dod-devsecops-reference-design", "source_title": "DoD DevSecOps Reference Design",
     "owner": "DoD CIO", "framework": "DoD DevSecOps", "domain": "devsecops",
     "url": "https://dodcio.defense.gov/Portals/0/Documents/Library/DevSecOpsReferenceDesign.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "U.S. Government work (public domain)",
     "classification": "public", "topics": ["reference-architecture", "pipeline", "control-gates"]},
    {"id": "dod-continuous-authorization", "source_title": "DoD Continuous Authorization Implementation Guide",
     "owner": "DoD CIO", "framework": "DoD cATO", "domain": "compliance",
     "url": "https://dodcio.defense.gov/Portals/0/Documents/Library/DoDCIO-ContinuousAuthorizationImplementationGuide.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "U.S. Government work (public domain)",
     "classification": "public", "topics": ["cato", "ongoing-authorization", "control-inheritance"]},
    {"id": "nsa-app-workload-pillar", "source_title": "CSI — Zero Trust: Application & Workload Pillar",
     "owner": "NSA", "framework": "NSA Zero Trust", "domain": "zero-trust",
     "url": "https://media.defense.gov/2024/May/22/2003470825/-1/-1/0/CSI-APPLICATION-AND-WORKLOAD-PILLAR.PDF",
     "type": "pdf", "ingestion": "full_text", "license": "U.S. Government work (public domain)",
     "classification": "public", "topics": ["zero-trust", "workload", "least-privilege",
      "continuous-verification"]},
    {"id": "nsa-cloud-top10-mitigation", "source_title": "CSI — Cloud Top 10 Mitigation Strategies",
     "owner": "NSA/CISA", "framework": "NSA Cloud", "domain": "cloud-security",
     "url": "https://media.defense.gov/2024/Mar/07/2003407860/-1/-1/0/CSI-CloudTop10-Mitigation-Strategies.PDF",
     "type": "pdf", "ingestion": "full_text", "license": "U.S. Government work (public domain)",
     "classification": "public", "topics": ["cloud", "iam", "mfa", "logging", "segmentation"]},
    {"id": "nsa-cloud-top10-iac", "source_title": "CSI — Cloud Top 10: Infrastructure as Code",
     "owner": "NSA/CISA", "framework": "NSA Cloud", "domain": "iac-security",
     "url": "https://media.defense.gov/2024/Mar/07/2003407857/-1/-1/0/CSI-CLOUDTOP10-INFRASTRUCTURE-AS-CODE.PDF",
     "type": "pdf", "ingestion": "full_text", "license": "U.S. Government work (public domain)",
     "classification": "public", "topics": ["iac", "terraform", "misconfiguration", "policy"]},
    {"id": "nsa-k8s-hardening", "source_title": "Kubernetes Hardening Guidance (NSA/CISA)",
     "owner": "NSA/CISA", "framework": "NSA K8s", "domain": "container-security",
     "url": "https://media.defense.gov/2022/Aug/29/2003066362/-1/-1/0/CTR_KUBERNETES_HARDENING_GUIDANCE_1.2_20220829.PDF",
     "type": "pdf", "ingestion": "full_text", "license": "U.S. Government work (public domain)",
     "classification": "public", "topics": ["rbac", "network-policy", "pod-security", "secrets",
      "supply-chain"]},
    {"id": "cyclonedx-sbom", "source_title": "OWASP CycloneDX — Authoritative Guide to SBOM",
     "owner": "OWASP CycloneDX", "framework": "CycloneDX", "domain": "supply-chain",
     "url": "https://cyclonedx.org/guides/OWASP_CycloneDX-Authoritative-Guide-to-SBOM-en.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "CC BY-SA (OWASP)",
     "classification": "public", "topics": ["sbom", "components", "dependencies", "vex"]},
    {"id": "cyclonedx-cbom", "source_title": "OWASP CycloneDX — Authoritative Guide to CBOM",
     "owner": "OWASP CycloneDX", "framework": "CycloneDX", "domain": "supply-chain",
     "url": "https://cyclonedx.org/guides/OWASP_CycloneDX-Authoritative-Guide-to-CBOM-en.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "CC BY-SA (OWASP)",
     "classification": "public", "topics": ["cbom", "cryptography", "pqc", "crypto-agility"]},
    {"id": "cyclonedx-mbom", "source_title": "OWASP CycloneDX — Authoritative Guide to MBOM",
     "owner": "OWASP CycloneDX", "framework": "CycloneDX", "domain": "supply-chain",
     "url": "https://cyclonedx.org/guides/OWASP_CycloneDX-Authoritative-Guide-to-MBOM-en.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "CC BY-SA (OWASP)",
     "classification": "public", "topics": ["mbom", "manufacturing", "ml-bom", "lifecycle"]},

    # ---- Livros / web / repositórios (reference_only) ----
    {"id": "security-engineering", "source_title": "Security Engineering, 3rd ed. (Ross Anderson)",
     "owner": "Ross Anderson (Cambridge)", "framework": "Security Engineering", "domain": "security",
     "url": "https://www.cl.cam.ac.uk/archive/rja14/Papers/SEv3.pdf",
     "type": "ref", "ingestion": "reference_only", "license": "Wiley (free to read, copyright)",
     "classification": "public", "topics": ["threat-models", "economics", "protocols", "assurance"]},
    {"id": "owasp-asvs", "source_title": "OWASP Application Security Verification Standard (ASVS)",
     "owner": "OWASP", "framework": "OWASP ASVS", "domain": "verification",
     "url": "https://github.com/OWASP/ASVS",
     "type": "repo", "ingestion": "reference_only", "license": "CC BY-SA 4.0",
     "classification": "public", "topics": ["verification", "levels", "controls"]},
    {"id": "owasp-wstg", "source_title": "OWASP Web Security Testing Guide (WSTG)",
     "owner": "OWASP", "framework": "OWASP WSTG", "domain": "testing",
     "url": "https://owasp.org/www-project-web-security-testing-guide/",
     "type": "web", "ingestion": "reference_only", "license": "CC BY-SA 4.0",
     "classification": "public", "topics": ["dast", "test-cases", "methodology"]},
    {"id": "sre-secure-reliable", "source_title": "Building Secure and Reliable Systems (Google SRE)",
     "owner": "Google/O'Reilly", "framework": "SRE Security", "domain": "sre",
     "url": "https://sre.google/books/building-secure-reliable-systems/",
     "type": "web", "ingestion": "reference_only", "license": "O'Reilly (free to read)",
     "classification": "public", "topics": ["security-reliability", "design", "recovery"]},
    {"id": "sre-book", "source_title": "Site Reliability Engineering (SRE Book)",
     "owner": "Google/O'Reilly", "framework": "SRE", "domain": "sre",
     "url": "https://sre.google/sre-book/table-of-contents/",
     "type": "web", "ingestion": "reference_only", "license": "O'Reilly (free to read)",
     "classification": "public", "topics": ["slo", "error-budget", "toil", "release-eng"]},
    {"id": "sre-workbook", "source_title": "The Site Reliability Workbook",
     "owner": "Google/O'Reilly", "framework": "SRE", "domain": "sre",
     "url": "https://sre.google/workbook/table-of-contents/",
     "type": "web", "ingestion": "reference_only", "license": "O'Reilly (free to read)",
     "classification": "public", "topics": ["slo-practice", "canary", "on-call"]},
    {"id": "owasp-masvs", "source_title": "OWASP MASVS (Mobile App Security Verification Standard)",
     "owner": "OWASP", "framework": "OWASP MASVS", "domain": "mobile-security",
     "url": "https://mas.owasp.org/MASVS/",
     "type": "web", "ingestion": "reference_only", "license": "CC BY-SA 4.0",
     "classification": "public", "topics": ["mobile", "verification", "resilience"]},
    {"id": "owasp-mastg", "source_title": "OWASP MASTG (Mobile App Security Testing Guide)",
     "owner": "OWASP", "framework": "OWASP MASTG", "domain": "mobile-security",
     "url": "https://mas.owasp.org/MASTG/",
     "type": "web", "ingestion": "reference_only", "license": "CC BY-SA 4.0",
     "classification": "public", "topics": ["mobile-testing", "techniques", "tooling"]},
    {"id": "owasp-mas-checklists", "source_title": "OWASP MAS Checklists",
     "owner": "OWASP", "framework": "OWASP MAS", "domain": "mobile-security",
     "url": "https://mas.owasp.org/checklists/",
     "type": "web", "ingestion": "reference_only", "license": "CC BY-SA 4.0",
     "classification": "public", "topics": ["checklists", "mobile", "verification"]},

    # ---- IaC / policy-as-code (repos) ----
    {"id": "checkov", "source_title": "Checkov (IaC static analysis)",
     "owner": "Bridgecrew/Prisma", "framework": "Checkov", "domain": "iac-security",
     "url": "https://github.com/bridgecrewio/checkov",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["iac-scan", "terraform", "misconfig", "policies"]},
    {"id": "terrascan", "source_title": "Terrascan (IaC policy scanner)",
     "owner": "Tenable", "framework": "Terrascan", "domain": "iac-security",
     "url": "https://github.com/tenable/terrascan",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["iac-scan", "opa", "policy"]},
    {"id": "kics", "source_title": "KICS (Keeping Infrastructure as Code Secure)",
     "owner": "Checkmarx", "framework": "KICS", "domain": "iac-security",
     "url": "https://github.com/Checkmarx/kics",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["iac-scan", "queries", "misconfig"]},
    {"id": "tfsec", "source_title": "tfsec (Terraform static analysis)",
     "owner": "Aqua Security", "framework": "tfsec", "domain": "iac-security",
     "url": "https://github.com/aquasecurity/tfsec",
     "type": "repo", "ingestion": "reference_only", "license": "MIT",
     "classification": "public", "topics": ["terraform", "scan", "checks"]},
    {"id": "terratest", "source_title": "Terratest (IaC testing)",
     "owner": "Gruntwork", "framework": "Terratest", "domain": "iac-security",
     "url": "https://github.com/gruntwork-io/terratest",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["iac-testing", "go", "integration"]},
    {"id": "opa", "source_title": "Open Policy Agent (OPA)",
     "owner": "OPA (CNCF)", "framework": "OPA", "domain": "policy-as-code",
     "url": "https://github.com/open-policy-agent/opa",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["rego", "policy", "admission-control"]},
    {"id": "conftest", "source_title": "Conftest (policy tests with OPA/Rego)",
     "owner": "OPA (CNCF)", "framework": "Conftest", "domain": "policy-as-code",
     "url": "https://github.com/open-policy-agent/conftest",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["policy-tests", "rego", "ci-gate"]},
]


# --------------------------------------------------------------------------- #
# Corpus curado (resumos autorais — conhecimento offline)                     #
# --------------------------------------------------------------------------- #
def _c(cid, title, owner, url, framework, domain, section, text, topics):
    return {"id": f"corpus::{cid}", "source_title": title, "owner": owner, "url": url,
            "framework": framework, "domain": domain, "type": "corpus",
            "ingestion": "full_text", "classification": "public",
            "license": "resumo autoral (paráfrase), fonte citada",
            "metadata": {"section": section, "topics": topics}, "text": text}


CORPUS: list[dict] = [
    _c("ssdf", "NIST SSDF (SP 800-218)", "NIST",
       "https://nvlpubs.nist.gov/nistpubs/specialpublications/nist.sp.800-218.pdf",
       "NIST SSDF", "secure-sdlc", "Quatro grupos de práticas",
       "O SSDF organiza o desenvolvimento seguro em quatro grupos de práticas: Preparar a "
       "Organização (PO — papéis, ferramentas, treino, requisitos de segurança), Proteger o "
       "Software (PS — proteger código e releases contra adulteração, com integridade e "
       "assinatura), Produzir Software Bem Protegido (PW — desenho seguro, revisão, análise "
       "estática, testes de segurança, configuração segura por padrão) e Responder a "
       "Vulnerabilidades (RV — identificar, avaliar e remediar, com divulgação responsável). "
       "É a base de referência para a esteira de DevSecOps desta fábrica.",
       ["po", "ps", "pw", "rv", "practices"]),
    _c("devsecops-culture", "Cultura DevSecOps (DoD Fundamentals)", "DoD CIO",
       "https://dodcio.defense.gov/Portals/0/Documents/Library/DoD%20Enterprise%20DevSecOps%20Fundamentals%20v2.5.pdf",
       "DoD DevSecOps", "devsecops", "Shift-left e responsabilidade compartilhada",
       "DevSecOps integra segurança em todo o ciclo (planejar→codificar→build→test→release→"
       "deploy→operar→monitorar), com segurança como responsabilidade compartilhada e "
       "automatizada (shift-left), não um portão no fim. Princípios: automação de controles, "
       "feedback rápido, entrega contínua com gates de segurança, e uma 'software factory' "
       "reutilizável. Métricas DORA (lead time, frequência de deploy, MTTR, change fail rate) "
       "medem o fluxo sem sacrificar segurança.",
       ["shift-left", "shared-responsibility", "automation", "software-factory", "dora"]),
    _c("devsecops-pipeline", "Esteira segura (secure pipeline)", "NSA/CISA / SSDF",
       "https://media.defense.gov/2023/Jun/28/2003249466/-1/-1/0/CSI_DEFENDING_CI_CD_ENVIRONMENTS.PDF",
       "Secure Pipeline", "cicd-security", "Gates de segurança",
       "A esteira segura insere controles proporcionais em cada estágio: detecção de segredos, "
       "SAST (código), SCA (dependências/CVE), scan de IaC, scan de imagem/container, DAST "
       "(aplicação rodando) e testes de regressão. Boas práticas: build único num contexto "
       "confiável, runners efêmeros e isolados, menor privilégio nas permissões, pin de "
       "actions/plugins/imagens por digest, geração de SBOM e proveniência no build, assinatura "
       "de artefatos imutáveis, e verificação de digest/assinatura/proveniência/política antes "
       "do deploy. Preserve evidência sanitizada.",
       ["secrets", "sast", "sca", "dast", "iac-scan", "container-scan", "gates"]),
    _c("cicd-security", "Segurança de CI/CD e supply chain", "NSA/CISA / SLSA",
       "https://media.defense.gov/2023/Jun/28/2003249466/-1/-1/0/CSI_DEFENDING_CI_CD_ENVIRONMENTS.PDF",
       "CI/CD Security", "cicd-security", "Ameaças à cadeia",
       "A cadeia de CI/CD é alvo de ataques de supply chain (dependências maliciosas, "
       "comprometimento do build, credenciais expostas). Defesas: isolar código não confiável de "
       "segredos e redes protegidas, mínimo privilégio para tokens/service accounts, revisão de "
       "código obrigatória, e integridade de artefatos. O framework SLSA define níveis "
       "crescentes de garantia de proveniência (do build ao release). Trate o pipeline como "
       "produção: ele tem acesso a segredos e produz o que roda.",
       ["supply-chain", "slsa", "provenance", "least-privilege", "threats"]),
    _c("iac-security", "Segurança de IaC", "NSA / checkov/terrascan/tfsec/kics",
       "https://media.defense.gov/2024/Mar/07/2003407857/-1/-1/0/CSI-CLOUDTOP10-INFRASTRUCTURE-AS-CODE.PDF",
       "IaC Security", "iac-security", "Scan de misconfiguração",
       "Infraestrutura como código (Terraform, CloudFormation, K8s manifests, Helm) deve ser "
       "escaneada por misconfiguração antes de aplicar: Checkov, tfsec, KICS e Terrascan checam "
       "regras (buckets públicos, portas abertas, criptografia ausente, IAM excessivo) no CI. "
       "Combine com testes de IaC (Terratest) e políticas versionadas. Corrigir no código-fonte "
       "da infra é mais barato e auditável que remediar recursos em produção.",
       ["misconfiguration", "checkov", "tfsec", "kics", "terrascan", "ci-scan"]),
    _c("policy-as-code", "Policy as Code (OPA/Rego/Conftest)", "OPA",
       "https://github.com/open-policy-agent/opa", "OPA", "policy-as-code", "Políticas versionadas",
       "Policy as Code expressa regras de conformidade como código versionado e testável. O Open "
       "Policy Agent (OPA) avalia políticas escritas em Rego contra entradas JSON (manifests, "
       "planos Terraform, requisições de admissão no Kubernetes via Gatekeeper). Conftest roda "
       "essas políticas no CI como gate (ex.: negar container como root, exigir limites de "
       "recurso, proibir imagens não assinadas). Centraliza a decisão de política e a desacopla "
       "do serviço.",
       ["opa", "rego", "conftest", "gatekeeper", "admission-control"]),
    _c("sbom", "SBOM/CBOM/MBOM (CycloneDX)", "OWASP CycloneDX",
       "https://cyclonedx.org/guides/OWASP_CycloneDX-Authoritative-Guide-to-SBOM-en.pdf",
       "CycloneDX", "supply-chain", "Bill of Materials",
       "Um SBOM (Software Bill of Materials) lista todos os componentes e dependências de um "
       "software, permitindo rastrear vulnerabilidades (com VEX indicando exploitabilidade) e "
       "licenças. CycloneDX é um padrão OWASP para SBOM e também CBOM (Cryptography BOM — "
       "inventário criptográfico, útil para agilidade pós-quântica) e MBOM (Manufacturing/ML "
       "BOM). Gere o SBOM no build (ex.: Syft/cdxgen), assine-o e distribua com o artefato; "
       "monitore continuamente contra bases de CVE.",
       ["sbom", "cbom", "mbom", "vex", "components", "cve"]),
    _c("container-security", "Segurança de containers", "comunidade / NSA",
       "https://media.defense.gov/2022/Aug/29/2003066362/-1/-1/0/CTR_KUBERNETES_HARDENING_GUIDANCE_1.2_20220829.PDF",
       "Container Security", "container-security", "Imagem e runtime",
       "Endureça imagens: base mínima (distroless/slim), usuário não-root, sem segredos na "
       "imagem, multi-stage build, pin por digest e scan de vulnerabilidades (Trivy/Grype). Em "
       "runtime, aplique menor privilégio (drop capabilities, read-only rootfs, seccomp/"
       "AppArmor), limites de recurso e políticas de admissão. Assine imagens (cosign) e "
       "verifique proveniência antes de rodar.",
       ["distroless", "non-root", "image-scan", "cosign", "seccomp", "least-privilege"]),
    _c("k8s-hardening", "Hardening de Kubernetes (NSA/CISA)", "NSA/CISA",
       "https://media.defense.gov/2022/Aug/29/2003066362/-1/-1/0/CTR_KUBERNETES_HARDENING_GUIDANCE_1.2_20220829.PDF",
       "K8s Hardening", "container-security", "Controles do cluster",
       "O guia NSA/CISA de hardening de Kubernetes recomenda: escanear pods/containers por "
       "vulnerabilidade e misconfiguração; rodar com menor privilégio (Pod Security Standards, "
       "sem root, sem privilégio); isolar rede com NetworkPolicies; RBAC restritivo e contas de "
       "serviço mínimas; criptografar segredos e etcd; e centralizar logs/auditoria. Trate o "
       "control plane e a cadeia de imagens como superfícies críticas.",
       ["rbac", "network-policy", "pod-security", "secrets", "audit"]),
    _c("secrets-management", "Gestão de segredos", "comunidade",
       "https://owasp.org/", "Secrets Management", "secrets", "Nada no código",
       "Segredos (chaves, tokens, senhas) nunca ficam no código ou na imagem: use um cofre "
       "(Vault, cloud secret manager) ou variáveis de ambiente injetadas em runtime, com "
       "rotação e revogação. Detecte vazamentos no CI (gitleaks/trufflehog) e no histórico do "
       "Git. Dê o mínimo escopo e vida curta a credenciais; prefira identidade de carga de "
       "trabalho (OIDC/workload identity) a segredos estáticos. Nesta fábrica, segredos vivem "
       "no `.env` (fora do versionamento).",
       ["vault", "rotation", "leak-detection", "workload-identity", "env"]),
    _c("sast-dast-sca", "SAST, DAST e SCA", "OWASP",
       "https://owasp.org/www-project-developer-guide/", "AppSec Testing", "testing",
       "Complementaridade",
       "SAST analisa o código-fonte parado (encontra padrões inseguros, injeção, cripto fraca) — "
       "cedo e barato, mas com falsos positivos. DAST testa a aplicação rodando (encontra "
       "problemas de runtime/config, ex.: OWASP ZAP contra a WSTG). SCA analisa dependências de "
       "terceiros contra CVEs e licenças. Os três são complementares — nenhum sozinho cobre "
       "tudo. Ajuste severidade e trate falsos positivos com supressão justificada e versionada.",
       ["sast", "dast", "sca", "zap", "false-positives"]),
    _c("artifact-integrity", "Integridade de artefatos e proveniência", "Sigstore / SLSA",
       "https://media.defense.gov/2023/Jun/28/2003249466/-1/-1/0/CSI_DEFENDING_CI_CD_ENVIRONMENTS.PDF",
       "Artifact Integrity", "supply-chain", "Assinar e verificar",
       "Garanta que o que roda é o que foi construído: build único num contexto confiável, "
       "artefatos imutáveis, assinatura (cosign/Sigstore) e proveniência (in-toto/SLSA) gerada "
       "no build. Antes do deploy, verifique digest, assinatura, proveniência e política; só "
       "então autorize o ambiente. Pin de dependências/imagens por digest evita substituição "
       "silenciosa. É a base contra ataques de supply chain.",
       ["cosign", "sigstore", "in-toto", "slsa", "provenance", "signing"]),
    _c("zero-trust", "Zero Trust (Application & Workload)", "NSA",
       "https://media.defense.gov/2024/May/22/2003470825/-1/-1/0/CSI-APPLICATION-AND-WORKLOAD-PILLAR.PDF",
       "Zero Trust", "zero-trust", "Nunca confie, sempre verifique",
       "Zero Trust assume comprometimento: nunca confie por localização de rede, sempre "
       "verifique identidade e autorização por requisição, com menor privilégio e "
       "microssegmentação. No pilar de Aplicação e Carga de Trabalho: autenticação forte entre "
       "serviços (mTLS/identidade de carga), autorização por política, monitoramento contínuo e "
       "isolamento. Complementa a segurança de borda com verificação contínua interna.",
       ["least-privilege", "microsegmentation", "mtls", "continuous-verification"]),
    _c("continuous-authorization", "Autorização contínua (cATO)", "DoD CIO",
       "https://dodcio.defense.gov/Portals/0/Documents/Library/DoDCIO-ContinuousAuthorizationImplementationGuide.pdf",
       "cATO", "compliance", "Compliance como código",
       "A Autorização Contínua (cATO) substitui a certificação pontual por monitoramento e "
       "evidência contínuos: controles automatizados, coleta de evidência no pipeline, e "
       "avaliação de risco em tempo real permitem autorização permanente enquanto os controles "
       "se mantêm efetivos. Requer inventário de controles, herança de controles da plataforma/"
       "software factory, e observabilidade de segurança. Aproxima compliance de 'compliance as "
       "code'.",
       ["cato", "continuous-monitoring", "evidence", "control-inheritance", "risk"]),
    _c("cloud-security-top10", "Cloud Top 10 (NSA/CISA)", "NSA/CISA",
       "https://media.defense.gov/2024/Mar/07/2003407860/-1/-1/0/CSI-CloudTop10-Mitigation-Strategies.PDF",
       "NSA Cloud", "cloud-security", "Mitigações de nuvem",
       "As dez mitigações de nuvem da NSA/CISA incluem: entender o modelo de responsabilidade "
       "compartilhada, IAM seguro com MFA e menor privilégio, gestão de chaves e criptografia, "
       "segmentação de rede, gestão de exposição e superfície, logging/monitoramento centralizado, "
       "segurança de IaC, gestão de patches/vulnerabilidades, e higiene de contas/serviços. "
       "Guiam a operação segura da aplicação entregue em nuvem/híbrido.",
       ["shared-responsibility", "iam", "mfa", "encryption", "logging"]),
    _c("sre-security", "Building Secure and Reliable Systems (SRE)", "Google/O'Reilly",
       "https://sre.google/books/building-secure-reliable-systems/", "SRE Security", "sre",
       "Segurança e confiabilidade juntas",
       "Segurança e confiabilidade compartilham objetivos: sistemas que falham de forma segura e "
       "se recuperam. Práticas SRE úteis ao DevSecOps: SLOs (inclusive de segurança) e error "
       "budget, defesa em profundidade e menor privilégio, design para recuperação (rollback, "
       "kill switch), postmortems sem culpa, e automação para reduzir toil e erro humano. Deploy "
       "gradual (canary) e observabilidade permitem detectar e conter incidentes cedo.",
       ["slo", "recovery", "defense-in-depth", "postmortem", "canary"]),
    _c("mobile-security", "OWASP MASVS/MASTG (mobile)", "OWASP",
       "https://mas.owasp.org/MASVS/", "OWASP MAS", "mobile-security", "Segurança mobile",
       "Para apps mobile, o OWASP MASVS define requisitos de segurança verificáveis "
       "(armazenamento, criptografia, autenticação, comunicação de rede, resistência a "
       "engenharia reversa) e o MASTG detalha técnicas de teste e ferramentas por plataforma "
       "(Android/iOS). Use os checklists MAS para verificação. Relevante quando a solução tem "
       "cliente mobile: proteção de dados locais, pinning de certificado e hardening do binário.",
       ["masvs", "mastg", "storage", "reverse-engineering", "pinning"]),
    _c("security-engineering", "Security Engineering (Ross Anderson)", "Ross Anderson",
       "https://www.cl.cam.ac.uk/archive/rja14/Papers/SEv3.pdf", "Security Engineering", "security",
       "Engenharia de segurança",
       "Security Engineering (Anderson) trata de construir sistemas que permanecem confiáveis "
       "sob adversidade: comece pelo modelo de ameaça (quem é o atacante, o que ganha, o que "
       "custa), entenda a economia da segurança (incentivos determinam falhas), e não invente "
       "criptografia — use protocolos revisados. Defesa em profundidade, mínimo privilégio e "
       "premissas explícitas de confiança são recorrentes. Fundamenta as decisões de segurança "
       "da esteira e da aplicação.",
       ["threat-model", "security-economics", "protocols", "assurance", "trust"]),
]


def _write_jsonl(path: Path, rows: list[dict]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", encoding="utf-8") as fh:
        for row in rows:
            fh.write(json.dumps(row, ensure_ascii=False) + "\n")


def main() -> None:
    _write_jsonl(OUT / "sources_manifest.jsonl", MANIFEST)
    _write_jsonl(OUT / "frameworks_corpus.jsonl", CORPUS)
    print(f"manifesto:  {len(MANIFEST):>2} fontes  → {OUT / 'sources_manifest.jsonl'}")
    print(f"corpus:     {len(CORPUS):>2} resumos → {OUT / 'frameworks_corpus.jsonl'}")
    pdfs = [m for m in MANIFEST if m["type"] == "pdf" and m["ingestion"] == "full_text"]
    print(f"PDFs full_text (ingestão real): {len(pdfs)} — {', '.join(m['id'] for m in pdfs)}")


if __name__ == "__main__":
    main()
