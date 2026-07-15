# Arquitetura de Dados — 

> Gerado pelo agente **06 Data Architect**, fundamentado na base de conhecimento de
> dados/IA (RAG) — DDIA, DAMA DMBOK, Data Mesh, Lakehouse, RAG, NIST AI RMF.

## 1. Contexto de negócio
quero criar um avaliador de competitividade de um curriculo frente a vaga e a potenciais candidatos

CareerMatch AI
Plataforma de Inteligência Artificial para Maximizar Empregabilidade e Aprovação em ATS
Executive Summary
Problema
Mais de 7% da população mundial encontra-se desempregada, representando aproximadamente 230 milhões de pessoas. Paralelamente, milhões de profissionais qualificados deixam de participar de processos seletivos simplesmente porque seus currículos não são interpretados corretamente pelos sistemas ATS (Applicant Tracking Systems).
Hoje, a maior parte das grandes empresas

## 2. Fontes de dados
- **Internas:** seed sintético da fábrica
- **Externas:** 
- **Não estruturadas:** projects/prj-d344a4c23e/input/interface/Fluxo de navegação V2.png

## 3. Fluxo de dados (ETL/ELT)
coleta → extração → limpeza → validação (qualidade) → chunking → embeddings → carga

## 4. Camadas (medallion)
bronze (bruto) · silver (limpo/conformado) · gold (consumo)

## 5. Modelagem
- **Transacional:** 3FN (ER)
- **Analítico:** star schema (dimensional)
- **Entidades:** aluno, curso, matricula, avaliacao

## 6. Disponibilização
híbrido (Postgres local + lakehouse/table format em nuvem)

## 6.1 Seed de dados (bootstrap da aplicação)
- **Synthetic:** `True`
- **Motivo:** fontes reais não informadas — seed sintético gerado para bootstrap
- **Registros:** 32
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
- **aluno** — dono: domínio, SLA: frescor D+1
- **curso** — dono: domínio, SLA: frescor D+1
- **matricula** — dono: domínio, SLA: frescor D+1
- **avaliacao** — dono: domínio, SLA: frescor D+1

## 10. Decisões de arquitetura (ADRs)
### ADR-D01 — Modelagem híbrida (3FN transacional + star schema analítico) com lakehouse e RAG (aceito)
- **Contexto:** Necessidade de OLTP consistente e analítico performático; mais RAG sobre conhecimento não estruturado.
- **Decisão:** Postgres (3FN) para transacional; camadas medallion e star schema para analítico; ChromaDB para busca vetorial (RAG). Seed sintético quando não houver fontes reais.
- **Consequências:** Clareza de contratos e governança; custo de manter dois modelos, mitigado por pipelines de qualidade e linhagem. App sobe navegável mesmo sem dataset do cliente.

## 11. Frameworks aplicados
Chroma, DAMA DMBOK, Data Contracts, Delta, Dimensional Modeling, Lakehouse, MLOps, Metadata & Lineage, NIST AI RMF, OpenMetadata, RAG

## 12. Referências (RAG — base de conhecimento de dados/IA)
- DAMA-DMBOK (DAMA International) — DAMA DMBOK, p. 1 · https://dama.org/learning-resources/dama-data-management-body-of-knowledge-dmbok/
- Contratos de dados (data as a product) (comunidade) — Data Contracts, p. 1 · https://martinfowler.com/articles/data-mesh-principles.html
- docs
- Modelagem: Kimball (dimensional) e Inmon (3NF) (Kimball / Inmon) — Dimensional Modeling, p. 1 · https://www.kimballgroup.com
- (fonte)
- specs
- Catálogo e linhagem: DataHub, OpenMetadata, OpenLineage (DataHub / OpenMetadata / OpenLineage) — Metadata & Lineage, p. 1 · https://github.com/OpenLineage/openlineage/
- Delta Lake (Delta Lake (Linux Foundation)) — Delta, Fonte recomendada (referência) · https://github.com/delta-io/delta/
- Data Lakehouse (Databricks) — Lakehouse, p. 1 · https://www.databricks.com/product/data-lakehouse
- Retrieval-Augmented Generation (RAG) (Gao et al.) — RAG, p. 1 · https://arxiv.org/abs/2309.15217
- OpenMetadata (OpenMetadata) — OpenMetadata, Fonte recomendada (referência) · https://github.com/open-metadata/openmetadata/
- Chroma (vector DB) (Chroma) — Chroma, Fonte recomendada (referência) · https://github.com/chroma-core/chroma
- MLOps e LLMOps (Google / comunidade) — MLOps, p. 1 · https://github.com/DataTalksClub/machine-learning-zoomcamp/
- NIST AI Risk Management Framework (AI 100-1) (NIST) — NIST AI RMF, p. 1 · https://nvlpubs.nist.gov/nistpubs/ai/nist.ai.100-1.pdf
