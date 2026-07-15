---
name: Data Modeling and Contracts
description: Create conceptual, logical and physical data models, semantic layer definitions and data contracts for analytical, ML, GenAI or operational use cases.
argument-hint: "[domain/entity/use case/source system]"
allowed-tools: Read, Glob, Grep
---

# Data Modeling and Contracts Skill

## Goal

Produce data models and data contracts that can be implemented and governed.

## Process

1. Identify business entities, events and facts.
2. Separate operational model, analytical model and ML/AI consumption model.
3. Define grain, keys, relationships, constraints and slowly changing dimensions.
4. Define contract: schema, freshness, quality, ownership, access, versioning and deprecation.
5. Define semantic metrics and business glossary.
6. Define data quality tests and alert thresholds.

## Output format

```markdown
# Data Model and Contract Specification

## 1. Domain Context
## 2. Conceptual Model
## 3. Logical Model
## 4. Physical Model
## 5. Semantic Layer
## 6. Data Contract
## 7. Data Quality Rules
## 8. Access and Privacy Rules
## 9. Versioning and Change Management
## 10. Example YAML Contract
```

Use `templates/data-contract.template.yaml` as reference when producing YAML.
