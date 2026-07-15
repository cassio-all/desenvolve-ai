---
name: Vector DB Ingestion
description: Specify document ingestion and vector database architecture for ChromaDB, Qdrant, Milvus or other vector stores, including parsing, chunking, metadata, embeddings, quality checks and retrieval evaluation.
argument-hint: "[document corpus or RAG use case]"
allowed-tools: Read, Glob, Grep, Bash
---

# Vector DB Ingestion Skill

## Goal

Create an ingestion specification for vector database / RAG workloads.

## Required coverage

- Source inventory.
- File types and parsers.
- OCR strategy when needed.
- Normalization and cleaning.
- Chunking strategy.
- Metadata schema.
- Embedding model and dimensions.
- Collection/index naming.
- Access controls.
- Incremental updates and deletion.
- Versioning.
- Retrieval evaluation.
- Observability.

## Output format

```markdown
# Vector DB Ingestion Specification

## 1. Corpus Scope
## 2. Source and File Inventory
## 3. Parsing Strategy
## 4. Chunking Strategy
## 5. Metadata Schema
## 6. Embedding Strategy
## 7. Vector Store Design
## 8. Ingestion Pipeline
## 9. Quality Checks
## 10. Access, Privacy and Security
## 11. Refresh, Deletion and Versioning
## 12. Retrieval Evaluation
## 13. Acceptance Criteria
## 14. YAML Spec
```

Use `templates/rag-ingestion-spec.template.yaml` when producing YAML.
