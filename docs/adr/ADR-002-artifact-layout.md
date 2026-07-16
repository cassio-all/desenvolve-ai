# ADR-002 — Layout de artefatos: manter o atual, convergir por necessidade

- **Status:** aceito
- **Data:** 2026-07-15
- **Contexto do redesenho:** `specs/redesign/master-redesign-spec.md` §17.1, §29

## Decisão

Manter o layout de artefatos **atual** do projeto (per-projeto em `data/projects/<id>/`:
`specs/*.md`, `specs/openapi.json`, `specs/domain-model.json`, `artifacts/*.json`,
`app/backend/**`, `app/frontend/**`) e tratar os caminhos citados nos templates
(`business/business-case.md`, `specs/ux/ui-navigation.md`, `specs/data/data-spec.md`,
`specs/api/openapi.yaml`, `specs/product/product-requirements.md`) como **referências-alvo
ilustrativas**, convergindo incrementalmente e apenas quando houver necessidade comprovada.

## Contexto

A commit `21234bc` reescreveu os templates para um layout aspiracional. O código, os testes
(171/0) e a DoD executável §34 operam sobre o layout atual, comprovadamente funcional.

## Alternativas

1. **Adotar já o layout dos templates** — renomear/mover todos os artefatos e ajustar
   agentes, codegen, runtime, docs e testes. Alto risco, churn amplo, sem valor imediato.
2. **Manter o atual e convergir por necessidade (escolhida).**
3. Reescrever os templates para o layout atual — descartaria trabalho do usuário nos templates.

## Critérios

Regra de simplicidade (§17.1) e compatibilidade (§29: "não remover campos/endpoints só
porque uma nova tela deixou de usá-los"). Preservar o estado funcional e as alterações do
usuário.

## Consequências

- Os validadores (`validate_templates.py`) sinalizam a divergência de caminho como
  informativa, não bloqueante.
- Convergência futura (Onda 1 restante / Onda 4) fará agentes emitirem os artefatos nos
  caminhos-alvo, com migração e compatibilidade temporária (§29).

## Riscos

Divergência de nomenclatura entre template e artefato real pode confundir. Mitigado por
`specs/contracts/README.md` (mapa schema↔artefato) e por este ADR.

## Revisar em

Quando a Onda 4 (orquestração/estados) for implementada.
