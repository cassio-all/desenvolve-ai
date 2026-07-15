"""Testes do pipeline de conhecimento de arquitetura (chunking + ingestão de referência).

Usam o backend vetorial in-process (naive) — não exigem ChromaDB no ar.
"""

from factory.ingest.chunk import chunk_pages, chunk_text
from factory.ingest.references import ReferenceIngestor, clean_meta, html_to_text
from factory.memory.vector import VectorMemory


def _naive_vec() -> VectorMemory:
    vec = VectorMemory()
    vec._client = None  # força o índice in-process (sem depender do Chroma)
    return vec


def test_chunk_text_splits_long_and_keeps_short():
    assert chunk_text("curto demais") == ["curto demais"]
    long = (". ".join(f"sentença número {i} sobre arquitetura de solução" for i in range(200)))
    chunks = chunk_text(long, max_chars=400, overlap=40)
    assert len(chunks) > 3
    assert all(len(c) <= 500 for c in chunks)  # janela + folga da sobreposição


def test_chunk_pages_preserves_page_reference():
    pages = [(1, "Alpha " * 120), (2, "Bravo " * 120), (3, "Charlie " * 120)]
    chunks = chunk_pages(pages, max_chars=300, overlap=30)
    assert chunks, "deveria gerar chunks"
    # Todo chunk cita a página de origem (governança do contrato do vector DB).
    assert all(c.page_start >= 1 and c.page_end >= c.page_start for c in chunks)
    assert max(c.page_end for c in chunks) <= 3
    assert {c.page_start for c in chunks} & {1, 2, 3}


def test_clean_meta_flattens_for_chroma():
    m = clean_meta({"a": ["x", "y"], "b": None, "c": 3, "d": "ok", "e": ""})
    assert m == {"a": "x, y", "c": 3, "d": "ok"}  # listas achatadas, nulos/vazios removidos


def test_html_to_text_strips_tags():
    txt = html_to_text("<h1>Arquitetura</h1><p>camadas &amp; eventos</p><script>x=1</script>")
    assert "Arquitetura" in txt and "camadas & eventos" in txt
    assert "script" not in txt.lower()


def test_ingestor_rejects_non_whitelisted_collection():
    try:
        ReferenceIngestor("kb-qualquer-coisa", vec=_naive_vec())
    except ValueError as exc:
        assert "whitelist" in str(exc)
    else:  # pragma: no cover
        raise AssertionError("deveria rejeitar coleção fora da whitelist")


def test_ingest_corpus_record_indexes_and_is_searchable():
    vec = _naive_vec()
    ing = ReferenceIngestor("kb-05-solution-architect", vec=vec)
    rep = ing.ingest_corpus_record({
        "id": "corpus::test", "source_title": "C4 model", "owner": "Simon Brown",
        "framework": "C4", "url": "https://c4model.com",
        "text": "O modelo C4 documenta arquitetura em contexto, contêineres, componentes e código.",
    })
    assert rep.mode == "full_text" and rep.chunks >= 1
    hits = vec.search("kb-05-solution-architect", "contêineres e componentes C4", k=3)
    assert hits and hits[0]["meta"].get("framework") == "C4"
    assert hits[0]["meta"].get("classification") == "public"  # governança preenchida


def test_reference_only_indexes_citation_card_without_full_text():
    vec = _naive_vec()
    ing = ReferenceIngestor("kb-05-solution-architect", vec=vec)
    rep = ing.ingest_source({
        "id": "ref::togaf", "source_title": "TOGAF", "owner": "The Open Group",
        "framework": "TOGAF", "type": "ref", "ingestion": "reference_only",
        "url": "https://www.opengroup.org", "topics": ["adm"],
    }, allow_network=False)
    assert rep.mode == "reference_only" and rep.chunks == 1


def test_data_architect_collection_is_whitelisted():
    # A base do agente 06 (dados/IA) deve ser aceita para ingestão de referência.
    vec = _naive_vec()
    ing = ReferenceIngestor("kb-06-data-architect", vec=vec)
    rep = ing.ingest_corpus_record({
        "id": "corpus::data-mesh", "source_title": "Data Mesh Principles",
        "owner": "Zhamak Dehghani", "framework": "Data Mesh",
        "url": "https://martinfowler.com/articles/data-mesh-principles.html",
        "text": "Data Mesh: propriedade por domínio, dados como produto, plataforma self-serve "
                "e governança computacional federada.",
    })
    assert rep.mode == "full_text" and rep.chunks >= 1
    hits = vec.search("kb-06-data-architect", "governança federada e dados como produto", k=3)
    assert hits and hits[0]["meta"].get("framework") == "Data Mesh"
