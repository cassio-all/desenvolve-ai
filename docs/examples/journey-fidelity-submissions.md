# Exemplos de submissão — Journey Fidelity (ADR-005)

Como a fábrica decide **seguir** (produto) ou **parar no Intake** (não-produto/vago), e o que
torna uma jornada **fiel** ao domínio. Fixtures reais em `tests/fixtures/journey_fidelity/`.

## ❌ Não-produto — para no Intake

### Artigo / press release (news_pr)
Texto que **narra** algo (prêmio, lançamento, anúncio), não **propõe** um produto.

> "On February 24, 2025, The Case Centre announced the winners… 'POOK Technology' by CEIBS
> Professor… won the Outstanding Case Writer award…"

- Classificação: `news_pr` → **`needs_more_info`** (não segue 02+).
- Motivo devolvido: `[NATUREZA] Texto classificado como artigo/PR (notícia) — não é um business
  case de produto.` O advisor **não** reescreve como produto — só aponta lacunas.

### Case acadêmico (academic_case)
Estudo de caso para sala de aula (`case study`, `teaching note`, `students`, `professor`).
Mesmo destino: `needs_more_info`.

### Ideia vaga (ambiguous)
> "Queremos um app para melhorar as coisas na empresa e deixar tudo mais moderno."

- Sem personas, sem fluxo, sem escopo → `ambiguous`.
- Se o BC também está abaixo do corte → `needs_more_info` com checklist (personas, jornada ≥3
  passos, escopo/MVP, entregáveis). Não é reescrito como produto.

## ✅ Produto — o Intake segue

### Produto com fluxo textual (sem navegação) — modo `designed`
BC de produto com **personas** e uma **jornada em passos** (≥3), sem `navigation_spec`.

```
## Personas
- **Paciente** — agenda e acompanha a consulta.
- **Recepcionista** — confirma e reagenda.

## Jornada principal
1. O paciente faz login e escolhe a especialidade.
2. Seleciona um horário e confirma.
3. Acompanha o status até a consulta.
```

- Classificação: `product_bc`; jornada **derivável** → Intake pode aprovar.
- O agente 03 desenha a jornada (personas + paths happy/alternate|exception/recovery),
  passando os gates **G-UX 1..6**.

### Produto com navegação explícita — modo `user_provided`
BC + telas/fluxo informados (`Login`, `Nova solicitação`, `Aprovação`, `Acompanhamento`).
A intenção do usuário é preservada; o 03 normaliza e completa exceções/recuperação.

### Navegação parcial — modo `hybrid` (ADR-005 C6)
Poucas telas informadas (ex.: só `Login`) → `hybrid`: parte fornecida (`user_provided`), parte
desenhada (`newly_designed`). Se a confiança do domínio for baixa, a fábrica **pede confirmação
humana** das entidades e do happy path antes de seguir.

## O que torna a jornada FIEL

- Telas/paths **rastreáveis** a personas, entidades e evidência do BC (nada genérico sem
  traceability).
- Entidades **com proveniência** — promovidas a canônicas só com evidência (`data_spec`,
  ocorrências no BC original, ou confirmação humana). Um keyword do advisor **não** promove.
- Entrega honesta: scaffold offline é `delivered_demo` (não-fiel), nunca "Go-Live fiel".

## Dica

Para um bom resultado, informe: **problema/oportunidade**, **personas**, **jornada em passos**
(≥3), **escopo/MVP**, **entidades/dados** e **critérios de aceite**. Navegação é opcional — se
omitida, o Design a desenha; se parcial, você confirma.
