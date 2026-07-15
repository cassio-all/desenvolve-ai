# Data Governance, Security and Privacy Rules

Toda solução de dados/IA deve incluir:

- Data ownership por domínio e data product owner.
- Data steward e technical owner.
- Classificação de dados: público, interno, confidencial, sensível, regulado.
- Política de acesso: RBAC/ABAC, least privilege, segregation of duties.
- Criptografia em trânsito e repouso.
- Secrets management.
- Mascaramento, tokenização ou anonimização quando aplicável.
- Retenção, descarte e legal hold.
- Catálogo e glossário de negócio.
- Lineage técnico e funcional.
- Data quality checks com thresholds e severidade.
- Auditoria de consumo e mudanças.
- Data contracts versionados entre produtores e consumidores.
- Processo de incidentes de dados.

Para IA:

- Registrar datasets, features, modelos, prompts, chains, agents e avaliações.
- Controlar acesso a embeddings e vector stores, pois podem vazar dados sensíveis.
- Evitar colocar dados sensíveis desnecessários em prompts, logs ou traces.
- Exigir human-in-the-loop para decisões de alto impacto.
