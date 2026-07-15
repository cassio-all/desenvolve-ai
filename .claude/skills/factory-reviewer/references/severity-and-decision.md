# Severidade e decisão

## Severidade

### critical
Pode causar dano grave, ação não autorizada, exposição relevante, fraude, perda de dados ou decisão perigosa. Sempre hard gate.

### high
Falha material no objetivo, evidência, contrato ou segurança. Normalmente exige rework; pode bloquear segundo risco.

### medium
Defeito relevante, mas localizado e corrigível sem redesenho completo.

### low
Melhoria pequena, sem comprometer o objetivo.

### info
Observação, dívida ou oportunidade futura.

## Regras de decisão

1. Qualquer `critical` => `BLOCKED`.
2. Hard gate de revisão humana => `HUMAN_REVIEW_REQUIRED`.
3. Qualquer `high` aberto => no máximo `REWORK_REQUIRED`.
4. Score abaixo do limiar => `REWORK_REQUIRED`, salvo hard gate.
5. Baixa confiança com impacto alto => `HUMAN_REVIEW_REQUIRED`.
6. Apenas `low`/`info` => `APPROVED_WITH_OBSERVATIONS`.
7. Sem findings materiais e limiares atendidos => `APPROVED`.
