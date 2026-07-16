"""Valida os artefatos gerados contra os JSON Schemas de specs/contracts/ (redesign §21)
e o contrato OpenAPI canônico em YAML (§16 / ADR-003)."""

from __future__ import annotations

import json
from pathlib import Path

import pytest
import yaml

from factory.contracts.validation import load_schema, validate_json
from factory.orchestration.service import create_project, run

REPO = Path(__file__).resolve().parents[1]
CONTRACTS = REPO / "specs" / "contracts"

GOOD = {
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
    "data_spec": "Notas fiscais, colaborador, valores, centro de custo.",
    "constraints": {"lgpd": "mascarar dados"},
}

# artefato (relativo ao projeto) → schema em specs/contracts/
ARTIFACT_SCHEMAS = {
    "artifacts/navigation-graph.json": "navigation-graph.schema.json",
    "specs/domain-model.json": "entity-catalog.schema.json",
    "artifacts/app-contract.json": "app-contract.schema.json",
    "artifacts/04-ba-rules.json": "business-rules.schema.json",
}


@pytest.fixture(scope="module")
def delivered_ws() -> Path:
    pid = create_project(dict(GOOD))
    final = run(pid)
    assert final.get("go_live") is True, final.get("block_reason")
    return REPO / "data" / "projects" / pid


def test_schemas_are_well_formed():
    """Cada schema em specs/contracts/ é JSON válido com $schema/type/title."""
    schemas = list(CONTRACTS.glob("*.schema.json"))
    assert schemas, "nenhum schema em specs/contracts/"
    for s in schemas:
        d = json.loads(s.read_text(encoding="utf-8"))
        assert d.get("$schema") and d.get("type") and d.get("title"), s.name


def test_validator_rejects_bad_data():
    """O validador (fallback stdlib ou jsonschema) reprova dados que violam o schema."""
    schema = load_schema("navigation-graph.schema.json")
    bad = {"navigation_mode": "designed", "entry": "", "screens": [], "transitions": [],
           "happy_path": []}
    assert validate_json(bad, schema), "esperava erros de validação para grafo inválido"
    assert validate_json({}, schema), "objeto vazio deveria falhar (required)"


@pytest.mark.parametrize("rel,schema_name", ARTIFACT_SCHEMAS.items())
def test_generated_artifact_matches_schema(delivered_ws, rel, schema_name):
    """O artefato gerado valida contra seu JSON Schema (§21)."""
    path = delivered_ws / rel
    assert path.is_file(), f"artefato ausente: {rel}"
    schema = load_schema(schema_name)
    data = json.loads(path.read_text(encoding="utf-8"))
    errors = validate_json(data, schema)
    assert not errors, f"{rel} inválido: " + "; ".join(errors[:5])


def test_openapi_yaml_canonical(delivered_ws):
    """O contrato canônico specs/api/openapi.yaml existe, é 3.x e equivale ao .json (ADR-003)."""
    yaml_path = delivered_ws / "specs" / "api" / "openapi.yaml"
    json_path = delivered_ws / "specs" / "openapi.json"
    assert yaml_path.is_file(), "specs/api/openapi.yaml (canônico) ausente"
    oa_yaml = yaml.safe_load(yaml_path.read_text(encoding="utf-8"))
    oa_json = json.loads(json_path.read_text(encoding="utf-8"))
    assert oa_yaml["openapi"].startswith("3."), oa_yaml.get("openapi")
    # YAML canônico e JSON gerado descrevem o MESMO contrato (mesmas operações).
    assert set(oa_yaml["paths"]) == set(oa_json["paths"])
