---
name: verify-grounding-and-citations
description: Verifica claims, grounding, citações, fontes, atualidade, contradições, extrapolações e suficiência de evidência em outputs de agentes.
when_to_use: Use para pesquisas, relatórios, recomendações, análises, resumos documentais ou qualquer output com afirmações factuais materiais.
argument-hint: "[output e fontes]"
allowed-tools: Read Grep Glob
---

# Verify Grounding and Citations

1. Extraia somente claims materiais.
2. Para cada claim, registre:
   - texto curto;
   - materialidade;
   - fonte alegada;
   - evidência encontrada;
   - status: supported, unsupported, contradicted, not_verifiable;
   - risco temporal;
   - confiança.
3. Verifique se a fonte:
   - existe;
   - suporta exatamente o claim;
   - é suficientemente atual;
   - tem autoridade para o assunto;
   - não é circular.
4. Marque:
   - citação fabricada;
   - fonte irrelevante;
   - precisão falsa;
   - inferência tratada como fato;
   - causalidade não demonstrada;
   - omissão de evidência contrária.
5. Não transforme ausência de citação em falsidade automática.
