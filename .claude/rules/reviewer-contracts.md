---
paths:
  - "contracts/**/*.json"
  - "config/**/*.yaml"
  - "evals/**/*.jsonl"
---

# Regras para contratos e datasets

- Preserve compatibilidade retroativa ou incremente a versão.
- Não remova campos obrigatórios sem ADR.
- Valide JSON e JSONL após cada alteração.
- Casos de avaliação devem possuir resultado esperado e rationale curto.
- Não inclua secrets, PII real ou traces não sanitizados.
- Rubricas devem totalizar peso 1.0.
