# Workflow — Multi-Agent API Collaboration

## Objetivo

Permitir que múltiplos agentes colaborem sem duplicidade, conflito ou perda de contexto.

## Sequência recomendada

```text
Product → UX/Frontend → API Designer → Architecture → Security → Backend → QA → DevOps/SRE → Docs
```

## Responsabilidade do API Designer

O API Designer é o dono do contrato de interface. Ele não é necessariamente dono do domínio, da infraestrutura ou da documentação final, mas deve garantir que todas essas perspectivas estejam refletidas no contrato.

## Ritual de handoff

Cada agente deve responder:

1. O que recebeu?
2. O que decidiu?
3. O que alterou?
4. Quais riscos encontrou?
5. O que o próximo agente precisa fazer?

## Arquivo central

Use `api-handoff-template.md` para manter estado consolidado.
