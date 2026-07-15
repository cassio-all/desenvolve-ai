# Seed de dados da aplicação

> Dados de bootstrap (fontes reais detectadas) gerados pela fábrica para garantir que a app suba funcional.

- **Projeto:** `prj-66bfcc1600`
- **Synthetic:** `False`
- **Motivo:** fontes reais detectadas — seed de bootstrap complementar
- **Entidades:** colaborador, solicitacao, aprovacao, anexo
- **Total de registros:** 32

## Arquivos
- `app/backend/schema.sql` — DDL das tabelas
- `app/backend/seed.sql` — INSERTs
- `app/backend/seed.json` — dataset consumível pela API
- `app/backend/data_catalog.json` — metadados do seed

## Uso
1. Aplicar `schema.sql` no banco da app.
2. Carregar `seed.sql` **ou** deixar o backend carregar `seed.json` no startup.
3. Endpoints de coleção leem o dataset em memória/arquivo quando o DB ainda estiver vazio.
