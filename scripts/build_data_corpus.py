#!/usr/bin/env python3
"""Gera o **corpus de conhecimento de dados/IA** do Data Architect (agente 06).

Emite dois arquivos em `data/knowledge/data/`:

  1. `sources_manifest.jsonl` — catálogo de TODAS as fontes de referência (data engineering,
     lakehouse/table formats, qualidade e governança, data mesh, dados intensivos, modelagem,
     ML, RAG/vector DBs, IA responsável) com metadados de governança e **política de ingestão**.

  2. `frameworks_corpus.jsonl` — resumos curados, **autorais e livres de cópia protegida**,
     de cada framework/padrão, com citação da fonte (conhecimento offline).

Rode `scripts/seed_data_knowledge.py` em seguida para ingerir tudo no ChromaDB.
"""

from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "data" / "knowledge" / "data"

# --------------------------------------------------------------------------- #
# Manifesto de fontes                                                         #
#   type: pdf | web | repo | ref | corpus                                     #
#   ingestion: full_text (chunk no Chroma) | reference_only (só citação)      #
# --------------------------------------------------------------------------- #
MANIFEST: list[dict] = [
    # ---- Fundamentos de dados e governança ----
    {"id": "kleppmann-ddia", "source_title": "Designing Data-Intensive Applications (DDIA)",
     "owner": "Martin Kleppmann", "framework": "DDIA", "domain": "data-foundations",
     "url": "https://martin.kleppmann.com",
     "type": "web", "ingestion": "reference_only", "license": "O'Reilly (proprietary)",
     "classification": "public", "topics": ["replication", "partitioning", "consistency",
      "batch", "stream", "storage-engines"]},
    {"id": "dama-dmbok", "source_title": "DAMA-DMBOK (Data Management Body of Knowledge)",
     "owner": "DAMA International", "framework": "DAMA DMBOK", "domain": "data-governance",
     "url": "https://dama.org/learning-resources/dama-data-management-body-of-knowledge-dmbok/",
     "type": "ref", "ingestion": "reference_only", "license": "DAMA (proprietary)",
     "classification": "public", "topics": ["governance", "data-quality", "metadata",
      "master-data", "modeling", "security"]},
    {"id": "data-mesh-principles", "source_title": "Data Mesh Principles and Logical Architecture",
     "owner": "Zhamak Dehghani / Martin Fowler", "framework": "Data Mesh", "domain": "data-architecture",
     "url": "https://martinfowler.com/articles/data-mesh-principles.html",
     "type": "web", "ingestion": "reference_only", "license": "martinfowler.com (proprietary)",
     "classification": "public", "topics": ["domain-ownership", "data-as-product",
      "self-serve-platform", "federated-governance"]},
    {"id": "databricks-lakehouse", "source_title": "Data Lakehouse (Databricks)",
     "owner": "Databricks", "framework": "Lakehouse", "domain": "data-platform",
     "url": "https://www.databricks.com/product/data-lakehouse",
     "type": "web", "ingestion": "reference_only", "license": "Databricks (proprietary)",
     "classification": "public", "topics": ["lakehouse", "delta", "acid", "medallion"]},

    # ---- PDFs (ingestão full_text — fontes públicas/abertas) ----
    {"id": "nist-ai-100-1", "source_title": "NIST AI Risk Management Framework (AI 100-1)",
     "owner": "NIST (U.S. Dept. of Commerce)", "framework": "NIST AI RMF", "domain": "responsible-ai",
     "url": "https://nvlpubs.nist.gov/nistpubs/ai/nist.ai.100-1.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "U.S. Government work (public domain)",
     "classification": "public", "topics": ["govern", "map", "measure", "manage",
      "trustworthy-ai", "bias"]},
    {"id": "rag-survey-2309", "source_title": "Retrieval-Augmented Generation for LLMs: A Survey",
     "owner": "Gao et al. (arXiv:2309.15217)", "framework": "RAG", "domain": "genai",
     "url": "https://arxiv.org/pdf/2309.15217",
     "type": "pdf", "ingestion": "full_text", "license": "arXiv (open access)",
     "classification": "public", "topics": ["naive-rag", "advanced-rag", "modular-rag",
      "retrieval", "chunking", "evaluation"]},

    # ---- IA responsável / standards ----
    {"id": "ms-responsible-ai", "source_title": "Microsoft Responsible AI Standard (General Requirements)",
     "owner": "Microsoft", "framework": "MS Responsible AI", "domain": "responsible-ai",
     "url": "https://cdn-dynmedia-1.microsoft.com/is/content/microsoftcorp/microsoft/final/en-us/microsoft-brand/documents/Microsoft-Responsible-AI-Standard-General-Requirements.pdf",
     "type": "pdf", "ingestion": "reference_only", "license": "Microsoft (freely published)",
     "classification": "public", "topics": ["accountability", "transparency", "fairness",
      "reliability-safety", "privacy-security", "inclusiveness"]},
    {"id": "aws-analytics-lens", "source_title": "AWS Well-Architected — Analytics Lens",
     "owner": "Amazon Web Services", "framework": "AWS WAF Analytics Lens", "domain": "data-platform",
     "url": "https://docs.aws.amazon.com/pdfs/wellarchitected/latest/analytics-lens/analytics-lens.pdf",
     "type": "pdf", "ingestion": "reference_only", "license": "AWS docs (proprietary)",
     "classification": "public", "topics": ["analytics", "data-lake", "streaming", "governance"]},

    # ---- ML / estatística (fundamentos) ----
    {"id": "islr", "source_title": "An Introduction to Statistical Learning (ISLR)",
     "owner": "James, Witten, Hastie, Tibshirani", "framework": "ISLR", "domain": "ml",
     "url": "https://www.statlearning.com",
     "type": "web", "ingestion": "reference_only", "license": "Springer (free PDF, personal use)",
     "classification": "public", "topics": ["supervised-learning", "regression",
      "classification", "resampling", "bias-variance"]},
    {"id": "esl", "source_title": "The Elements of Statistical Learning (ESL)",
     "owner": "Hastie, Tibshirani, Friedman", "framework": "ESL", "domain": "ml",
     "url": "https://hastie.su.domains/ElemStatLearn/",
     "type": "web", "ingestion": "reference_only", "license": "Springer (free PDF)",
     "classification": "public", "topics": ["statistical-learning", "trees", "boosting", "svm"]},
    {"id": "mml-book", "source_title": "Mathematics for Machine Learning (MML)",
     "owner": "Deisenroth, Faisal, Ong", "framework": "MML", "domain": "ml",
     "url": "https://mml-book.github.io/book/mml-book.pdf",
     "type": "pdf", "ingestion": "reference_only", "license": "Cambridge (free PDF, personal use)",
     "classification": "public", "topics": ["linear-algebra", "probability", "optimization"]},
    {"id": "cs229-notes", "source_title": "Stanford CS229 Main Notes (Machine Learning)",
     "owner": "Stanford / Andrew Ng", "framework": "CS229", "domain": "ml",
     "url": "https://cs229.stanford.edu/main_notes.pdf",
     "type": "pdf", "ingestion": "reference_only", "license": "Stanford (educational)",
     "classification": "public", "topics": ["supervised", "unsupervised", "learning-theory"]},
    {"id": "fastai-course", "source_title": "Practical Deep Learning for Coders (fast.ai)",
     "owner": "fast.ai", "framework": "fast.ai", "domain": "ml",
     "url": "https://course.fast.ai/",
     "type": "web", "ingestion": "reference_only", "license": "fast.ai (free course)",
     "classification": "public", "topics": ["deep-learning", "transfer-learning", "practical"]},

    # ---- Data engineering (cursos e listas) ----
    {"id": "de-zoomcamp", "source_title": "Data Engineering Zoomcamp",
     "owner": "DataTalksClub", "framework": "Data Engineering", "domain": "data-engineering",
     "url": "https://github.com/DataTalksClub/data-engineering-zoomcamp/",
     "type": "repo", "ingestion": "reference_only", "license": "free course",
     "classification": "public", "topics": ["ingestion", "warehouse", "dbt", "spark", "kafka"]},
    {"id": "ml-zoomcamp", "source_title": "Machine Learning Zoomcamp",
     "owner": "DataTalksClub", "framework": "ML Engineering", "domain": "ml",
     "url": "https://github.com/DataTalksClub/machine-learning-zoomcamp/",
     "type": "repo", "ingestion": "reference_only", "license": "free course",
     "classification": "public", "topics": ["ml", "deployment", "serverless", "kubernetes"]},
    {"id": "awesome-data-engineering", "source_title": "Awesome Data Engineering",
     "owner": "Igor Barinov", "framework": "Data Engineering", "domain": "data-engineering",
     "url": "https://github.com/igorbarinov/awesome-data-engineering/",
     "type": "repo", "ingestion": "reference_only", "license": "list",
     "classification": "public", "topics": ["tools", "databases", "streaming", "etl"]},
    {"id": "awesome-oss-data-engineering", "source_title": "Awesome Open Source Data Engineering",
     "owner": "pracdata", "framework": "Data Engineering", "domain": "data-engineering",
     "url": "https://github.com/pracdata/awesome-open-source-data-engineering/",
     "type": "repo", "ingestion": "reference_only", "license": "list",
     "classification": "public", "topics": ["open-source", "stack", "landscape"]},

    # ---- Compute e orquestração ----
    {"id": "apache-spark", "source_title": "Apache Spark",
     "owner": "Apache", "framework": "Spark", "domain": "data-engineering",
     "url": "https://github.com/apache/spark/",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["distributed-compute", "sql", "streaming", "mllib"]},
    {"id": "dbt-core", "source_title": "dbt (data build tool)",
     "owner": "dbt Labs", "framework": "dbt", "domain": "data-engineering",
     "url": "https://github.com/dbt-labs/dbt-core/",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["elt", "transformations", "tests", "lineage"]},
    {"id": "apache-airflow", "source_title": "Apache Airflow",
     "owner": "Apache", "framework": "Airflow", "domain": "data-engineering",
     "url": "https://github.com/apache/airflow/",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["orchestration", "dag", "scheduling", "operators"]},
    {"id": "argo-workflows", "source_title": "Argo Workflows",
     "owner": "Argo Project (CNCF)", "framework": "Argo", "domain": "data-engineering",
     "url": "https://github.com/argoproj/argo-workflows/",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["kubernetes-native", "pipelines", "dag", "ci"]},

    # ---- Table formats / lakehouse / versionamento de dados ----
    {"id": "apache-iceberg", "source_title": "Apache Iceberg",
     "owner": "Apache", "framework": "Iceberg", "domain": "data-platform",
     "url": "https://github.com/apache/iceberg/",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["table-format", "acid", "time-travel",
      "schema-evolution", "hidden-partitioning"]},
    {"id": "delta-io", "source_title": "Delta Lake",
     "owner": "Delta Lake (Linux Foundation)", "framework": "Delta", "domain": "data-platform",
     "url": "https://github.com/delta-io/delta/",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["table-format", "acid", "transaction-log", "z-order"]},
    {"id": "apache-hudi", "source_title": "Apache Hudi",
     "owner": "Apache", "framework": "Hudi", "domain": "data-platform",
     "url": "https://github.com/apache/hudi/",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["table-format", "upserts", "cdc", "incremental"]},
    {"id": "lakefs", "source_title": "lakeFS (data version control)",
     "owner": "Treeverse", "framework": "lakeFS", "domain": "data-platform",
     "url": "https://github.com/treeverse/lakeFS/",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["git-for-data", "branching", "reproducibility"]},

    # ---- Qualidade, catálogo, linhagem, metadados ----
    {"id": "great-expectations", "source_title": "Great Expectations (data quality)",
     "owner": "Great Expectations", "framework": "Great Expectations", "domain": "data-quality",
     "url": "https://github.com/fivetran/great_expectations/",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["expectations", "validation", "data-docs", "profiling"]},
    {"id": "datahub", "source_title": "DataHub (metadata platform)",
     "owner": "DataHub Project", "framework": "DataHub", "domain": "data-governance",
     "url": "https://github.com/datahub-project/datahub/",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["catalog", "lineage", "discovery", "governance"]},
    {"id": "openmetadata", "source_title": "OpenMetadata",
     "owner": "OpenMetadata", "framework": "OpenMetadata", "domain": "data-governance",
     "url": "https://github.com/open-metadata/openmetadata/",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["metadata", "catalog", "quality", "lineage"]},
    {"id": "openlineage", "source_title": "OpenLineage",
     "owner": "OpenLineage (LF AI & Data)", "framework": "OpenLineage", "domain": "data-governance",
     "url": "https://github.com/OpenLineage/openlineage/",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["lineage", "standard", "run-events", "facets"]},

    # ---- RAG / vector DBs / frameworks de IA ----
    {"id": "langgraph", "source_title": "LangGraph",
     "owner": "LangChain", "framework": "LangGraph", "domain": "genai",
     "url": "https://github.com/langchain-ai/langgraph/",
     "type": "repo", "ingestion": "reference_only", "license": "MIT",
     "classification": "public", "topics": ["agents", "state-graph", "orchestration"]},
    {"id": "llama-index", "source_title": "LlamaIndex",
     "owner": "LlamaIndex", "framework": "LlamaIndex", "domain": "genai",
     "url": "https://github.com/run-llama/llama_index/",
     "type": "repo", "ingestion": "reference_only", "license": "MIT",
     "classification": "public", "topics": ["rag", "indexing", "retrievers", "connectors"]},
    {"id": "haystack", "source_title": "Haystack",
     "owner": "deepset", "framework": "Haystack", "domain": "genai",
     "url": "https://github.com/deepset-ai/haystack/",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["rag", "pipelines", "retrieval", "qa"]},
    {"id": "chroma", "source_title": "Chroma (vector DB)",
     "owner": "Chroma", "framework": "Chroma", "domain": "vector-db",
     "url": "https://github.com/chroma-core/chroma",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["embeddings", "collections", "ann", "metadata-filter"]},
    {"id": "qdrant", "source_title": "Qdrant (vector DB)",
     "owner": "Qdrant", "framework": "Qdrant", "domain": "vector-db",
     "url": "https://github.com/qdrant/qdrant",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["hnsw", "payload-filter", "quantization", "rust"]},
    {"id": "milvus", "source_title": "Milvus (vector DB)",
     "owner": "Milvus (LF AI & Data)", "framework": "Milvus", "domain": "vector-db",
     "url": "https://github.com/milvus-io/milvus",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["ann", "ivf", "hnsw", "distributed", "scale"]},

    # ---- Plataforma / edge ----
    {"id": "kubernetes", "source_title": "Kubernetes",
     "owner": "CNCF", "framework": "Kubernetes", "domain": "platform",
     "url": "https://kubernetes.io/",
     "type": "web", "ingestion": "reference_only", "license": "Apache-2.0 / CC BY",
     "classification": "public", "topics": ["orchestration", "operators", "scaling", "stateful"]},
    {"id": "google-litert", "source_title": "Google LiteRT (on-device inference)",
     "owner": "Google", "framework": "LiteRT", "domain": "edge-ml",
     "url": "https://developers.google.com/edge/litert",
     "type": "web", "ingestion": "reference_only", "license": "Google docs (proprietary)",
     "classification": "public", "topics": ["edge", "on-device", "tflite", "quantization"]},
]


