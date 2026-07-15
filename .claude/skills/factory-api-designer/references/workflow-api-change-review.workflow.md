# Workflow — API Change Review

## Quando usar

- Alteração em contrato existente.
- Novo endpoint em API pública.
- Mudança em schema, enum, erro, auth ou versionamento.

## Processo

1. Identificar contrato anterior e novo.
2. Classificar mudanças.
3. Rodar lint e breaking change detection.
4. Avaliar consumidores impactados.
5. Revisar segurança.
6. Atualizar changelog e docs.
7. Definir migração/depreciação se necessário.
8. Aprovar ou bloquear.

## Saída

```markdown
## API Change Review
Status:
Breaking changes:
Risky changes:
Safe changes:
Required actions:
Migration/deprecation:
```
