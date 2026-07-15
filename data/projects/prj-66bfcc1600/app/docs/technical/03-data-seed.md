# Dados e seed

## 1. Objetivo
Prover dados sintéticos para a aplicação funcionar sem fontes reais.

## 2. Escopo
- Incluído: entidades, seed, catálogo.
- Fora: ETL de produção, governança de dados reais.

## 3. Contexto
Seed sintético gerado pela fábrica (agentes 06/09).

## 4. Requisitos relacionados
- Entidades: colaborador, solicitacao, aprovacao, anexo

## 5. Restrições
- Formato `seed.json` + `schema.sql`; sem PII real.

## 6. Premissas
- Sintético: False

## 7. Arquitetura
- Modelos: {'transacional': '3FN (ER)', 'analítico': 'star schema (dimensional)'}
- Camadas: bronze (bruto), silver (limpo/conformado), gold (consumo)

## 8. Responsabilidades
- Bootstrap de dados para as rotas de coleção do backend.

## 9. Fluxos de execução
- coleta
- extração
- limpeza
- validação (qualidade)
- chunking
- embeddings
- carga

## 10. Interfaces
- `GET /v1/seed/catalog` expõe o catálogo do seed.

## 11. Modelo de dados
- Entidades: colaborador, solicitacao, aprovacao, anexo
- Registros: 32
- DDL em `app/backend/schema.sql`.

## 12. Configuração
- `seed.json`, `seed.sql`, `schema.sql`, `data_catalog.json` em `app/backend/`.

## 13. Segurança
- Dados sintéticos; sem informação sensível real.

## 14. Observabilidade
- Contagem de registros disponível em `/health`.

## 15. Resiliência
- Seed embutido no `main.py` como fallback.

## 16. Desempenho e capacidade
- Volume pequeno (bootstrap).

## 17. Modos de falha
- `seed.json` inválido → usa o seed embutido.

## 18. Deployment
- Arquivos versionados junto do backend; carregados no startup.

## 19. Testes
- Validação de contagem por entidade via `/health`.

## 20. Decisões arquiteturais
- ADR-D01 — Modelagem híbrida (3FN transacional + star schema analítico) com lakehouse e RAG (aceito)

## 21. Limitações conhecidas
- Dados fictícios; não refletem volumetria real.

## 22. Procedimentos de manutenção
- Regerar seed pelo pipeline de dados (agente 06).

## 23. Histórico de alterações
- 2026-07-12 — Documentação gerada automaticamente pela fábrica (agente 12 Reviewer).
