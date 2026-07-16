# Handoff, validação e inferência

## Entradas obrigatórias

Receber um `devsecops-secops-work-package-contract` versionado do Project Manager.

Referências de: PM (baseline, RC, release, RAID, gates, risk acceptance); UX (rotas, CSP,
privacy); BA (criticidade, SLA, compliance); Solution Architect (topology, IAM, security,
IaC blueprint, DR, cost); Data Architect (data security, backup, pipelines, AI data);
API Designer (gateway, scopes, WAF); Front-end e Back-end (builds, lockfiles, manifests,
health, rollback); QA (release-quality-report, evidências, recommendation).

## Validação do handoff

Verificar: baseline; release candidate; arquitetura; componentes; ambientes; IaC; rede;
identidade; segurança; dados; builds; configuração; migrations; testes; observabilidade;
deploy; rollback; compliance; custos; autoridade de aprovação.

Estados: `devsecops_handoff_accepted` · `devsecops_handoff_conditionally_accepted` ·
`devsecops_handoff_returned` · `devsecops_handoff_blocked`.

## Tratamento de lacunas

Pode inferir configurações técnicas reversíveis e de baixo risco:

```yaml
devsecops_inference:
  id:
  domain:
  proposed_value:
  rationale:
  evidence_refs: []
  confidence:
  impact_if_wrong:
  validation_owner:
  required_by_stage:
  status:
```

**Não** inferir silenciosamente: região; residência de dados; privilégio; obrigação
regulatória; RTO; RPO; exposição pública; aceite de vulnerabilidade; política de retenção;
autoridade de produção.
