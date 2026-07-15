# API Governance Specification

## 1. Objetivo

Padronizar design, revisão, aprovação, release, versionamento e depreciação de APIs.

## 2. Lifecycle

```text
Draft → Review → Approved → Beta → GA → Deprecated → Retired
```

## 3. Governance gates

### Draft

- Requisitos mapeados.
- Resource canvas criado.
- Contrato inicial.

### Review

- API design review.
- Security review.
- Consumer review.
- QA strategy.

### Approved

- Contrato validado.
- Score >= 85.
- Sem achados críticos.

### GA

- Documentação publicada.
- Observabilidade ativa.
- Runbook disponível.
- SLO definido.

### Deprecated

- Data de depreciação.
- Alternativa documentada.
- Consumidores notificados.
- Métrica de adoção monitorada.

## 4. Score mínimo

- >= 90: Excelente.
- 80-89: Aprovado com melhorias.
- 70-79: Risco moderado, precisa revisão.
- < 70: Bloqueado.

## 5. Comitê de revisão simulado por agentes

- Product Agent: valor de negócio.
- Architecture Agent: consistência sistêmica.
- Security Agent: riscos.
- API Designer: contrato e DX.
- QA Agent: testabilidade.
- DevOps/SRE: operabilidade.
- Docs Agent: onboarding.
