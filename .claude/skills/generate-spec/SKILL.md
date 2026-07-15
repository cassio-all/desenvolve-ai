---
name: generate-spec
description: Gera uma especificação estruturada (business case, navegação/UX, dados ou contrato) a partir de uma submissão, usando os templates de specs/. Use ao iniciar um projeto na fábrica.
---

# generate-spec

Transforma uma submissão bruta em uma **especificação estruturada** e versionável.

## Quando usar
- Logo após o Intake aprovar a demanda, para materializar as specs formais.

## Procedimento
1. Ler a submissão em `data/projects/<id>/input/`.
2. Escolher o template em [`specs/templates/`](../../../specs/templates/):
   - `business-case.md`, `ui-navigation.md`, `data-spec.md`, `api-contract.md`.
3. Preencher o template com as informações da submissão; marcar lacunas com `TODO`.
4. Salvar em `data/projects/<id>/specs/` e registrar como artefato.

## Saída
- Arquivos de spec preenchidos + lista de lacunas para o Intake/PM.
