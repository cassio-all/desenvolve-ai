# IA, migração, operação e custos

## 16. Arquitetura estatística e ML

Datasets; features; labels; temporalidade; experiment tracking; feature store; model
registry; training; batch/online inference; monitoring; drift; retraining; feedback;
rollback.

Produzir: `ml-data-architecture`; `feature-store-spec`; `mlops-data-contracts`.
Evitar leakage temporal.

## 17. Deep Learning

Quando aplicável: dataset storage; GPUs; distributed training; checkpoints; artifact
storage; serving; quantização; monitoramento; custo.

Produzir: `deep-learning-data-architecture`.

## 18. RAG

Fontes; ingestão; parsing; chunking; embeddings; indexação; filtros; retrieval; reranking;
context assembly; citações; avaliação; atualização; exclusão; custo.

Produzir: `rag-data-architecture`. Não construir RAG sem avaliação de retrieval e
factualidade. Ver também `rag-agentic-ai-design.md` e `vector-db-ingestion.md`.

## 19. Agentes

Agentes; skills; ferramentas; permissões; memória; RAG; estado; handoffs; audit trail;
feedback; limites; custos.

Produzir: `agentic-data-architecture`. Não criar agentes sem limites, permissões e
observabilidade.

## 20. Migração

Profiling; cleansing; matching; conversão; carga inicial; incremental; reconciliação;
ensaios; cutover; rollback; coexistência; desativação.

Produzir: `data-migration-plan`.

## 21. Operação

Monitoramento; freshness; volume; schema drift; qualidade; falhas; custo; capacidade;
backup; DR; runbooks; suporte.

Produzir: `data-observability-architecture`.

## 22. IaC e custos

Componentes; capacidade; ambientes; módulos IaC; parâmetros; dependências; políticas;
custo por componente; custo mensal; custo de crescimento; custo de IA; retenção e storage
tiering.

Artefatos: `data-iac-blueprint`; `data-platform-cost-model`.
