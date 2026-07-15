# Spec: MCP Vector DB Contract

## Objetivo

Definir um contrato mínimo para um MCP ou ferramenta de agente acessar uma base vetorial genérica, como ChromaDB, sem acoplar o agente a uma coleção específica.

## Operações mínimas

### search

Entrada:

```json
{
  "collection": "string",
  "query": "string",
  "top_k": 5,
  "filters": {},
  "include_metadata": true
}
```

Saída:

```json
{
  "results": [
    {
      "id": "string",
      "text": "string",
      "score": 0.0,
      "metadata": {}
    }
  ]
}
```

### upsert

Entrada:

```json
{
  "collection": "string",
  "documents": [
    {
      "id": "string",
      "text": "string",
      "metadata": {}
    }
  ]
}
```

### delete

Entrada:

```json
{
  "collection": "string",
  "ids": ["string"]
}
```

## Regras de segurança

- Coleção deve ser whitelisted.
- Metadados sensíveis devem ser mascarados.
- Logs não devem armazenar texto sensível integral.
- Escrita deve exigir permissão explícita.
- Busca deve registrar coleção, filtros e top_k.

## Regras de governança

- Todo documento deve ter `source`, `created_at`, `owner`, `classification`.
- Todo chunk deve preservar referência ao documento original.
- Toda resposta baseada em RAG deve informar fontes quando disponíveis.
