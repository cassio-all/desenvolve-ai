# Roteamento & Fallback (Gateway de Modelos)

O `ModelRouter` (`src/factory/orchestration/router.py`) desacopla os agentes dos provedores
de modelo. Nenhum agente chama um provedor diretamente — todos passam pelo router, que
aplica a **política de roteamento** e o **fallback**.

## Políticas de roteamento (dimensões)

Definidas em `governance/policies.py`, refletindo o quadro "POLÍTICAS DE ROTEAMENTO":

| Dimensão | Como é aplicada |
|---|---|
| **Disponibilidade** | `provider.available()` — chave presente / provedor respondendo |
| **Custo por Token** | preço in/out do `ModelSpec`; ordena candidatos se `prefer_low_cost` |
| **Complexidade da tarefa** | `min_capability` por agente (BASIC→EXPERT) |
| **Latência** | `max_latency_ms` descarta modelos lentos demais |
| **Limite de orçamento** | `FinOps.can_spend()` antes de cada chamada |

## Cadeia de fallback (catálogo)

Ordem padrão (`ROUTING_CHAIN`), equivalente ao Gateway do diagrama:

| Ordem | Modelo (interno) | Papel no diagrama | Tier |
|---|---|---|---|
| 1 | `claude-opus` | Modelo Especialista (Anthropic Claude Opus) | EXPERT |
| 2 | `gpt-principal` | Modelo Principal (GPT-5/4.1) | HIGH |
| 3 | `gpt-4o` | Fallback 1 (custo/qualidade) | STANDARD |
| 4 | `oss-llama` | Fallback 2 (open-source hospedado) | BASIC |
| 5 | `oss-mistral` | Fallback 3 (outros modelos) | BASIC |
| 6 | `safe-response` | Fallback 4 (resposta segura por política) | BASIC |

Os agentes de **código** (08/09) exigem tier EXPERT; **arquitetura** (05/06/07/11/12)
exige HIGH; **discovery/QA** (01/03/04/10) exige STANDARD.

## Algoritmo

```
para cada modelo candidato (na ordem da política do agente):
    se indisponível         -> auditar 'fallback', tentar o próximo
    se estoura orçamento     -> auditar 'fallback', tentar o próximo
    tentar chamar:
        sucesso -> registrar tokens/custo + auditoria, retornar
        erro     -> auditar 'error', tentar o próximo
# o último elo (safe-response) nunca falha
```

Assim, **indisponibilidade OU limite de consumo de tokens/orçamento** desviam a tarefa para
o próximo modelo definido na política — o requisito central da fábrica.

## Modo offline

Com `FACTORY_OFFLINE=true`, todos os provedores de rede são substituídos por um provedor
simulado determinístico. O pipeline roda sem chaves; a governança (tokens estimados,
orçamento, auditoria) continua real. Ideal para desenvolvimento e demonstração.
