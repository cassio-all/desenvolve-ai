# Não-funcionais, IA e operação

## Segurança
Conforme risco: SAST; DAST; SCA; secrets; IaC; containers; autenticação; autorização; BOLA;
tenant isolation; injection; XSS; CSRF; SSRF; uploads; rate limiting; abuso; exposição de
dados; logs. Não substituir pentest obrigatório.

## Privacidade
Minimização; finalidade; consentimento; masking; anonimização; retenção; exclusão;
exportação; residência; logging; isolamento. Sem dados de produção sem autorização.

## Acessibilidade
Automação; teclado; foco; leitor de tela; contraste; zoom; reduced motion; semântica;
mensagens; touch targets.

## Usabilidade
Quando aplicável: task success; time on task; error rate; comprehension; cognitive
walkthrough; user validation; recovery.

## Compatibilidade
Browser; dispositivo; SO; resolução; orientação; input mode; conexão; locale; timezone.

## Internacionalização
Tradução; pluralização; moeda; data; hora; timezone; encoding; RTL; layout expansion.

## Performance
Baseline; load; stress; spike; soak; scalability; capacity; volume; concurrency;
degradation. Mensurar: percentis; throughput; erros; saturação; recursos; dependências;
custo; SLO.

## Resiliência
Timeout; retry; circuit breaker; fallback; dependência indisponível; failover; restart;
queue outage; database failure; degraded mode; recovery.

## Backup e DR
Backup; restore; integridade; RTO; RPO; failover; failback; documentação; evidências.

## ML e estatística
Dataset; leakage; splits; baseline; métricas; calibração; robustez; fairness;
explicabilidade; drift; estabilidade; latência; reprodução; versionamento; rollback.

## RAG
Parsing; chunking; metadata; embeddings; retrieval; filtros; reranking; context; citações;
faithfulness; relevance; freshness; deletion; access control; injection; custo; latência.

## LLM
Factualidade; groundedness; completude; relevância; consistência; refusals; safety; bias;
prompt injection; jailbreak; data leakage; output schema; custo; latência; variabilidade.
Não afirmar qualidade só com métricas genéricas.

## Agentes
Skill/tool selection; permissions; sequencing; memory; handoffs; loops; termination; step
e cost limits; prohibited actions; human approval; recovery; audit trail; tool poisoning;
prompt injection.

## Operacionais
Configuração; secrets; startup; health checks; observabilidade; alertas; dashboards;
logging; tracing; patching; runbooks; suporte.

## Implantação
Migration; deployment; rolling; canary; blue-green; feature flags; backward compatibility;
smoke; rollback; post-deploy validation.
