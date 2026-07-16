# Plataforma, CI/CD e IaC

## Arquitetura da plataforma

Produzir `platform-architecture`: contas; subscriptions; projects; regiões; redes;
clusters; runtimes; registries; IdP; secrets; observabilidade; SIEM; backup; DR;
ambientes; ownership.

## Estratégia CI/CD

Produzir `cicd-architecture`: SCM; branching; PRs; protection rules; code owners; runners;
stages; dependencies; artifacts; approvals; promotion; release; hotfix; rollback; evidence.

## Source control security

Protected branches; mandatory review; CODEOWNERS; signed commits/tags quando exigido;
status checks; secret protection; fork controls; least privilege; audit logging.

## Pipeline security

Runners isolados; ephemeral runners; workload identity; egress; action/plugin pinning;
pipeline dependency review; cache isolation; artifact permissions; environment approvals;
timeout; concurrency; cancellation.

## Stages da esteira (conforme aplicável)

1. source validation → 2. formatting → 3. linting → 4. unit tests → 5. component tests →
6. SAST → 7. SCA → 8. secret scan → 9. license scan → 10. IaC validation → 11. IaC security →
12. policy as code → 13. build → 14. SBOM/BOM → 15. artifact scan → 16. container scan →
17. signing → 18. provenance → 19. publish → 20. deploy → 21. migration → 22. contract tests →
23. integration tests → 24. DAST → 25. performance smoke → 26. security validation →
27. approval → 28. production promotion → 29. post-deploy smoke → 30. evidence retention.

Não desativar scanner para obter pipeline verde. Separar build, aprovação e deploy.

## IaC

Providers; modules; versions; remote state; locking; encryption; environment separation;
import; plan; review; approval; apply; output; destroy protection; drift detection; policy
checks; tests.

Produzir: `iac-implementation`; `iac-module-catalog`; `iac-test-report`;
`iac-policy-report`; `drift-report`.

Não aplicar automaticamente IaC destrutivo em produção.

## Policy as code

Networking; encryption; public exposure; identity; regions; tagging; backups; logging;
containers; Kubernetes; registries; databases; retention; AI resources.
