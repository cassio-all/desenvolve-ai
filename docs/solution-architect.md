# Agente 05 — Solution Architect: conhecimento, ingestão e MCP

Este documento descreve o **aprimoramento do arquiteto de soluções** da fábrica: a base de
conhecimento de arquitetura (RAG), o pipeline de ingestão (inclusive **PDF → ChromaDB**), o
servidor **MCP `arch-knowledge`** e como o agente 05 consome tudo isso no pipeline.

## Visão geral

```
Referências (URLs/PDFs/repos)                     Consumo
  AWS/Azure/GCP Well-Architected                    ┌──────────────────────────┐
  TOGAF · C4 · arc42 · SRE · MLOps                  │ 05 Solution Architect     │
  NIST AI RMF/CSF · OWASP · CSA CCM   ──ingest──▶   │  _solarch_builder()       │
  Android/Flutter/iOS · System Design               │  cita fontes + ADRs       │
        │                                           └──────────┬───────────────┘
        ▼                                                      │ arch-knowledge (MCP)
  build_architecture_corpus.py  ─►  data/knowledge/architecture/*.jsonl
        │                                                      ▼
  seed_architecture_knowledge.py  ─►  ChromaDB  kb-05-solution-architect  ◄── arch_search()
     (extract paginado → chunk → index, com metadados de governança)
```

## 1. Fontes e política de ingestão

Catálogo em `data/knowledge/architecture/sources_manifest.jsonl` (gerado por
`scripts/build_architecture_corpus.py`). Cada fonte declara `type` e `ingestion`:

| `ingestion` | O que acontece | Exemplos |
|---|---|---|
| `full_text` | Baixa/lê, extrai **página a página**, chunkeia e indexa | **NIST AI RMF** e **Practitioners Guide to MLOps** (PDFs públicos/livres) |
| `reference_only` | Indexa só um **cartão de citação** (título, org, url, tópicos) | Docs de nuvem, livros SRE, TOGAF, repositórios, OWASP, CSA |

> **Governança de licença:** conteúdo proprietário/licenciado **nunca** é copiado — entra
> como cartão de citação. Apenas fontes de domínio público ou de livre distribuição são
> ingeridas em texto integral.

Além do manifesto, `frameworks_corpus.jsonl` traz **resumos autorais** (paráfrases citáveis)
dos frameworks — o conhecimento offline que fundamenta o arquiteto mesmo sem rede.

## 2. Pipeline de ingestão (`src/factory/ingest/`)

- **`extract.py`** — `extract_pages()` extrai PDF **preservando a paginação** (para citar a
  página). `extract_text()` continua servindo os anexos de submissão.
- **`chunk.py`** — `chunk_text()`/`chunk_pages()`: chunking com sobreposição, respeitando
  parágrafos/sentenças; cada `Chunk` carrega `page_start`/`page_end` (rastreabilidade).
- **`references.py`** — `ReferenceIngestor`: dirigido pelo manifesto, decide entre `full_text`
  e `reference_only`, baixa PDFs/URLs quando online, aplica metadados de governança
  (`source`, `owner`, `url`, `classification`, `created_at`, `framework`, `locator`) e indexa
  no ChromaDB. Coleções restritas a uma **whitelist**.

## 3. Semeadura

```bash
make seed-arch          # completo: baixa e ingere os PDFs full_text
make seed-arch-offline  # sem rede: corpus curado + cartões de citação
```

Resultado típico: `kb-05-solution-architect` com ~200 chunks (19 resumos + 2 PDFs em texto
integral + ~25 cartões de citação).

## 4. MCP `arch-knowledge` (`scripts/mcp_arch_knowledge_server.py`)

Segue o contrato `specs/architecture/mcp-vector-db-contract.spec.md`.

| Ferramenta | Descrição |
|---|---|
| `arch_search(query, k, framework?)` | Busca semântica **citável** (texto + fonte + página). |
| `arch_sources(domain?)` | Catálogo de fontes (cloud/ai/security/mobile/...). |
| `arch_stats()` | Contagem de chunks por coleção. |
| `arch_ingest_pdf(path/url, ..., allow_write=True)` | Ingere um PDF (write-gated). |
| `arch_ingest_url(url, ..., allow_write=True)` | Ingere uma página web (write-gated). |
| `arch_upsert` / `arch_delete` | Contrato mínimo do vector DB (write-gated). |

**Governança aplicada:** coleções whitelisted (leitura e escrita), escrita exige
`allow_write=True`, respostas de busca sempre citáveis, logs registram coleção/filtros/top_k
(nunca o texto sensível integral).

Wiring por agente em `scripts/gen_mcps.py` → `.claude/mcps/{05,06,12}-*.json`
(`make gen-mcps` regenera).

## 5. Consumo no pipeline (agente 05)

`_solarch_builder` (`src/factory/orchestration/agents/registry.py`) agora:

1. deriva consultas dos drivers (business case, KPIs, jornada, NFRs; +IA/RAG se aplicável);
2. recupera referências de `kb-05-solution-architect` (+ `kb-shared`) e **deduplica**;
3. preenche `applied_frameworks` e `references` (citações) no artefato `solution-architecture`;
4. registra um **ADR** e materializa `app/docs/solution-architecture.md` (estrutura arc42/C4);
5. injeta as referências no prompt do modelo (grounding).

## 6. Como expandir

- Nova fonte: edite `scripts/build_architecture_corpus.py` (manifesto/corpus) e rode
  `make seed-arch`.
- PDF pontual (com permissão): `arch_ingest_pdf("<caminho|url>", "<título>", allow_write=True)`.
- Nova coleção de arquitetura: adicione à whitelist em `src/factory/ingest/references.py`
  (`ALLOWED_COLLECTIONS`) e ao servidor MCP.
