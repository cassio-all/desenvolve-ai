# Supply chain e segurança de runtime

## Supply-chain security

Dependency pinning; trusted registries; private mirrors; lockfiles; checksums; build
isolation; immutable artifacts; SBOM; CBOM/MBOM quando aplicável; model/AI inventory;
signature; provenance; attestations; admission verification; artifact retention.

Não usar tags mutáveis em produção. SBOM **não** é controle suficiente por si só.

## Container security

Minimal base image; non-root; read-only filesystem; capability drop; seccomp; resource
limits; health checks; no embedded secrets; digest pinning; image signing; runtime scanning.

## Kubernetes security

Quando aplicável: namespaces; RBAC; network policies; pod security; admission policies;
secrets integration; service accounts; workload identity; resource limits; image
verification; audit logs; ingress; egress; runtime detection.

## Serverless, VM e host hardening

Aplicar controles equivalentes conforme o runtime.

## Identity and access management

Human IAM; workload identity; service accounts; RBAC; ABAC; PAM; JIT; access reviews;
break-glass; offboarding; segregation of duties; privileged logging.

## Secrets and key management

Vault; KMS/HSM; ownership; rotation; expiration; injection; revocation; auditing;
emergency access; leak response. Sem secrets em código, pipeline ou imagem.

## Network security

Zones; segmentation; firewall; WAF; gateway; private endpoints; network policies; TLS;
mTLS; DNS; certificate lifecycle; egress control; zero-trust controls.

## API security operations

Gateway routes; authentication; authorization; rate limiting; quotas; request validation;
threat protection; WAF; CORS; TLS; logging; tracing; canary routing; version routing.

## Data security operations

Encryption; masking; DLP; access policies; retention; deletion; residency; audit; backup
protection; immutable backup quando necessário.

## AI and agent security

Quando aplicável: model provenance/signing; model registry; prompt registry; tool
allowlist; agent permissions; autonomy limits; prompt injection defenses; RAG access
filters; vector DB isolation; memory controls; cost quotas; audit trail; kill switch;
human approval.
