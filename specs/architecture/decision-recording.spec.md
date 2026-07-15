# Spec: Decision Recording

## Objetivo

Toda decisão arquitetural importante deve ser rastreável, revisável e compreensível no futuro.

## Quando registrar

- Afeta custo significativo.
- Afeta segurança ou compliance.
- Afeta dados ou privacidade.
- É difícil de reverter.
- Cria dependência de fornecedor.
- Define padrão que outros times seguirão.
- Afeta operação, escala ou confiabilidade.

## Campos obrigatórios

- ID.
- Título.
- Status.
- Contexto.
- Problema.
- Alternativas.
- Critérios.
- Decisão.
- Consequências.
- Riscos.
- Revisão futura.

## Status válidos

- Proposed.
- Accepted.
- Rejected.
- Superseded.
- Deprecated.

## Exemplo de nome de arquivo

```text
adr/0001-use-postgresql-for-transactional-persistence.md
adr/0002-use-chromadb-for-local-vector-memory.md
adr/0003-use-fastapi-for-python-backend.md
```
