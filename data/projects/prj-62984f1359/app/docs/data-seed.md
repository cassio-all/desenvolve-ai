# Seed de dados da aplicação

> Dados sintéticos gerados pela fábrica para garantir que a app suba funcional.

- **Projeto:** `prj-62984f1359`
- **Synthetic:** `True`
- **Motivo:** fontes reais não informadas — seed sintético gerado para bootstrap
- **Entidades:** consulta, paciente, medico, horario, especialidade
- **Total de registros:** 40

## Arquivos
- `app/backend/schema.sql` — DDL das tabelas
- `app/backend/seed.sql` — INSERTs
- `app/backend/seed.json` — dataset consumível pela API
- `app/backend/data_catalog.json` — metadados do seed

## Uso
1. Aplicar `schema.sql` no banco da app.
2. Carregar `seed.sql` **ou** deixar o backend carregar `seed.json` no startup.
3. Endpoints de coleção leem o dataset em memória/arquivo quando o DB ainda estiver vazio.
