# Administração das bases RAG dos agentes

A aba **Administração** permite manter o conteúdo das bases de conhecimento (RAG/ChromaDB) dos
agentes pelo portal — **criar, editar, excluir e ingerir** documentos — sem rodar os scripts
`seed_*`/MCP na mão.

Módulo: `src/factory/governance/rag_admin.py` · Rotas: `src/factory/api/routes.py`.

## Como usar (portal)

1. Aba **Administração** (`#admin`).
2. Escolha a **Coleção** (o seletor mostra a contagem de documentos).
3. **Buscar** filtra por substring no texto; a lista é **paginada**.
4. **＋ Novo** abre o formulário (texto obrigatório + `source`/autor/página). **Editar** carrega
   o documento; **Excluir** pede confirmação.
5. **Selecionar arquivo(s)** ingere `.md/.txt/.pdf/.docx/.pptx/...`: extrai o texto, fatia em
   chunks e indexa com metadados de citação.

Toda alteração é **imediatamente visível** na busca RAG dos agentes (usam o mesmo singleton de
vetor, inclusive no modo offline in-process).

## API

Todas as rotas exigem sessão (cookie `factory_session`) ou header `X-API-Key` — sem auth → `401`.

| Método | Rota | Descrição |
|---|---|---|
| GET | `/api/admin/rag/collections` | coleções administráveis + contagem |
| GET | `/api/admin/rag/collections/{name}/documents?q=&limit=&offset=` | lista/busca (paginado) |
| GET | `/api/admin/rag/documents/{collection}/{id}` | detalhe de um documento |
| POST | `/api/admin/rag/collections/{name}/documents` | cria (`text` + `metadata` JSON + `doc_id?` + `chunk?`) |
| PUT | `/api/admin/rag/collections/{name}/documents/{id}` | atualiza (upsert pelo mesmo id) |
| DELETE | `/api/admin/rag/collections/{name}/documents/{id}` | remove por id |
| POST | `/api/admin/rag/collections/{name}/ingest` | upload de arquivo(s) → extract → chunk → upsert |

`text` e `metadata` trafegam como `multipart/form-data`. `metadata` é uma **string JSON**
(objeto); JSON inválido → `400`; texto vazio → `400`.

## Whitelist de coleções

`ADMIN_COLLECTIONS` (em `rag_admin.py`) restringe as coleções administráveis — **nomes fora da
whitelist retornam `404`**, evitando escapar do sandbox:

- `kb-01-intake-business-case`, `kb-01-intake-ux`
- `kb-05-solution-architect` … `kb-12-reviewer`
- `kb-shared`
- aliases de domínio: `kb-architecture`, `kb-data`, `kb-api`, `kb-frontend`, `kb-backend`,
  `kb-qa`, `kb-devsecops`, `kb-reviewer`

## Metadados (citação preservada)

O RAG dos agentes cita fonte/página; a criação normaliza e preserva esses campos:

| Campo enviado | Campo indexado | Uso |
|---|---|---|
| `source` / `title` | `source`, `title` | fonte citável |
| `author` | `author_or_org`, `owner` | autoria |
| `page` (número) | `locator` (`p. N`) | localização |
| `url`, `framework`, `domain`, `classification` | idem | contexto/governança |
| (automático) | `agent`, `collection`, `origin=admin`, `updated_at` | rastreabilidade |

Metadados são saneados por `clean_meta` (Chroma só aceita escalares).

## Chunking

Textos acima de `DEFAULT_MAX_CHARS` (~1200) são fatiados por `factory.ingest.chunk.chunk_text`
(mesma estratégia dos seeds), com `doc_id`/`chunk_index`/`chunk_total` para rastreabilidade. Ids
gerados: `admin::<slug>::<timestamp>` e `…::cNNN` por chunk.

## Segurança e auditoria

- **Auth obrigatória** (dependência do router `/api`).
- **Confirmação** de exclusão na UI; não há endpoint de apagar coleção inteira.
- Toda escrita registra evento em `governance/audit.py`: `rag_admin_create` / `rag_admin_update`
  / `rag_admin_delete` / `rag_admin_ingest`.

## Limitação (reseed)

O **reseed** em massa (`.../reseed`) **não** foi implementado para não sobrescrever conteúdo
custom por acidente. Para (re)semear as bases padrão use os scripts existentes
(`scripts/seed_*_knowledge.py` / `make`), que são idempotentes por coleção.
