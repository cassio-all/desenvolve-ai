# AI, ML, GenAI and Agentic AI Rules

## ML e Deep Learning

- Separar experiment tracking, feature engineering, training, registry, serving e monitoring.
- Versionar código, dados, features, modelos, hyperparameters e métricas.
- Incluir avaliação offline, validação estatística e monitoramento online.
- Monitorar data drift, concept drift, performance, fairness, latência e custo.
- Definir política de retraining e rollback.

## GenAI e RAG

- RAG deve ter ingestão versionada, chunking documentado, embeddings rastreáveis, metadata e avaliação.
- Separar avaliação de retrieval, geração, groundedness, faithfulness, toxicidade, segurança e utilidade.
- Incluir fallback quando retrieval falha ou confiança é baixa.
- Versionar prompts, templates, tools, modelos e parâmetros.
- Não confundir vector DB com sistema de governança documental.

## Agentic AI

- Preferir workflow determinístico quando o caminho é conhecido.
- Usar agentes quando a tarefa exige decisão dinâmica, ferramentas e adaptação.
- Todo agente precisa de objetivo, limites, ferramentas permitidas, memória, logs, tracing, avaliação e guardrails.
- Ações destrutivas, financeiras, legais, regulatórias ou com dados sensíveis exigem aprovação humana.
- Proibir loops infinitos: max turns, timeouts, budgets e critérios de parada são obrigatórios.
