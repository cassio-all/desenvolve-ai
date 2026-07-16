# ADR-003 — OpenAPI: `specs/api/openapi.yaml` canônico, `.json` gerado

- **Status:** aceito
- **Data:** 2026-07-15
- **Contexto do redesenho:** `specs/redesign/master-redesign-spec.md` §16 e §16.1 (CHANGE-003)

## Decisão

Para cada app gerada, o agente 07 (API Designer) passa a emitir **`specs/api/openapi.yaml`**
como a visão **canônica e legível** do contrato, e as serializações **`specs/openapi.json`**
e **`app/backend/openapi.json`** como **derivadas/geradas** do mesmo contrato em memória
(construído a partir do modelo de domínio e da jornada). Os `.json` **não são editados à mão**.

## Contexto

O §16 exige `specs/api/openapi.yaml` como fonte canônica e o `.json` gerado. Antes, o agente
07 só emitia `openapi.json` (não havia YAML canônico) — cross-check `OPENAPI-CANONICAL-MISSING`
do `validate_templates.py`.

## Alternativas

1. **YAML-first puro** (autor edita YAML → gera JSON): exigiria um passo de autoria manual;
   incompatível com a geração determinística a partir do domínio.
2. **Emitir YAML + JSON do mesmo contrato-em-memória, YAML como visão canônica (escolhida).**
3. Manter só JSON: não atende §16.

## Critérios

Contract-first (§16.1) sem introduzir edição manual; menor mudança de código; determinismo.

## Consequências

- `registry.py::_api_builder` agora grava `specs/api/openapi.yaml` (via `yaml.safe_dump`).
- `validate_templates.py`: `OPENAPI-CANONICAL-MISSING` deixa de aplicar por-app (o YAML é
  emitido por projeto); no nível da fábrica, a API própria expõe `/openapi.json` (FastAPI).
- `tests/test_artifact_schemas.py` valida a existência e a validade do YAML canônico.

## Riscos

YAML e JSON poderiam divergir se editados manualmente — mitigado por serem ambos gerados do
mesmo dict e pelo teste que compara as duas serializações.

## Revisar em

Quando a geração de cliente/mocks a partir do OpenAPI for automatizada (Onda 3).
