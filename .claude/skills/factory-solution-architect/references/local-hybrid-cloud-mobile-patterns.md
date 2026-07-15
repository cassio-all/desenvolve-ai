# Padrões para Arquiteturas Locais, Híbridas, Cloud e Mobile

## Local-first

Use quando:

- dados não podem sair do ambiente;
- latência local é crítica;
- custo de cloud é restritivo;
- operação precisa funcionar offline;
- há dependência de hardware local.

Riscos:

- menor elasticidade;
- maior complexidade de atualização;
- backup e DR exigem disciplina;
- observabilidade pode ser limitada.

## Híbrida

Use quando:

- parte do processamento precisa ficar local;
- cloud é usada para orquestração, analytics ou backup;
- existem restrições de residência de dados;
- há necessidade de fallback entre ambientes.

Padrões úteis:

- control plane cloud + data plane local;
- filas para sincronização assíncrona;
- cache local com reconciliação;
- edge gateway;
- políticas de replicação;
- observabilidade federada.

## Cloud-native

Use quando:

- elasticidade é importante;
- time-to-market depende de serviços gerenciados;
- há necessidade de alta disponibilidade;
- a equipe quer reduzir operação de infraestrutura.

Riscos:

- lock-in;
- custo variável sem governança;
- complexidade de IAM e rede;
- dependência de serviços gerenciados.

## Mobile

Padrões:

- BFF para mobile;
- offline-first quando há intermitência;
- sincronização idempotente;
- feature flags;
- armazenamento seguro local;
- push notifications com consentimento;
- versionamento de APIs;
- observabilidade client-side.

## Edge/IA local

Padrões:

- inferência local para baixa latência;
- fallback cloud para casos complexos;
- modelo pequeno local + modelo maior remoto;
- cache semântico local;
- política de retenção de prompts/respostas;
- isolamento de processos e permissões.
