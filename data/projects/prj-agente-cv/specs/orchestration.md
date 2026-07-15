# Orquestração PM + generate-spec

Projeto: `prj-agente-cv`  
Versão: 1.0

## Fluxo

```
[Intake aprovado] → [02 PM publica skills-plan]
                 → [generate-spec grava specs/]
                 → [03–07 refinam] → [08–12 constroem e entregam]
```

## Persistência

| Camada | Caminho | Conteúdo |
|--------|---------|----------|
| Entrada | `input/business_case.md`, `input/navigation_spec.md` | Submissão bruta |
| Specs | `specs/*.md` | 4 templates preenchidos + `gaps.md` |
| Artefato PM | `artifacts/02-project-manager.json` | `skills-plan` + `generate_spec` |
| Store | Postgres / memória | `add_artifact(kind=skills-plan)` após nó 02 |

## Definition of Done

- PM publicou `skills-plan` com `generate-spec` em `required_skills`
- 4 specs + `gaps.md` em `specs/`
- Lacunas listadas no artefato `generate_spec.gaps`
- Agentes downstream leem `data/projects/<id>/specs/`
