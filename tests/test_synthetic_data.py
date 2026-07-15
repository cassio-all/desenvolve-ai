"""Testes da capacidade de seed sintético / bootstrap de dados da fábrica."""

from __future__ import annotations

import json
from pathlib import Path

from factory.data.synthetic import (
    build_seed_bundle,
    generate_records,
    has_real_data_sources,
    infer_entities,
    records_to_sql,
)
from factory.memory.store import get_store
from factory.orchestration.service import create_project, run


def test_infer_entities_from_reembolso_domain():
    ents = infer_entities({"business_case": "Portal de reembolso de despesa com nota fiscal"})
    assert "solicitacao" in ents
    assert "colaborador" in ents


def test_infer_entities_fallback_default():
    ents = infer_entities({"business_case": "App genérico sem domínio claro"})
    assert ents == ["usuario", "item", "transacao"]


def test_has_real_data_sources_false_by_default():
    assert has_real_data_sources({}) is False
    assert has_real_data_sources({"data_spec": "talvez usemos planilhas"}) is False


def test_has_real_data_sources_true_when_explicit_path():
    assert has_real_data_sources({
        "data_spec": "fonte real no ERP com dump postgres://host/db e arquivo csv",
    }) is True


def test_generate_records_deterministic():
    a = generate_records("usuario", count=3, project_id="prj-a")
    b = generate_records("usuario", count=3, project_id="prj-a")
    c = generate_records("usuario", count=3, project_id="prj-b")
    assert a == b
    assert a != c
    assert a[0]["origem"] == "synthetic"
    assert a[0]["id"] == 1


def test_records_to_sql_contains_inserts():
    rows = generate_records("produto", count=2, project_id="prj-x")
    sql = records_to_sql("produto", rows)
    assert "INSERT INTO produto" in sql
    assert "synthetic" in sql or "origem" in sql


def test_build_seed_bundle_writes_expected_files():
    bundle = build_seed_bundle(
        "prj-test-seed",
        {"business_case": "Sistema de tickets de suporte helpdesk"},
        records_per_entity=5,
    )
    assert bundle["synthetic"] is True
    assert "ticket" in bundle["entities"]
    files = bundle["files"]
    for key in (
        "app/backend/schema.sql",
        "app/backend/seed.sql",
        "app/backend/seed.json",
        "app/backend/data_catalog.json",
        "app/docs/data-seed.md",
    ):
        assert key in files
        assert files[key].strip()
    payload = json.loads(files["app/backend/seed.json"])
    assert payload["catalog"]["total_records"] == 5 * len(bundle["entities"])
    assert "CREATE TABLE" in files["app/backend/schema.sql"]
    assert "INSERT INTO" in files["app/backend/seed.sql"]


def test_pipeline_persists_seed_files():
    """Pipeline completo deve gravar seed no workspace (agentes 06/09)."""
    good = {
        "business_case": (
            "Portal de Reembolsos. Problema: colaboradores perdem horas com planilhas, gerando "
            "retrabalho, impacto e urgência. Estratégia: alinhado a OKR de eficiência e crescimento, "
            "reduzindo risco e melhorando a experiência do cliente com vantagem competitiva. "
            "Proposta de valor: resolve a dor do cliente com solução diferenciada e única para o "
            "negócio. Benefícios: redução de custo, produtividade, receita e qualidade estimados em "
            "30% e em R$. Financeiro: ROI e payback de 6 meses, VPL/NPV positivo, TIR, margem, CAPEX, "
            "OPEX, TCO e orçamento. Viabilidade: tecnologia, stack, API e dados disponíveis, com "
            "processo, equipe e recurso, sem dependência crítica. Riscos: risco regulatório, "
            "compliance, LGPD e segurança, com mitigação, contingência e plano b para adoção. Roadmap: "
            "fases, milestones e cronograma, com owner, governança e responsável, KPI e critério de "
            "sucesso. Evidências: baseado em dados, benchmark, piloto e PoC, entrevista, pesquisa e "
            "histórico, com premissa transparente e fonte."
        ),
        "navigation_spec": (
            "- Login e acesso\n- Escolher, selecionar e preencher formulário\n- Confirmar e "
            "acompanhar status\nMenu, botão, voltar e próximo entre telas e páginas com navegação. "
            "Produto/app/plataforma simples, com foco, MVP mínimo, intuitivo, claro e rápido. MVP "
            "viável na primeira versão com escopo; futuro em fase 2/backlog. Campos: nome, status, "
            "preço, documento, histórico. Trata erro, exceção, campo incompleto, sem acesso e "
            "recusado, com validação e feedback. Usuário: cliente, gestor, operador, admin (persona). "
            "Métrica: conversão, tempo economizado, satisfação e sucesso."
        ),
        "ui_sketches": ["input/home.png"],
        "constraints": {"lgpd": "mascarar dados"},
        "data_spec": "Notas fiscais, colaborador, valores, centro de custo.",
    }
    pid = create_project(good)
    final = run(pid)
    assert final.get("go_live") is True
    ws = Path("data") / "projects" / pid
    assert (ws / "app" / "backend" / "seed.json").is_file()
    assert (ws / "app" / "backend" / "seed.sql").is_file()
    assert (ws / "app" / "backend" / "schema.sql").is_file()
    assert (ws / "app" / "backend" / "data_catalog.json").is_file()
    catalog = json.loads((ws / "app" / "backend" / "data_catalog.json").read_text("utf-8"))
    assert catalog["synthetic"] is True
    assert catalog["total_records"] > 0
    main_py = (ws / "app" / "backend" / "main.py").read_text("utf-8")
    assert "STORE" in main_py
    assert "/v1/" in main_py
    data = next(a["content"] for a in get_store().list_artifacts(pid)
                if a["kind"] == "data-architecture")
    assert "seed" in data
    assert data["entities"]


def test_apply_script_verify_and_demo(monkeypatch):
    """Script de modificação: --verify e geração em projeto."""
    import importlib.util

    root = Path(__file__).resolve().parents[1]
    monkeypatch.chdir(root)
    script = root / "scripts" / "apply_app_data_seeding.py"
    spec = importlib.util.spec_from_file_location("apply_app_data_seeding", script)
    mod = importlib.util.module_from_spec(spec)
    assert spec.loader is not None
    spec.loader.exec_module(mod)

    assert mod.verify_capability() == []

    result = mod.apply_to_project("prj-seed-unit", records=3)
    assert result["catalog"]["total_records"] >= 3
    seed_json = root / "data" / "projects" / "prj-seed-unit" / "app" / "backend" / "seed.json"
    assert seed_json.is_file()
    payload = json.loads(seed_json.read_text("utf-8"))
    assert "data" in payload
