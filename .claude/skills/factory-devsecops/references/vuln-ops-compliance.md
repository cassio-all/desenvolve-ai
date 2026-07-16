# Vulnerabilidades, operações, compliance e release

## Vulnerability management

Discovery; correlation; deduplication; prioritization; ownership; SLA; remediation;
retest; exception; closure; zero-day response.

Produzir `vulnerability-register`. Scan sem triagem **não** é gestão de vulnerabilidade.
Não aceitar crítica sem processo formal.

## Security gates

Por: severity; exploitability; reachability; exposure; asset criticality; known
exploitation; compensating controls.

## Security exceptions

Owner; approver; risco; justificativa; controle compensatório; prazo; remediation plan;
evidence; expiration.

## Observabilidade

Logs; metrics; traces; dashboards; synthetic monitoring; SLI/SLO; alerts; correlation;
redaction; cost telemetry.

## Security logging

Authentication; authorization; privileged access; configuration changes; deployments;
pipeline changes; secrets; network; gateway; databases; data access; agents; AI tools.
Logging ≠ detecção.

## SIEM

Log sources; ingestion; normalization; retention; correlation; detections; dashboards;
alert routing; evidence preservation.

## Detection engineering

Detection catalog; rule tests; mappings to threats; severity; suppression; tuning;
response actions; ownership.

## SOAR e incident response

Automatizar respostas de baixo risco; playbooks para críticas. IR: preparation; detection;
triage; classification; containment; eradication; recovery; communication; evidence;
forensics; notification; post-incident review.

Não automatizar contenção de alto impacto sem autorização.

Produzir: `incident-response-plan`; `incident-runbooks`; `incident-register`;
`post-incident-reports`.

## Threat intelligence and hunting

Quando aplicável: ingest TI; map TTPs; update detections; hunts; findings; retro-hunt.

## Backup and DR

Schedules; retention; encryption; immutability; restore; failover; failback; RTO; RPO;
evidence. Backup configurado ≠ restore validado.

## Configuration and deployment

Environment promotion; config validation; feature flags; drift; ownership. Strategies:
rolling; blue-green; canary; recreate; progressive delivery. Migrations: pre-check;
backup; expand-and-contract; validation; rollback; evidence.

## Release governance

Antes de produção: artifact identity; signature; provenance; SBOM; scans; QA verdict;
exceptions; approvals; migration; rollback; observability; incident readiness.

## Compliance automation

```text
controle → implementação → pipeline check → runtime check → evidência → owner → exceção
```

Produzir `continuous-compliance-report`.

## FinOps controls

Tags; budgets; alerts; TTL; ephemeral environments; quotas; autoscaling; AI cost limits;
anomaly detection; cost allocation.
