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
- **App:** /apps/prj-651168e5ae/
- **Código:** /api/projects/prj-651168e5ae/source.zip
- **Docs:** /api/projects/prj-651168e5ae/docs

## 8. Decisões de arquitetura (ADRs)
### ADR-OPS01 — Esteira DevSecOps com gates de segurança shift-left, SBOM e assinatura (aceito)
- **Contexto:** Publicar a aplicação com segurança de supply chain e conformidade alinhada ao NIST SSDF e às guias DoD/NSA, sem travar a entrega.
- **Decisão:** CI com secret-scan/SAST/SCA/IaC-scan/image-scan, build único, SBOM CycloneDX, assinatura (cosign) + proveniência (SLSA), policy-as-code (OPA/conftest) e verificação antes do deploy; imagem endurecida não-root.
- **Consequências:** Maior garantia de integridade e menor risco de supply chain; custo de runtime do pipeline e gestão de falsos positivos.

## 9. Frameworks aplicados
—

## 10. Referências (RAG — DevSecOps + leitura cruzada 05/09)
- (fonte)
- (fonte)
