"""Testes da API de Administração das bases RAG (auth, CRUD, whitelist, ingestão)."""

from fastapi.testclient import TestClient

from factory.api.main import app
from factory.config import get_settings
from factory.memory.agent_memory import AgentMemory

client = TestClient(app)


def _h() -> dict:
    return {"X-API-Key": get_settings().factory_api_key}


def test_admin_requires_auth():
    assert client.get("/api/admin/rag/collections").status_code == 401
    assert client.post("/api/admin/rag/collections/kb-shared/documents",
                       data={"text": "x"}).status_code == 401


def test_collections_listadas_da_whitelist():
    r = client.get("/api/admin/rag/collections", headers=_h())
    assert r.status_code == 200
    names = {c["name"] for c in r.json()}
    assert "kb-shared" in names
    assert "kb-05-solution-architect" in names
    assert all(c["name"].startswith("kb-") for c in r.json())


def test_crud_reflete_na_busca_do_agente():
    col = "kb-shared"
    r = client.post(f"/api/admin/rag/collections/{col}/documents", headers=_h(),
                    data={"text": "Arquitetura hexagonal com ports and adapters no backend.",
                          "metadata": '{"source":"Clean Arch","author":"R. Martin"}'})
    assert r.status_code == 200
    doc_id = r.json()["ids"][0]

    # Listagem/busca encontra o documento recém-criado.
    r = client.get(f"/api/admin/rag/collections/{col}/documents", headers=_h(),
                   params={"q": "hexagonal"})
    assert r.json()["total"] >= 1

    # A busca RAG do agente reflete imediatamente a alteração (mesmo singleton de vetor).
    hits = AgentMemory("shared", "_").kb_search(col, "hexagonal", 3)
    assert hits and hits[0]["id"] == doc_id

    # Detalhe preserva os metadados de citação.
    r = client.get(f"/api/admin/rag/documents/{col}/{doc_id}", headers=_h())
    assert r.status_code == 200
    assert r.json()["meta"]["source"] == "Clean Arch"

    # Update (upsert pelo mesmo id).
    r = client.put(f"/api/admin/rag/collections/{col}/documents/{doc_id}", headers=_h(),
                   data={"text": "Texto atualizado sobre arquitetura hexagonal.", "metadata": "{}"})
    assert r.status_code == 200

    # Delete e confirmação de ausência.
    r = client.delete(f"/api/admin/rag/collections/{col}/documents/{doc_id}", headers=_h())
    assert r.status_code == 200 and r.json()["deleted"] == 1
    assert client.get(f"/api/admin/rag/documents/{col}/{doc_id}", headers=_h()).status_code == 404


def test_whitelist_rejeita_colecao_desconhecida():
    r = client.post("/api/admin/rag/collections/kb-hacker/documents", headers=_h(),
                    data={"text": "conteúdo"})
    assert r.status_code == 404


def test_texto_vazio_e_rejeitado():
    r = client.post("/api/admin/rag/collections/kb-shared/documents", headers=_h(),
                    data={"text": "   "})
    assert r.status_code == 400


def test_ingestao_de_markdown_gera_chunks():
    r = client.post("/api/admin/rag/collections/kb-shared/ingest", headers=_h(),
                    files={"files": ("nota.md",
                                     "# Título\nConteúdo de teste suficiente para a ingestão RAG.",
                                     "text/markdown")})
    assert r.status_code == 200
    assert r.json()["chunks"] >= 1


def test_metadata_json_invalido_e_rejeitado():
    r = client.post("/api/admin/rag/collections/kb-shared/documents", headers=_h(),
                    data={"text": "conteúdo", "metadata": "{isso não é json}"})
    assert r.status_code == 400
