# Contratos de artefatos (JSON Schema) — redesign §21

JSON Schemas (draft 2020-12) dos artefatos **críticos que o pipeline realmente produz e
consome**. Validados por `scripts/validate_artifacts.py` (e por `tests/test_artifact_schemas.py`).

## Schemas × artefatos reais

| Schema | Artefato real | Produtor | Consumidores |
|---|---|---|---|
| `navigation-graph.schema.json` | `artifacts/navigation-graph.json` | 03-uiux | 05, 07, 08 |
| `entity-catalog.schema.json` | `specs/domain-model.json` | 06-data-architect | 07, 09 |
| `app-contract.schema.json` | `artifacts/app-contract.json` | 07-api-designer | 08 (front) |
| `business-rules.schema.json` | `artifacts/04-ba-rules.json` | 04-business-analyst | 05, 08, 10 |

## Mapeamento aos nomes aspiracionais do §21

O §21 lista nomes-alvo (`business-to-ux`, `interaction-contracts`, `ui-state-matrix`,
`integration-map`, `traceability`, `agent-handoff`…). Vários desses artefatos ainda não
existem no código (são o estado-alvo do redesenho). Os schemas acima cobrem os artefatos
**hoje produzidos**; os demais serão adicionados quando os agentes passarem a emiti-los
(Onda 1 restante / Onda 4). Ver `docs/adr/ADR-002-artifact-layout.md`.

## Uso

```bash
python scripts/validate_artifacts.py --latest        # valida o último projeto gerado
python scripts/validate_artifacts.py data/projects/prj-abc123
```
