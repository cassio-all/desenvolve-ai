# Checklist de Revisão Arquitetural

## Negócio

- O objetivo de negócio está claro?
- O escopo está delimitado?
- Os stakeholders estão identificados?
- Há critérios de sucesso?

## Solução

- Componentes principais estão descritos?
- Responsabilidades são claras?
- Há separação adequada entre camadas?
- Existem dependências críticas?
- Há acoplamento excessivo?

## Dados

- Domínios de dados estão definidos?
- Fonte da verdade está clara?
- Consistência está especificada?
- Retenção e descarte foram considerados?
- Linhagem e auditoria foram consideradas?

## Integração

- APIs possuem contratos?
- Eventos possuem schema e versionamento?
- Timeouts, retries e idempotência foram definidos?
- Há estratégia para falhas parciais?

## Segurança

- Autenticação e autorização estão claras?
- Secrets estão protegidos?
- Dados sensíveis estão classificados?
- Logs evitam vazamento de informação?
- Há segregação de ambientes?

## Operação

- CI/CD está definido?
- Rollback está definido?
- Observabilidade cobre logs, métricas e traces?
- SLOs foram definidos?
- Alertas são acionáveis?

## Custo

- Há estimativa de custo recorrente?
- Há drivers de custo identificados?
- Há mecanismos de limitação de consumo?
- Existem alternativas mais econômicas?

## Mobile/Web

- Estratégia offline/online foi considerada?
- Latência percebida foi tratada?
- Estado local e sincronização estão claros?
- Segurança no cliente foi considerada?

## IA/Agentes

- Ferramentas dos agentes têm permissões mínimas?
- Memória tem escopo e retenção?
- Prompt injection foi considerado?
- Há avaliação de qualidade de respostas?
- Há fallback humano ou revisão?