# --------------------------------------------------------------------------- #
# Corpus curado (resumos autorais — conhecimento offline)                     #
# --------------------------------------------------------------------------- #
def _c(cid, title, owner, url, framework, domain, section, text, topics):
    return {"id": f"corpus::{cid}", "source_title": title, "owner": owner, "url": url,
            "framework": framework, "domain": domain, "type": "corpus",
            "ingestion": "full_text", "classification": "public",
            "license": "resumo autoral (paráfrase), fonte citada",
            "metadata": {"section": section, "topics": topics}, "text": text}


CORPUS: list[dict] = [
    _c("ddia", "Designing Data-Intensive Applications", "Martin Kleppmann",
       "https://martin.kleppmann.com", "DDIA", "data-foundations", "Fundamentos",
       "DDIA organiza sistemas de dados em torno de três metas: confiabilidade (tolerar falhas "
       "de hardware, software e humanas), escalabilidade (lidar com crescimento de carga via "
       "métricas de throughput e latência de cauda) e manutenibilidade (operabilidade, "
       "simplicidade e evolutividade). Aborda modelos de dados (relacional, documento, grafo), "
       "motores de armazenamento (LSM-tree vs B-tree), replicação (líder-único, multi-líder, "
       "sem-líder), particionamento (por range e por hash), transações e isolamento, e o "
       "espectro batch vs stream. Use como base para decidir consistência, latência e "
       "topologia de dados conforme os requisitos.",
       ["reliability", "scalability", "replication", "partitioning", "consistency"]),
    _c("dama-dmbok", "DAMA-DMBOK", "DAMA International",
       "https://dama.org/learning-resources/dama-data-management-body-of-knowledge-dmbok/",
       "DAMA DMBOK", "data-governance", "Áreas de conhecimento",
       "O DAMA-DMBOK descreve a gestão de dados em áreas de conhecimento ao redor da Governança "
       "de Dados (o eixo central): Arquitetura de Dados, Modelagem e Design, Armazenamento e "
       "Operações, Segurança de Dados, Integração e Interoperabilidade, Documentos e Conteúdo, "
       "Dados Mestres e de Referência, Data Warehousing e BI, Metadados e Qualidade de Dados. "
       "Fornece papéis, políticas, processos e métricas para tratar dados como ativo. Use-o "
       "para estruturar o modelo operacional de governança (ownership, stewardship, políticas).",
       ["governance", "quality", "metadata", "master-data", "security"]),
    _c("data-mesh", "Data Mesh Principles", "Zhamak Dehghani / Martin Fowler",
       "https://martinfowler.com/articles/data-mesh-principles.html",
       "Data Mesh", "data-architecture", "Quatro princípios",
       "Data Mesh descentraliza a propriedade analítica em quatro princípios: (1) propriedade "
       "orientada a domínio — times de domínio são donos dos seus dados; (2) dados como produto "
       "— datasets têm dono, SLAs, documentação e descoberta, tratados como produto para "
       "consumidores; (3) plataforma de dados self-serve — infraestrutura que reduz o atrito de "
       "publicar/consumir dados; (4) governança computacional federada — políticas globais "
       "(qualidade, segurança, interoperabilidade) automatizadas na plataforma. Indicado quando "
       "há muitos domínios e o data lake/warehouse central vira gargalo organizacional.",
       ["domain-ownership", "data-as-product", "self-serve", "federated-governance"]),
    _c("lakehouse", "Data Lakehouse", "Databricks",
       "https://www.databricks.com/product/data-lakehouse", "Lakehouse", "data-platform",
       "Arquitetura",
       "O Lakehouse unifica data lake (armazenamento barato de arquivos, dados brutos, ML) e "
       "data warehouse (SQL, ACID, BI) usando formatos de tabela transacionais (Delta, Iceberg, "
       "Hudi) sobre object storage. Habilita transações ACID, schema enforcement/evolution, "
       "time travel e governança direto no lake, evitando cópias entre sistemas. Costuma ser "
       "organizado em camadas medallion: bronze (bruto), silver (limpo/conformado) e gold "
       "(agregado/consumo). Escolha quando quiser um só plano de dados para BI e ML.",
       ["lakehouse", "acid", "medallion", "table-formats"]),
    _c("table-formats", "Formatos de tabela: Iceberg, Delta, Hudi", "Apache / Delta / Databricks",
       "https://github.com/apache/iceberg/", "Table Formats", "data-platform",
       "ACID sobre object storage",
       "Formatos de tabela abertos trazem ACID, versionamento e evolução de schema a arquivos "
       "colunares (Parquet/ORC) em object storage. Apache Iceberg: metadados em árvore, hidden "
       "partitioning, evolução de partição e schema, time travel; agnóstico de engine. Delta "
       "Lake: transaction log (_delta_log), OPTIMIZE/Z-ORDER, forte no ecossistema Spark/"
       "Databricks. Apache Hudi: otimizado para upserts e CDC incremental (copy-on-write vs "
       "merge-on-read). Critérios de escolha: engines suportadas, padrão de escrita "
       "(append vs upsert), maturidade do catálogo e interoperabilidade.",
       ["iceberg", "delta", "hudi", "time-travel", "schema-evolution"]),
    _c("orchestration", "Orquestração: Airflow, dbt, Argo, Spark", "Apache / dbt Labs / Argo",
       "https://github.com/apache/airflow/", "Orchestration", "data-engineering",
       "Pipelines",
       "Pilha típica de pipelines: Airflow orquestra DAGs de tarefas com scheduling, retries e "
       "backfill (bom para ELT/ETL heterogêneos); Argo Workflows é orquestração nativa de "
       "Kubernetes (containers como passos, ideal para ML/CI); dbt faz a camada de transformação "
       "no warehouse (SQL versionado, testes, docs e lineage — o T do ELT); Apache Spark é o "
       "motor de processamento distribuído para batch e streaming em grande volume. Prefira "
       "ELT (carregar cru e transformar no destino) quando o warehouse/lakehouse escala bem.",
       ["airflow", "dbt", "argo", "spark", "elt"]),
    _c("data-quality", "Qualidade de dados: Great Expectations", "Great Expectations",
       "https://github.com/fivetran/great_expectations/", "Great Expectations", "data-quality",
       "Validação",
       "Great Expectations valida dados declarando 'expectations' (ex.: coluna não-nula, valores "
       "em conjunto, unicidade, ranges, distribuição) executadas em checkpoints ao longo do "
       "pipeline, gerando Data Docs e falhando cedo quando os dados divergem do contrato. "
       "Dimensões de qualidade a cobrir: completude, unicidade, validade, consistência, "
       "atualidade e acurácia. Integre a validação como gate no pipeline (pré e pós-transformação) "
       "e conecte os resultados à observabilidade de dados.",
       ["expectations", "validation", "completeness", "freshness"]),
    _c("catalog-lineage", "Catálogo e linhagem: DataHub, OpenMetadata, OpenLineage",
       "DataHub / OpenMetadata / OpenLineage", "https://github.com/OpenLineage/openlineage/",
       "Metadata & Lineage", "data-governance", "Metadados",
       "Descoberta e confiança em dados exigem metadados ativos. DataHub e OpenMetadata são "
       "plataformas de catálogo (busca, glossário de negócio, classificação/PII, linhagem, "
       "qualidade, ownership). OpenLineage é um padrão aberto para emitir eventos de linhagem "
       "(run/job/dataset com facets) a partir de Airflow, Spark, dbt etc., alimentando esses "
       "catálogos. Defina uma estratégia de metadados: fonte da verdade, linhagem coluna a "
       "coluna quando possível, e classificação de dados sensíveis para governança e auditoria.",
       ["catalog", "lineage", "pii", "glossary", "ownership"]),
    _c("dimensional-modeling", "Modelagem: Kimball (dimensional) e Inmon (3NF)",
       "Kimball / Inmon", "https://www.kimballgroup.com", "Dimensional Modeling", "data-modeling",
       "ER e dimensional",
       "Para OLTP, normalize (3FN) para integridade e escrita eficiente. Para analítico, o "
       "modelo dimensional de Kimball (star schema) organiza tabelas-fato (métricas, grão bem "
       "definido) e dimensões (contexto descritivo), com tratamento de mudanças via Slowly "
       "Changing Dimensions (SCD tipos 1/2/3). Inmon propõe um EDW corporativo em 3FN como fonte "
       "única, alimentando data marts dimensionais. Defina o grão do fato primeiro; conformе "
       "dimensões entre processos (conformed dimensions) para integração.",
       ["star-schema", "fact", "dimension", "scd", "3nf", "grain"]),
    _c("streaming-cdc", "Streaming e CDC", "Apache Kafka / Debezium",
       "https://kafka.apache.org", "Streaming", "data-engineering", "Tempo real",
       "Para dados em movimento, arquiteturas orientadas a eventos usam um log distribuído "
       "(Kafka) como espinha dorsal: produtores/consumidores desacoplados, retenção, "
       "particionamento e ordenação por chave. Change Data Capture (CDC) captura mudanças do "
       "banco transacional (via log/WAL) e as publica como eventos, mantendo o analítico "
       "próximo do tempo real sem batch pesado. Trate idempotência, exactly/at-least-once, "
       "schema registry e evolução de schema, e janelas/estado no processamento de stream.",
       ["kafka", "cdc", "event-driven", "idempotency", "schema-registry"]),
    _c("vector-dbs", "Vector DBs: Chroma, Qdrant, Milvus", "Chroma / Qdrant / Milvus",
       "https://github.com/chroma-core/chroma", "Vector DBs", "vector-db", "Busca vetorial",
       "Bancos vetoriais indexam embeddings para busca por similaridade (ANN). Chroma: leve, "
       "embutível, ótimo para protótipos e RAG local (usado nesta fábrica). Qdrant: em Rust, "
       "forte em filtros por payload e quantização. Milvus: escala distribuída para bilhões de "
       "vetores. Índices comuns: HNSW (grafo, baixa latência) e IVF (clusters). Decisões-chave: "
       "modelo de embedding e dimensão, métrica (cosseno/L2/dot), filtragem por metadados, "
       "estratégia de atualização/deleção e avaliação de recuperação (recall@k, MRR).",
       ["ann", "hnsw", "ivf", "embeddings", "metadata-filter"]),
    _c("rag", "Retrieval-Augmented Generation (RAG)", "Gao et al.",
       "https://arxiv.org/abs/2309.15217", "RAG", "genai", "Padrões de RAG",
       "RAG combina recuperação de contexto (de uma base vetorial/documental) com geração por "
       "LLM para respostas fundamentadas e citáveis. Evolui de Naive RAG (indexar → recuperar → "
       "gerar) para Advanced RAG (pré-recuperação: chunking melhor, metadados, query rewriting/"
       "expansion; pós-recuperação: re-ranking, compressão de contexto) e Modular RAG "
       "(roteamento, memória, busca híbrida densa+esparsa). Pilares de engenharia: estratégia de "
       "chunking, escolha do embedding, filtros de metadados, e avaliação (fidelidade, "
       "relevância do contexto, groundedness). Sempre cite as fontes recuperadas.",
       ["naive-rag", "advanced-rag", "reranking", "chunking", "evaluation"]),
    _c("mlops-llmops", "MLOps e LLMOps", "Google / comunidade",
       "https://github.com/DataTalksClub/machine-learning-zoomcamp/", "MLOps", "ml", "Ciclo de vida",
       "MLOps industrializa o ciclo de ML: versionamento de dados/features/modelos, feature "
       "store, pipelines de treino reprodutíveis, model registry, deploy (online/batch), "
       "monitoramento de drift e qualidade, e retraining (CT). LLMOps adiciona gestão de prompts, "
       "avaliação de saídas (com juízes/rubricas), guardrails, controle de custo/latência de "
       "inferência e observabilidade de traços de agentes. Para RAG, trate o índice vetorial, os "
       "prompts e os datasets de avaliação como artefatos versionados com pipelines próprios.",
       ["feature-store", "model-registry", "drift", "ct", "llmops", "eval"]),
    _c("nist-ai-rmf", "NIST AI Risk Management Framework (AI 100-1)", "NIST",
       "https://nvlpubs.nist.gov/nistpubs/ai/nist.ai.100-1.pdf", "NIST AI RMF", "responsible-ai",
       "Quatro funções",
       "O NIST AI RMF (AI 100-1) gere risco de IA em quatro funções: GOVERN (cultura, papéis, "
       "políticas transversais), MAP (contexto, uso pretendido, riscos), MEASURE (avaliar/"
       "monitorar com métricas) e MANAGE (priorizar, tratar, responder). Características de IA "
       "confiável: válida e confiável, segura, protegida e resiliente, transparente e "
       "explicável, com privacidade preservada, justa (viés gerenciado) e responsável. Aplique "
       "a pipelines de dados/ML e a soluções com RAG e agentes desta fábrica.",
       ["govern", "map", "measure", "manage", "bias", "trustworthy-ai"]),
    _c("responsible-ai-ms", "Microsoft Responsible AI Standard", "Microsoft",
       "https://www.microsoft.com/ai/responsible-ai", "MS Responsible AI", "responsible-ai",
       "Princípios",
       "O padrão de IA Responsável da Microsoft operacionaliza seis princípios: "
       "responsabilização (accountability), transparência, justiça (fairness), "
       "confiabilidade e segurança, privacidade e segurança, e inclusão. Traduz-os em "
       "requisitos: avaliação de impacto, supervisão humana significativa, gestão de dados e "
       "documentação (transparência), testes de fairness e confiabilidade, e controles de "
       "privacidade/segurança. Use como checklist de governança de IA junto ao NIST AI RMF.",
       ["accountability", "fairness", "transparency", "privacy", "human-oversight"]),
    _c("data-contracts", "Contratos de dados (data as a product)", "comunidade",
       "https://martinfowler.com/articles/data-mesh-principles.html", "Data Contracts",
       "data-architecture", "Interface de dados",
       "Um contrato de dados formaliza a interface entre produtor e consumidores: schema "
       "(campos, tipos, semântica), garantias de qualidade e SLAs (frescor, completude), "
       "política de versionamento/compatibilidade, classificação/PII e dono. Evita quebras "
       "silenciosas em pipelines a jusante e habilita governança federada. Materialize contratos "
       "como artefatos versionados (YAML/JSON), valide-os em CI e nos checkpoints de qualidade.",
       ["schema", "sla", "versioning", "ownership", "pii"]),
    _c("edge-ml", "Edge ML e LiteRT", "Google",
       "https://developers.google.com/edge/litert", "LiteRT", "edge-ml", "Inferência local",
       "Para inferência no dispositivo/edge, runtimes leves (LiteRT, antigo TensorFlow Lite) "
       "executam modelos quantizados com baixa latência e sem depender da rede, preservando "
       "privacidade. Padrões: modelo pequeno local + fallback para modelo maior na nuvem, "
       "quantização (int8), cache semântico local e política de retenção de dados. Relevante "
       "quando há restrição de conectividade, latência crítica ou dados sensíveis que não podem "
       "sair do dispositivo.",
       ["edge", "quantization", "on-device", "privacy", "fallback"]),
]


def _write_jsonl(path: Path, rows: list[dict]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", encoding="utf-8") as fh:
        for row in rows:
            fh.write(json.dumps(row, ensure_ascii=False) + "\n")


def main() -> None:
    _write_jsonl(OUT / "sources_manifest.jsonl", MANIFEST)
    _write_jsonl(OUT / "frameworks_corpus.jsonl", CORPUS)
    print(f"manifesto:  {len(MANIFEST):>2} fontes  → {OUT / 'sources_manifest.jsonl'}")
    print(f"corpus:     {len(CORPUS):>2} resumos → {OUT / 'frameworks_corpus.jsonl'}")
    pdfs = [m for m in MANIFEST if m["type"] == "pdf" and m["ingestion"] == "full_text"]
    print(f"PDFs full_text (ingestão real): {', '.join(m['id'] for m in pdfs)}")


if __name__ == "__main__":
    main()
