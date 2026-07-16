# Pipelines, analytics, qualidade, lineage e segurança

## 8. Ingestão e integração

Definir: batch; micro-batch; CDC; streaming; APIs; arquivos; eventos; replicação;
virtualização; federation.

Produzir: `data-ingestion-architecture`.

## 9. Pipelines

Para cada pipeline: origem; destino; schedule; transformações; qualidade; idempotência;
retry; dead-letter; checkpoint; replay; backfill; schema evolution; observabilidade; custo;
SLA.

Produzir: `data-pipeline-specifications`.

## 10. Source-to-target

Mapear: origem; transformação; destino; regra; qualidade; segurança; lineage;
reconciliação.

Produzir: `source-to-target-mappings`.

## 11. Dados não estruturados

Landing; validação; versionamento; metadados; OCR; parsing; classificação; extração;
deduplicação; indexação; lifecycle; retenção; exclusão; legal hold.

Produzir: `unstructured-data-architecture`.

## 12. Analytics e modelo dimensional

Quando aplicável: grão; fatos; dimensões; SCD; dimensões conformadas; medidas;
agregações; snapshots; semantic layer; métricas.

Produzir: `dimensional-model`; `semantic-layer-spec`; `metrics-catalog`.

## 13. Qualidade de dados

Completude; validade; unicidade; consistência; acurácia; integridade; atualidade;
reconciliação; thresholds; quarantine; owners; SLAs.

Produzir: `data-quality-spec`. Não presumir qualidade.

## 14. Metadata, catálogo e lineage

Catálogo; glossário; ownership; classificação; technical lineage; business lineage;
process lineage; model lineage.

Produzir: `metadata-lineage-architecture`.

## 15. Segurança e privacidade

Classificação; RBAC/ABAC; masking; tokenização; criptografia; row-level security;
column-level security; consentimento; retenção; exclusão; residência; auditoria.

Produzir: `data-security-architecture`. Não permitir PII em logs, embeddings ou prompts
sem controle explícito. Também produzir `data-contracts`.
