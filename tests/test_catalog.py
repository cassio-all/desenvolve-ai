"""Testes da vitrine curada do Portal de Consumo (catalog).

Curadoria persistida no backend, independente do status do pipeline:
liga/desliga visibilidade, destaque e ordem — só projetos delivered.
"""

from __future__ import annotations

from fastapi.testclient import TestClient

from factory.api.main import app
from factory.config import get_settings
from factory.memory.store import get_store
from factory.orchestration.service import create_project

client = TestClient(app)


def _h() -> dict:
    return {"X-API-Key": get_settings().factory_api_key}


def _deliver(name: str, **catalog) -> str:
    """Cria um projeto e o leva a delivered (com URLs de entregável)."""
    pid = create_project({"name": name, "business_case": f"BC de {name}."})
    get_store().update_project(
        pid, status="delivered", name=name,
        app_url=f"/apps/{pid}/", source_url=f"/api/projects/{pid}/source.zip",
        docs_url=f"/api/projects/{pid}/docs", **catalog)
    return pid


def test_delivered_novo_aparece_na_vitrine():
    pid = _deliver("Portal de Reembolsos")
    ids = [c["id"] for c in client.get("/api/catalog", headers=_h()).json()]
    assert pid in ids


def test_patch_visible_false_some_da_vitrine_publica():
    pid = _deliver("Agenda de Clínicas")
    r = client.patch(f"/api/projects/{pid}/catalog", json={"visible": False}, headers=_h())
    assert r.status_code == 200
    assert r.json()["catalog_visible"] is False
    ids = [c["id"] for c in client.get("/api/catalog", headers=_h()).json()]
    assert pid not in ids


def test_include_hidden_ainda_retorna_ocultos():
    pid = _deliver("Chamados de TI")
    client.patch(f"/api/projects/{pid}/catalog", json={"visible": False}, headers=_h())
    visible_ids = [c["id"] for c in client.get("/api/catalog", headers=_h()).json()]
    hidden_ids = [c["id"] for c in
                  client.get("/api/catalog?include_hidden=true", headers=_h()).json()]
    assert pid not in visible_ids
    assert pid in hidden_ids


def test_featured_sobe_na_ordenacao():
    first = _deliver("Sem destaque", catalog_order=0)
    star = _deliver("Com destaque", catalog_order=99)
    client.patch(f"/api/projects/{star}/catalog", json={"featured": True}, headers=_h())
    ordered = [c["id"] for c in client.get("/api/catalog", headers=_h()).json()]
    # destaque vem antes mesmo com catalog_order maior
    assert ordered.index(star) < ordered.index(first)


def test_patch_em_projeto_nao_delivered_da_409():
    pid = create_project({"name": "Ainda rodando", "business_case": "BC."})
    get_store().update_project(pid, status="running")
    r = client.patch(f"/api/projects/{pid}/catalog", json={"visible": False}, headers=_h())
    assert r.status_code == 409


def test_patch_inexistente_da_404():
    r = client.patch("/api/projects/prj-inexistente/catalog",
                     json={"visible": True}, headers=_h())
    assert r.status_code == 404


def test_auditoria_catalog_updated_presente():
    pid = _deliver("Reserva de Salas")
    client.patch(f"/api/projects/{pid}/catalog", json={"featured": True}, headers=_h())
    events = [a.get("event") for a in get_store().list_audit(pid)]
    assert "catalog_updated" in events


def test_publica_marca_data_ao_tornar_visivel():
    # entregue oculto (sem published_at); ao tornar visível, marca a data de publicação.
    pid = _deliver("Publicação sob demanda", catalog_visible=False)
    assert get_store().get_project(pid).get("catalog_published_at") in (None, "")
    client.patch(f"/api/projects/{pid}/catalog", json={"visible": True}, headers=_h())
    assert get_store().get_project(pid).get("catalog_published_at")
