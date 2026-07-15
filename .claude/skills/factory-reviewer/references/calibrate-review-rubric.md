---
name: calibrate-review-rubric
description: Calibra rubricas e judges usando golden/calibration sets, divergências humanas, concordância, falsos positivos, falsos negativos e análise de vieses.
when_to_use: Use ao criar ou alterar rubricas, thresholds, modelos julgadores, prompts de revisão ou quando reviewers discordarem com frequência.
argument-hint: "[calibration dataset e resultados]"
allowed-tools: Read Grep Glob Bash
disable-model-invocation: true
---

# Calibrate Review Rubric

1. Congele versão da rubrica, judge e dataset.
2. Compare decisões previstas e observadas.
3. Meça:
   - exact agreement;
   - agreement por severidade;
   - Cohen's kappa quando aplicável;
   - false approval;
   - false rejection;
   - distribuição de scores;
   - divergência por categoria e risk tier.
4. Teste position bias invertendo ordem.
5. Teste verbosity bias com respostas semanticamente equivalentes.
6. Teste self-preference ocultando o modelo produtor.
7. Proponha alterações mínimas e versionadas.
8. Não atualize a produção sem aprovação humana.
