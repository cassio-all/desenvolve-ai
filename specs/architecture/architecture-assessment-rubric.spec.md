# Spec: Architecture Assessment Rubric

## Escala

- 0-49: fraca, não pronta para implementação.
- 50-69: parcial, precisa revisão importante.
- 70-84: aceitável com ressalvas.
- 85-94: boa, pronta para execução controlada.
- 95-100: excelente, clara, segura, operável e evolutiva.

## Rubrica

| Critério | Peso | Evidência esperada |
|---|---:|---|
| Problema e escopo | 10 | Objetivo, escopo, fora de escopo, stakeholders |
| Requisitos | 10 | RFs, NFRs, volumetria, restrições |
| Coerência técnica | 12 | Componentes, responsabilidades, padrões |
| Segurança | 12 | IAM, secrets, criptografia, auditoria, threat model |
| Dados e IA | 10 | persistência, governança, RAG/memória, qualidade |
| Integração | 8 | APIs, eventos, contratos, idempotência |
| Operação | 10 | CI/CD, SLO, logs, métricas, traces, rollback |
| Escala e resiliência | 8 | failover, filas, retry, degradação, DR |
| Custo | 8 | drivers de custo, limites, otimização |
| Evolução | 6 | modularidade, substituibilidade, versionamento |
| Testabilidade | 4 | testes de contrato, carga, E2E, avaliação IA |
| Documentação | 2 | ADRs, diagramas, runbooks |

## Veredito

- Aceitar: score >= 85 e sem risco crítico aberto.
- Aceitar com ressalvas: score 70-84 ou riscos médios mitigáveis.
- Revisar: score 50-69 ou lacunas críticas.
- Rejeitar: score < 50 ou risco crítico sem mitigação.
