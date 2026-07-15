"""Testes do gerador de documentação do produto (domínio-específica) — FASE 5."""

from __future__ import annotations

from pathlib import Path

from fastapi.testclient import TestClient

from factory.api.main import app
from factory.codegen.verify import file_ratio
from factory.config import get_settings
from factory.docs.generator import build_docs, docs_cite_domain
from factory.memory.store import get_store
from factory.orchestration.service import create_project

client = TestClient(app)


def _h() -> dict:
    return {"X-API-Key": get_settings().factory_api_key}


def _artifacts(entity: str, screen: str, path: str) -> dict:
    return {
        "data-architecture": {"entities": [entity], "domain_model": {"entities": [
            {"name": entity, "label": entity.capitalize(), "fields": [
                {"name": "valor", "type": "number", "required": True}],
             "rules": ["valor deve ser maior que zero"]}]}},
        "api-contract": {"operations": [
            {"operationId": f"list{entity.capitalize()}s", "method": "GET", "path": path}],
         "endpoints": [path]},
        "ux-design": {"screens": [
            {"id": "s1", "name": screen, "kind": "list", "route": "/", "purpose": "listar",
             "primary_actions": ["ver"], "forms": [], "api_calls": [
                 {"method": "GET", "path": path}], "error_states": ["erro"]}]},
        "business-analysis": {"jobs_to_be_done": [f"gerir {entity}"], "kpis": [
            {"name": "tempo de ciclo", "target": "reduzir"}], "actors": ["gestor"],
            "pain_points": ["processo manual"], "business_rules": [
                {"id": "BR-01", "when": f"um {entity} é criado", "then": "valor > 0",
                 "entity": entity, "testable": True}]},
    }


REEMBOLSO = _artifacts("reembolso", "Solicitar reembolso", "/v1/reembolsos")
AGENDAMENTO = _artifacts("consulta", "Agendar consulta", "/v1/consultas")


def test_build_docs_product_structure_and_domain_language():
    tree = build_docs("Portal de Reembolsos", {"business_case": "Reembolso sem planilha."},
                      REEMBOLSO)
    for f in ("README.md", "overview.md", "navegacao.md", "modelo-de-dados.md",
              "api.md", "regras-de-negocio.md", "como-rodar.md"):
        assert f"app/docs/{f}" in tree
    # Docs no vocabulário do domínio; não descrevem a fábrica como produto.
    joined = "\n".join(tree.values())
    assert "reembolso" in joined.lower()
    assert "Solicitar reembolso" in tree["app/docs/navegacao.md"]
    assert "/v1/reembolsos" in tree["app/docs/api.md"]
    assert "gerado pela fábrica" not in joined.lower()
    assert "23 seções" not in joined


def test_docs_cite_domain_gate():
    tree = build_docs("Reembolsos", {"business_case": "x"}, REEMBOLSO)
    cite = docs_cite_domain(tree, REEMBOLSO["ux-design"]["screens"],
                            REEMBOLSO["api-contract"]["operations"])
    assert cite["ok"] is True
    assert cite["screens_cited"] >= 1 and cite["ops_cited"] >= 1


def test_docs_differ_between_projects():
    a = build_docs("Portal de Reembolsos", {"business_case": "Reembolso de despesas."}, REEMBOLSO)
    b = build_docs("Agenda de Clínicas", {"business_case": "Agendamento de consultas."}, AGENDAMENTO)
    # A seção de conteúdo principal (overview) diverge bastante; as demais não são idênticas.
    assert file_ratio(a["app/docs/overview.md"], b["app/docs/overview.md"]) < 0.6
    assert a["app/docs/navegacao.md"] != b["app/docs/navegacao.md"]
    assert a["app/docs/modelo-de-dados.md"] != b["app/docs/modelo-de-dados.md"]
    assert a["app/docs/api.md"] != b["app/docs/api.md"]


def test_docs_hub_and_regenerate():
    pid = create_project({"name": "Portal Docs", "business_case": "Documentação de teste.",
                          "navigation_spec": "Login\nFormulário"})
    store = get_store()
    store.update_project(pid, status="delivered", name="Portal Docs")
    for kind, aid, content in [
        ("data-architecture", "06-data-architect", REEMBOLSO["data-architecture"]),
        ("api-contract", "07-api-designer", REEMBOLSO["api-contract"]),
        ("ux-design", "03-uiux", REEMBOLSO["ux-design"]),
        ("business-analysis", "04-business-analyst", REEMBOLSO["business-analysis"]),
        ("deploy", "11-devsecops", {"app_url": f"/apps/{pid}/"}),
    ]:
        store.add_artifact({"project_id": pid, "agent_id": aid, "kind": kind,
                            "path": "", "content": content})

    r = client.post(f"/api/projects/{pid}/docs/regenerate", headers=_h())
    assert r.status_code == 200, r.text
    assert r.json()["files"] >= 6

    ws = Path("data") / "projects" / pid
    assert (ws / "app" / "docs" / "overview.md").is_file()
    assert (ws / "app" / "docs" / "api.md").is_file()

    hub = client.get(f"/api/projects/{pid}/docs", headers=_h())
    assert hub.status_code == 200
    assert "Documentação" in hub.text
    assert "overview.md" in hub.text or "Visão geral" in hub.text

    doc = client.get(f"/api/projects/{pid}/docs/api.md", headers=_h())
    assert doc.status_code == 200
    assert "/v1/reembolsos" in doc.text
