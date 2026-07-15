# API Deprecation Policy

## 1. Objetivo

Garantir evolução de APIs sem quebrar consumidores sem aviso, migração e janela adequada.

## 2. Estados

```text
Active → Deprecated → Sunset → Retired
```

## 3. Regras

- Depreciação deve ter motivo claro.
- Deve existir alternativa documentada.
- Consumidores devem ser notificados.
- Changelog deve ser atualizado.
- Métricas de uso devem ser monitoradas.
- Data de sunset deve ser explícita.

## 4. Headers recomendados

```text
Deprecation: true
Sunset: Wed, 31 Dec 2026 23:59:59 GMT
Link: <https://docs.example.com/migration>; rel="deprecation"
```

## 5. Template de aviso

```markdown
# Deprecation Notice: <API/Endpoint>

## O que será depreciado

## Motivo

## Alternativa recomendada

## Datas importantes

- Deprecation start:
- Sunset:
- Retirement:

## Impacto esperado

## Guia de migração

## Suporte
```
