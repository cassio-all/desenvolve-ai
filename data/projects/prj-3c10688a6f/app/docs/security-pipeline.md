# Esteira DevSecOps — Aplicação

> Gerado pelo agente **11 DevSecOps**, fundamentado na base de conhecimento de
> DevSecOps (RAG) — NIST SSDF, DoD/NSA DevSecOps, CI/CD security, CycloneDX SBOM.

## 1. Pipeline — executado na CI
test (obrigatório: pytest da app) → secret-scan (gitleaks) → SAST (bandit) → SCA (pip-audit)

## 1.1 Pipeline — opt-in (exige build de imagem/registry)
build imagem → SBOM (syft) → image-scan (trivy) → assinatura (cosign) + proveniência (SLSA) → policy-gate (conftest) → deploy

## 2. Scans de segurança (executados)
- segredos (gitleaks)
- SAST (bandit)
- SCA (pip-audit)

## 2.1 Scans opt-in
- IaC (checkov)
- imagem (trivy)
- DAST (ZAP)

## 3. Supply chain / integridade de artefatos
- SBOM CycloneDX
- assinatura (cosign)
- proveniência (SLSA)
- pin por digest

## 4. Hardening
- imagem não-root
- menor privilégio de permissões CI
- runners efêmeros
- policy-as-code (OPA/conftest)

## 5. Alinhamento NIST SSDF
PO (org), PS (proteger releases), PW (produzir seguro), RV (responder a vulnerabilidades)

## 6. Gates de release
- sem findings críticos/altos abertos
- SBOM gerado
- artefato assinado e verificado
- políticas OPA aprovadas
- veredito de QA (10) = passed

## 7. Publicação
- **App:** /apps/prj-3c10688a6f/
- **Código:** /api/projects/prj-3c10688a6f/source.zip
- **Docs:** /api/projects/prj-3c10688a6f/docs

## 8. Decisões de arquitetura (ADRs)
### ADR-OPS01 — Esteira DevSecOps com gates de segurança shift-left, SBOM e assinatura (aceito)
- **Contexto:** Publicar a aplicação com segurança de supply chain e conformidade alinhada ao NIST SSDF e às guias DoD/NSA, sem travar a entrega.
- **Decisão:** CI com secret-scan/SAST/SCA/IaC-scan/image-scan, build único, SBOM CycloneDX, assinatura (cosign) + proveniência (SLSA), policy-as-code (OPA/conftest) e verificação antes do deploy; imagem endurecida não-root.
- **Consequências:** Maior garantia de integridade e menor risco de supply chain; custo de runtime do pipeline e gestão de falsos positivos.

## 9. Frameworks aplicados
Artifact Integrity, CI/CD Security, K8s Hardening, NIST AI RMF, NIST SSDF, NSA K8s, Resilience, SRE Security, Secrets Management

## 10. Referências (RAG — DevSecOps + leitura cruzada 05/09)
- Building Secure and Reliable Systems (SRE) (Google/O'Reilly) — SRE Security, p. 1 · https://sre.google/books/building-secure-reliable-systems/
- Gestão de segredos (comunidade) — Secrets Management, p. 1 · https://owasp.org/
- specs
- Segurança de CI/CD e supply chain (NSA/CISA / SLSA) — CI/CD Security, p. 1 · https://media.defense.gov/2023/Jun/28/2003249466/-1/-1/0/CSI_DEFENDING_CI_CD_ENVIRONMENTS.PDF
- Integridade de artefatos e proveniência (Sigstore / SLSA) — Artifact Integrity, p. 1 · https://media.defense.gov/2023/Jun/28/2003249466/-1/-1/0/CSI_DEFENDING_CI_CD_ENVIRONMENTS.PDF
- docs
- Hardening de Kubernetes (NSA/CISA) (NSA/CISA) — K8s Hardening, p. 1 · https://media.defense.gov/2022/Aug/29/2003066362/-1/-1/0/CTR_KUBERNETES_HARDENING_GUIDANCE_1.2_20220829.PDF
- Kubernetes Hardening Guidance (NSA/CISA) (NSA/CISA) — NSA K8s, p. 4 · https://media.defense.gov/2022/Aug/29/2003066362/-1/-1/0/CTR_KUBERNETES_HARDENING_GUIDANCE_1.2_20220829.PDF
- NIST SSDF (SP 800-218) (NIST) — NIST SSDF, p. 1 · https://nvlpubs.nist.gov/nistpubs/specialpublications/nist.sp.800-218.pdf
- NIST SP 800-218 — Secure Software Development Framework (SSDF) (NIST (U.S. Dept. of Commerce)) — NIST SSDF, p. 34–35 · https://nvlpubs.nist.gov/nistpubs/specialpublications/nist.sp.800-218.pdf
- NIST AI Risk Management Framework (NIST) — NIST AI RMF, p. 1 · https://nvlpubs.nist.gov/nistpubs/CSWP/NIST.CSWP.29.pdf
- Resiliência e confiabilidade (comunidade) — Resilience, p. 1 · https://learn.microsoft.com/azure/architecture/patterns/
