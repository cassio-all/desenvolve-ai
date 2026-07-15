# Esquema ideal para ChromaDB

## Registro JSONL

```json
{
  "id": "source_slug::file_slug::chunk_000001",
  "document": "Conteúdo textual limpo, sem boilerplate excessivo.",
  "metadata": {
    "source_title": "Nome da fonte",
    "source_type": "book|repo|web|documentation|article",
    "source_mode": "local_only|open_source|public_license|summary_only",
    "license": "MIT|OGL-3.0|CC0|commercial|unknown",
    "author_or_org": "Autor ou organização",
    "url": "URL de referência, se aplicável",
    "file_path": "Caminho local original",
    "file_ext": ".md",
    "section_hint": "Título ou heading aproximado",
    "chunk_index": 1,
    "chunk_size_chars": 3500,
    "chunk_overlap_chars": 500,
    "content_hash": "sha256 do chunk",
    "language": "en|pt|es|unknown",
    "tags": ["ux", "navigation", "journey-mapping"],
    "collection": "ux_navigation_journey_reference"
  }
}
```

## Regras de qualidade

1. `id` deve ser único e estável.
2. `document` deve conter apenas texto útil para recuperação.
3. Preserve `url`, `license`, `source_title` e `file_path`.
4. Não misture chunks de fontes diferentes.
5. Não gere chunk muito pequeno, salvo headings ou listas importantes.
6. Não remova termos técnicos como IA, information architecture, service blueprint, navigation, usability, accessibility.
7. Use `source_mode=local_only` para livros comerciais e PDFs licenciados.
8. Use `source_mode=summary_only` quando não houver permissão para copiar conteúdo integral.
9. Use `source_mode=open_source` para repositórios com licença compatível.
10. Use `source_mode=public_license` para documentação pública com licença explícita de reuso.
