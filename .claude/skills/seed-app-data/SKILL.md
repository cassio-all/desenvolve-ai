---
name: seed-app-data
description: Gera e aplica seed de dados (sintético se não houver fontes reais) para a aplicação gerada funcionar. Produz schema.sql, seed.sql, seed.json. Use na fase de dados/engenharia (agentes 06 e 09).
---

# seed-app-data

Garante que **toda aplicação gerada pela fábrica suba com dados utilizáveis**.

## Quando usar
- Após o Data Architect (06) modelar entidades — ou junto com o Back-end (09).
- Sempre que a submissão **não trouxer** fontes/datasets reais.

## Procedimento
1. Inferir entidades do `data-architecture` / business case / `data_spec`.
2. Detectar se há fontes reais (`has_real_data_sources`).
3. Se **não** houver fontes reais → gerar dataset **sintético** determinístico (`project_id`).
4. Se houver fontes → gerar seed de **bootstrap** complementar (não bloqueia).
5. Gravar em `app/backend/`:
   - `schema.sql`, `seed.sql`, `seed.json`, `data_catalog.json`
6. Documentar em `app/docs/data-seed.md`.
7. Garantir que o `main.py` do backend carregue `seed.json` no startup.

## Saída
- Dataset navegável via `/v1/<entidade>s` e catálogo em `/v1/seed/catalog`.
- Flag `synthetic: true|false` no catálogo.

## Ferramenta
```bash
python scripts/apply_app_data_seeding.py --project-id <id>
# ou dry-run / verificação da capacidade:
python scripts/apply_app_data_seeding.py --verify
```
