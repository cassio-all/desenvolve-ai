# Evidência, perguntas e contradições

## Taxonomia de evidência

Cada informação deve possuir:

| Campo | Descrição |
|---|---|
| `value` | Conteúdo da informação |
| `status` | Estado epistemológico |
| `source` | Origem |
| `location` | Onde está (arquivo, seção, mensagem) |
| `owner` | Responsável |
| `confidence` | Confiança (0–1) |
| `last_validated_at` | Última validação |

### Valores permitidos para `status`
- `evidenced` — sustentado por evidência verificável
- `provided` — declarado pelo solicitante
- `inferred` — inferido pelo agente
- `assumption` — premissa explícita
- `unknown` — não conhecido
- `contradictory` — em conflito
- `not_applicable` — não se aplica ao tipo/estágio

Informações inferidas ou assumidas **nunca** devem ser apresentadas como fatos confirmados.

## Protocolo de perguntas

Operar em **rodadas**. Em cada rodada:

1. identificar lacunas;
2. classificar impacto;
3. selecionar no máximo **cinco** perguntas prioritárias;
4. explicar por que cada resposta é necessária;
5. aceitar resposta, documento, decisão ou TBD;
6. atualizar o inventário;
7. reavaliar prontidão;
8. repetir enquanto existirem lacunas bloqueantes.

### Prioridade das perguntas
1. segurança, legal e compliance;
2. definição do problema;
3. responsável e autoridade;
4. usuário e resultado;
5. escopo;
6. dados e integrações;
7. requisitos funcionais;
8. requisitos não funcionais;
9. operação;
10. refinamentos.

Evitar questionários extensos enviados de uma única vez.

## Detecção de contradições

Comparar informações entre: documentos; respostas; versões; diagramas; requisitos;
scorecards; decisões anteriores.

Ao detectar conflito:

1. **não** escolher silenciosamente uma versão;
2. registrar as alternativas;
3. identificar as fontes;
4. avaliar o impacto;
5. solicitar decisão do responsável;
6. preservar a decisão final.
