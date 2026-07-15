# Especificação de Dados — Fábrica de Software com Agentes (agente_cv)

## Fontes
- **Internas:** Postgres (projetos, memória long-term, auditoria), Redis (cache short-term),
  ChromaDB (RAG por agente)
- **Externas:** provedores de LLM via router (OpenAI, Anthropic, etc.)
- **Não estruturadas:** anexos de submissão (PDF, PPTX, imagens de interface)

## Entidades e atributos
| Entidade | Atributos-chave | Tipo |
|----------|-----------------|------|
| `project` | id, name, status, business_case, submitted_by | estruturado |
| `submission` | business_case, navigation_spec, references, constraints | estruturado |
| `intake_assessment` | scorecards, decision, gaps, complements | estruturado |
| `agent_memory` | namespace, key, value (JSON) | estruturado |
| `audit_log` | event, project_id, timestamp, detail | estruturado |
| `kb_*` | chunks, embeddings, metadata | vetorial (Chroma) |

## ETL / ELT
`seed_knowledge.py` → chunking → embeddings → Chroma; anexos → `input/` → RAG no Intake

## Modelagem
- **Transacional (ER):** projetos, memória, auditoria (3FN em Postgres)
- **Analítico (dimensional):** TODO — métricas FinOps agregadas por projeto/período

## Disponibilização
- Ambiente: local (docker-compose: postgres, redis, chroma)
- Contratos de dados / SLAs de qualidade: TODO — latência máxima de pipeline por tamanho de submissão

## Governança / privacidade
- Isolamento por `project_id`; API key na sessão; sem PII em logs de auditoria
