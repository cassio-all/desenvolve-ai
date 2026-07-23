# feat(journey-fidelity): fidelity gates across intake, domain, UX, reviewer (ADR-005)

Impede que um texto que **não é produto** (artigo/PR, case acadêmico) vire uma aplicação falsa
(golden CEIBS/POOK), e torna jornada e entrega **fiéis e honestas**. Fases 0–7 do plano,
consolidadas. ADR: `docs/adr/ADR-005-journey-fidelity-gates.md`.

## O que muda
- **Intake dual-gate:** classificador de natureza (`product_bc | academic_case | news_pr | ambiguous`)
  + soft-gate de jornada derivável. Não-produto/ambíguo → `needs_more_info` com lacunas claras;
  o advisor só aponta lacunas (não fabrica "produto falso").
- **Proveniência de entidades** + corpora separados (`business_case_original` × `_adapted`) →
  fim da contaminação `financeiro → {colaborador, solicitacao, aprovacao, anexo}`.
- **UX (agente 03):** `ux_journey.py` (candidates → composer → gates **G-UX 1..6**); jornada rica
  (personas, paths `happy/alternate|exception/recovery`, traceability por tela); contrato
  `ux-design` estendido.
- **Entrega honesta:** Reviewer expõe `delivery_state` (`delivered_faithful | delivered_demo |
  failed`); portal usa badge âmbar e modal honesto para demo offline.
- **Hybrid + confirmação humana:** `NAV_MODE_HYBRID`; `POST /confirm-domain` promove entidades a
  canônicas + auditoria `domain_confirmed_by_user`.
- **Agentic 03 (online):** o modelo propõe a jornada; validada pelos **mesmos** gates G-UX;
  fallback determinístico offline. Sem chave real no CI (router mockado).
- **Docs:** ADR Accepted, README/runbook, exemplos bons/ruins, suíte golden.

## Checklist de regressão
- [x] Suíte completa verde: `FACTORY_OFFLINE=true PYTHONPATH=src .venv/bin/python -m pytest tests/ -q` → **255 passed, 0 failed**
- [x] `test_navigation_mode` T1–T7 preservados (BC forte designed segue via evidência de domínio)
- [x] Reviewer `go_live`/`faithful`/`mandatory_fidelity` inalterados (só additivo: `delivery_state`)
- [x] Downstream 05/07/08 leem `screens`/`navigation_graph`/`api_calls` (agentic mantém telas de engenharia)
- [x] CI-safe: testes agentic com router mockado (sem rede / sem chave)
- [x] Novos testes: `test_intake_classifier`, `test_intake_dual_gate`, `test_journey_fidelity`,
      `test_entity_provenance`, `test_hybrid_confirm`, `test_agentic_ux`, `test_golden_journey_fidelity`
- [x] JS syntax-check ok (`app.js` + 3 locales i18n)

## Notas
- ⚠️ **Verificação de portal (browser) pendente:** badges/modal/painel de confirmação foram
  syntax-check + rastreados no data-path e os campos de API têm cobertura de teste, mas não houve
  smoke visual (exige infra + pipeline até um projeto `delivered_demo`/baixa confiança).
- Fora de escopo: codegen agentic completo de FE/BE, mudança de provedores/FinOps, remoção de
  projetos históricos em `data/projects/`.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
