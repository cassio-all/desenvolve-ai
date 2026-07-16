# Arquitetura de Dados — Aplicação

> Gerado pelo agente **06 Data Architect**, fundamentado na base de conhecimento de
> dados/IA (RAG) — DDIA, DAMA DMBOK, Data Mesh, Lakehouse, RAG, NIST AI RMF.

## 1. Contexto de negócio
Agenda de Clínicas médicas. Problema: pacientes ligam para marcar consultas e a recepção não enxerga a agenda dos médicos, gerando filas, faltas e horários ociosos — ineficiência com urgência e impacto na receita. Proposta de valor: paciente agenda, remarca e confirma a consulta online, com agenda sincronizada, diferenciada do telefone. Benefícios: reduzir faltas em 30%, aumentar ocupação e melhorar satisfação. Financeiro: ROI acima de 120%, payback em 6 meses, VPL positivo, TIR, margem, CAPEX, OPEX, TCO e orçamento controlados. Viabilidade: stack web, API REST e dados de agenda e especialidad

## 2. Fontes de dados
- **Internas:** seed sintético da fábrica
- **Externas:** 
- **Não estruturadas:** —

## 3. Fluxo de dados (ETL/ELT)
coleta → extração → limpeza → validação (qualidade) → chunking → embeddings → carga

## 4. Camadas (medallion)
bronze (bruto) · silver (limpo/conformado) · gold (consumo)

## 5. Modelagem
- **Transacional:** 3FN (ER)
- **Analítico:** star schema (dimensional)
- **Entidades:** consulta, paciente, medico, horario, especialidade

## 6. Disponibilização
híbrido (Postgres local + lakehouse/table format em nuvem)

## 6.1 Seed de dados (bootstrap da aplicação)
- **Synthetic:** `True`
- **Motivo:** fontes reais não informadas — seed sintético gerado para bootstrap
- **Registros:** 40
- Arquivos: `app/backend/schema.sql`, `seed.sql`, `seed.json`, `data_catalog.json`

## 7. Governança, segurança e privacidade
- **Ownership:** dono por domínio (data as a product)
- **Qualidade:** completude, unicidade, validade, frescor
- **Linhagem/metadados:** linhagem coluna a coluna + catálogo de metadados
- **Privacidade:** classificação de PII, LGPD, mascaramento e retenção
- **Acesso:** menor privilégio por papel/coleção

## 8. Ciclo de vida de IA (RAG/MLOps)
ingestão → chunking → embeddings → index (vector DB) → retrieval + reranking → avaliação (groundedness) → monitoramento de drift

## 9. Contratos de dados
- **consulta** — dono: domínio, SLA: frescor D+1
- **paciente** — dono: domínio, SLA: frescor D+1
- **medico** — dono: domínio, SLA: frescor D+1
- **horario** — dono: domínio, SLA: frescor D+1
- **especialidade** — dono: domínio, SLA: frescor D+1

## 10. Decisões de arquitetura (ADRs)
### ADR-D01 — Modelagem híbrida (3FN transacional + star schema analítico) com lakehouse e RAG (aceito)
- **Contexto:** Necessidade de OLTP consistente e analítico performático; mais RAG sobre conhecimento não estruturado.
- **Decisão:** Postgres (3FN) para transacional; camadas medallion e star schema para analítico; ChromaDB para busca vetorial (RAG). Seed sintético quando não houver fontes reais.
- **Consequências:** Clareza de contratos e governança; custo de manter dois modelos, mitigado por pipelines de qualidade e linhagem. App sobe navegável mesmo sem dataset do cliente.

## 11. Frameworks aplicados
—

## 12. Referências (RAG — base de conhecimento de dados/IA)
- (fonte)
