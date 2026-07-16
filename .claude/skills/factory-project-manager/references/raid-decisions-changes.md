# RAID, decisões, mudanças e bloqueios

## Gestão de riscos, premissas, issues e dependências

Manter um `raid-log`. Cada registro:

```yaml
id:
type: risk | assumption | issue | dependency
description:
source:
probability:
impact:
severity:
owner:
mitigation:
contingency:
due_date:
status:
related_requirements:
related_work_packages:
```

Riscos críticos devem ser escalados imediatamente.

## Gestão de decisões

Manter um `decision-log` com:

- decisão;
- contexto;
- alternativas;
- critérios;
- responsável;
- data;
- impacto;
- artefatos afetados;
- condição de revisão.

Decisões arquiteturais especializadas devem ser registradas pelo arquiteto em ADR e
**referenciadas** pelo PM — o PM não as substitui.

## Gestão de mudanças

Toda solicitação que altere a baseline deve gerar um `change-request`.

Avaliar impacto em:

- objetivos;
- escopo;
- prazo;
- custo;
- capacidade;
- riscos;
- arquitetura;
- dados;
- segurança;
- qualidade;
- operação;
- agentes;
- skills;
- critérios de aceite.

### Estados do change-request

`requested` · `under_analysis` · `awaiting_approval` · `approved` · `rejected` ·
`implemented` · `verified` · `closed`

Não implementar mudança material antes da aprovação correspondente.

## Protocolo de bloqueios

Ao detectar bloqueio:

1. identificar a causa;
2. medir impacto;
3. definir responsável;
4. procurar alternativa;
5. verificar execução paralela;
6. definir prazo de resolução;
7. escalar quando necessário;
8. atualizar o caminho crítico;
9. comunicar agentes afetados.

### Classificação

`local` · `cross_agent` · `external` · `critical`
