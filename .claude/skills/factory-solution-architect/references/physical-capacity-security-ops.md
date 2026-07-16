# Arquitetura física, capacity, segurança e operação

## Arquitetura-alvo (views)

Produzir: visão executiva; C4 Context; C4 Container; C4 Component; process view; runtime
view; deployment view; integration view; data flow view; security view; operational view;
cost view.

## Catálogo de componentes

```yaml
architecture_component:
  id:
  name:
  layer:
  type:
  responsibility:
  capabilities: []
  technology_option:
  deployment_unit:
  data_owned: []
  interfaces: []
  dependencies: []
  scaling_unit:
  availability_target:
  security_classification:
  observability:
  backup:
  disaster_recovery:
  estimated_capacity:
  estimated_cost:
  implementation_owner:
  related_requirements: []
  related_adrs: []
```

Produzir `component-bill-of-materials`.

## Arquitetura física

Produzir: ambientes; regiões; zonas; rede; sub-redes; gateways; load balancers; firewalls;
private endpoints; DNS; certificados; identidade; secrets; compute; storage; banco; cache;
mensageria; observabilidade; backup; DR.

Artefatos: `deployment-topology`; `network-architecture`; `identity-access-architecture`;
`security-architecture`; `environment-topology`; `disaster-recovery-architecture`;
`runtime-architecture`.

## Capacity planning

Cenários: `low`; `base`; `high`; `stress`.

Considerar: usuários; concorrência; RPS; transações; payloads; leituras; escritas;
armazenamento; crescimento; retenção; tráfego; batch; streaming; IA; tokens; embeddings;
GPUs; ambientes; replicação; backup.

Produzir `capacity-model`. Não dimensionar sem volumetria ou premissas explícitas.

## Arquitetura de segurança

Definir: trust boundaries; identidade; autenticação; autorização; privilégios;
segregação; secrets; chaves; criptografia; rede; proteção de APIs; proteção de dados;
logging; auditoria; ameaças; controles; resposta.

Produzir: `security-architecture`; `threat-model-input`; `security-controls-mapping`.

## Arquitetura operacional

Definir: SLIs; SLOs; error budgets; logs; métricas; traces; alertas; dashboards; runbooks;
incidentes; backup; DR; capacity; patching; manutenção; suporte; on-call; continuidade.

Produzir `operational-architecture`.
