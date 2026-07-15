# Arquitetura de Dados — 

> Gerado pelo agente **06 Data Architect**, fundamentado na base de conhecimento de
> dados/IA (RAG) — DDIA, DAMA DMBOK, Data Mesh, Lakehouse, RAG, NIST AI RMF.

## 1. Contexto de negócio
# Business Case — Business case Talent counselor

## Contexto (a partir do material enviado)

Business case Talent counselor
Business Case Nome sugerido da solução: Talent Counselor
O Talent Counselor é uma aplicação para apoiar profissionais, recrutadores e consultores de carreira na análise de aderência entre currículos e descrições de vagas, transformando dados dispersos de CVs, vagas e competências em recomendações acionáveis de posicionamento profissional.
O problema atual é que a avaliação de compatibilidade entre um candidato e uma vaga costuma ser manual, subjetiva, lenta e difícil de 

## 2. Fontes de dados
- **Internas:** ERP, planilhas
- **Externas:** APIs parceiras
- **Não estruturadas:** projects/prj-66bfcc1600/input/interface/VERUMNEX_CAMP.pptx

## 3. Fluxo de dados (ETL/ELT)
coleta → extração → limpeza → validação (qualidade) → chunking → embeddings → carga

## 4. Camadas (medallion)
bronze (bruto) · silver (limpo/conformado) · gold (consumo)

## 5. Modelagem
- **Transacional:** 3FN (ER)
- **Analítico:** star schema (dimensional)
- **Entidades:** colaborador, solicitacao, aprovacao, anexo

## 6. Disponibilização
híbrido (Postgres local + lakehouse/table format em nuvem)

## 6.1 Seed de dados (bootstrap da aplicação)
- **Synthetic:** `False`
- **Motivo:** fontes reais detectadas — seed de bootstrap complementar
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
- **colaborador** — dono: domínio, SLA: frescor D+1
- **solicitacao** — dono: domínio, SLA: frescor D+1
- **aprovacao** — dono: domínio, SLA: frescor D+1
- **anexo** — dono: domínio, SLA: frescor D+1

## 10. Decisões de arquitetura (ADRs)
### ADR-D01 — Modelagem híbrida (3FN transacional + star schema analítico) com lakehouse e RAG (aceito)
- **Contexto:** Necessidade de OLTP consistente e analítico performático; mais RAG sobre conhecimento não estruturado.
- **Decisão:** Postgres (3FN) para transacional; camadas medallion e star schema para analítico; ChromaDB para busca vetorial (RAG). Seed de bootstrap complementar.
- **Consequências:** Clareza de contratos e governança; custo de manter dois modelos, mitigado por pipelines de qualidade e linhagem. App sobe navegável mesmo sem dataset do cliente.

## 11. Frameworks aplicados
Chroma, DAMA DMBOK, Data Contracts, Delta, Dimensional Modeling, Lakehouse, MLOps, Metadata & Lineage, NIST AI RMF, OpenMetadata, RAG

## 12. Referências (RAG — base de conhecimento de dados/IA)
- Contratos de dados (data as a product) (comunidade) — Data Contracts, p. 1 · https://martinfowler.com/articles/data-mesh-principles.html
- NIST AI Risk Management Framework (AI 100-1) (NIST) — NIST AI RMF, p. 1 · https://nvlpubs.nist.gov/nistpubs/ai/nist.ai.100-1.pdf
- docs
- specs
- Modelagem: Kimball (dimensional) e Inmon (3NF) (Kimball / Inmon) — Dimensional Modeling, p. 1 · https://www.kimballgroup.com
- (fonte)
- DAMA-DMBOK (DAMA International) — DAMA DMBOK, p. 1 · https://dama.org/learning-resources/dama-data-management-body-of-knowledge-dmbok/
- Catálogo e linhagem: DataHub, OpenMetadata, OpenLineage (DataHub / OpenMetadata / OpenLineage) — Metadata & Lineage, p. 1 · https://github.com/OpenLineage/openlineage/
- Delta Lake (Delta Lake (Linux Foundation)) — Delta, Fonte recomendada (referência) · https://github.com/delta-io/delta/
- Data Lakehouse (Databricks) — Lakehouse, p. 1 · https://www.databricks.com/product/data-lakehouse
- Retrieval-Augmented Generation (RAG) (Gao et al.) — RAG, p. 1 · https://arxiv.org/abs/2309.15217
- OpenMetadata (OpenMetadata) — OpenMetadata, Fonte recomendada (referência) · https://github.com/open-metadata/openmetadata/
- Chroma (vector DB) (Chroma) — Chroma, Fonte recomendada (referência) · https://github.com/chroma-core/chroma
- MLOps e LLMOps (Google / comunidade) — MLOps, p. 1 · https://github.com/DataTalksClub/machine-learning-zoomcamp/
