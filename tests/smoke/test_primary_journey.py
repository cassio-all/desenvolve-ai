"""Smoke test da jornada principal da fábrica (redesign §24).

Exercita, em processo e offline (sem infra externa), a jornada mínima obrigatória:

  1. a aplicação inicia e o health check responde;
  2. um projeto é criado e um business case é submetido;
  3. uma referência visual (fixture) é associada;
  4. o fluxo de geração (12 agentes) inicia e evolui o status;
  5. os artefatos mínimos são produzidos (specs, openapi, app, docs);
  6. uma operação de backend persiste e recupera o projeto (GET /api/projects/{id});
  7. o OpenAPI gerado está acessível e é válido (3.x, com operationId);
  8. os logs não apresentam erro crítico (pipeline sem exceção; status=delivered).

Retorna exit code != 0 (via pytest) quando qualquer etapa obrigatória falha.
Determinístico: usa o mesmo `GOOD` de tests/test_pipeline.py, comprovadamente aprovado
nos scorecards do Intake (corte 80%) e entregue pelo pipeline offline.
"""
from __future__ import annotations

import json
import os
from pathlib import Path

os.environ.setdefault("FACTORY_OFFLINE", "true")

from fastapi.testclient import TestClient  # noqa: E402

from factory.api.main import app  # noqa: E402
from factory.config import get_settings  # noqa: E402
from factory.memory.store import get_store  # noqa: E402
from factory.orchestration.service import create_project, run  # noqa: E402

# Header de autenticação da API Management (deps.require_api_key aceita X-API-Key == chave).
_AUTH = {"X-API-Key": get_settings().factory_api_key}

# Business case + navegação comprovadamente aprovados (>= 80% nos dois scorecards).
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
    "ui_sketches": ["input/home.png"],          # referência visual / fixture (etapa 3)
    "constraints": {"lgpd": "mascarar dados"},
    "data_spec": "Notas fiscais, colaborador, valores, centro de custo.",
}


def test_health_check_responds():
    """Etapa 1 — health check responde 200."""
    client = TestClient(app)
    res = client.get("/healthz")
    assert res.status_code == 200, res.text


def test_primary_journey_delivers_and_persists():
    """Etapas 2–8 — submissão → pipeline → entrega → persistência → OpenAPI válido."""
    client = TestClient(app)

    # 2–4: cria projeto, submete business case + navegação + referência visual, roda o pipeline.
    project_id = create_project(GOOD)
    final = run(project_id)

    # 4–5: o status evoluiu para entregue e os 12 agentes produziram artefato.
    assert final.get("go_live") is True, f"pipeline não entregou: {final.get('block_reason')}"
    agent_kinds = {a["agent_id"] for a in final["artifacts"]}
    assert len(agent_kinds) == 12, f"esperado 12 agentes, veio {sorted(agent_kinds)}"
    store = get_store()
    assert store.get_project(project_id)["status"] == "delivered"

    # 5: artefatos mínimos materializados no workspace do projeto.
    ws = Path("data") / "projects" / project_id
    for rel in ("specs/business-case.md", "specs/ui-navigation.md", "specs/data-spec.md",
                "specs/api-contract.md", "specs/openapi.json", "specs/domain-model.json",
                "app/backend/main.py", "app/backend/seed.json"):
        assert (ws / rel).is_file(), f"artefato ausente: {rel}"

    # 6: persistência — a API recupera o projeto e seus artefatos (backend persiste/recupera).
    res = client.get(f"/api/projects/{project_id}", headers=_AUTH)
    assert res.status_code == 200, res.text
    body = res.json()
    assert body["status"] == "delivered"
    assert body["artifacts"], "nenhum artefato retornado pela API"

    # 7: OpenAPI gerado acessível e válido (3.x, com operationId).
    openapi = json.loads((ws / "specs" / "openapi.json").read_text("utf-8"))
    assert openapi["openapi"].startswith("3."), f"versão OpenAPI inválida: {openapi.get('openapi')}"
    has_operation_id = any(
        "operationId" in op
        for path in openapi["paths"].values()
        for op in path.values()
        if isinstance(op, dict)
    )
    assert has_operation_id, "OpenAPI sem operationId"

    # 8: entrega inclui URLs de app, source e docs (fluxo frontend-backend concluído).
    assert final.get("app_url", "").startswith("/apps/")
    assert final.get("source_url", "").endswith("/source.zip")
    assert final.get("docs_url", "").endswith("/docs")
