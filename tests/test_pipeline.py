"""Testes de ponta-a-ponta do pipeline dos 12 agentes."""

from pathlib import Path

from factory.memory.store import get_store
from factory.orchestration.service import create_project, run

# Sem "name": o Intake deve sugerir um a partir do business case.
# Comprehensivo o suficiente para passar nos dois scorecards (corte 80%) em modo automático.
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
    "ui_sketches": ["input/home.png"],
    "constraints": {"lgpd": "mascarar dados"},
    "data_spec": "Notas fiscais, colaborador, valores, centro de custo.",
}

WEAK = {
    "name": "Ideia vaga",
    "business_case": "Fazer um app.",
    "navigation_spec": "",
    "ui_sketches": [],
}


def test_pipeline_delivers_good_project():
    pid = create_project(GOOD)
    final = run(pid)
    assert final.get("go_live") is True
    assert final.get("app_url", "").startswith("/apps/")
    assert final.get("source_url", "").endswith("/source.zip")
    assert final.get("docs_url", "").endswith("/docs")
    # Todos os 12 agentes produziram artefato.
    kinds = {a["agent_id"] for a in final["artifacts"]}
    assert len(kinds) == 12
    assert get_store().get_project(pid)["status"] == "delivered"
    # Docs do produto (domínio-específicas) materializadas no Go-Live.
    ws = Path("data") / "projects" / pid
    assert (ws / "app" / "docs" / "overview.md").is_file()
    assert (ws / "app" / "docs" / "api.md").is_file()
    assert (ws / "app" / "docs" / "navegacao.md").is_file()
    assert (ws / "app" / "backend" / "main.py").is_file()
    assert (ws / "app" / "backend" / "seed.json").is_file()
    overview = (ws / "app" / "docs" / "overview.md").read_text("utf-8")
    assert "## Entidades do domínio" in overview
    assert "colaborador" in overview.lower()          # cita o domínio real do BC


def test_pm_persists_generated_specs():
    pid = create_project(GOOD)
    run(pid)
    ws = Path("data") / "projects" / pid
    assert (ws / "specs" / "business-case.md").is_file()
    assert (ws / "specs" / "ui-navigation.md").is_file()
    assert (ws / "specs" / "data-spec.md").is_file()
    assert (ws / "specs" / "api-contract.md").is_file()
    pm = next(a["content"] for a in get_store().list_artifacts(pid)
              if a["kind"] == "skills-plan")
    assert "generate_spec" in pm
    assert pm["generate_spec"]["files"]


def test_pipeline_materializes_domain_contract_artifacts():
    import json
    pid = create_project(GOOD)
    run(pid)
    ws = Path("data") / "projects" / pid
    # Artefatos estruturados por projeto (contrato §4 do plano).
    assert (ws / "artifacts" / "03-ux-journey.json").is_file()
    assert (ws / "artifacts" / "04-ba-rules.json").is_file()
    assert (ws / "specs" / "domain-model.json").is_file()
    assert (ws / "specs" / "openapi.json").is_file()
    dm = json.loads((ws / "specs" / "domain-model.json").read_text("utf-8"))
    assert dm["entities"] and dm["entities"][0]["fields"]
    oa = json.loads((ws / "specs" / "openapi.json").read_text("utf-8"))
    assert oa["openapi"].startswith("3.")
    # OpenAPI traz operationId nas operações de coleção.
    assert any("operationId" in op for path in oa["paths"].values()
               for op in path.values() if isinstance(op, dict))


def test_intake_suggests_project_name():
    pid = create_project(GOOD)  # submetido sem nome
    assert get_store().get_project(pid)["name"] == "Avaliando business case…"
    run(pid)
    project = get_store().get_project(pid)
    intake = next(a["content"] for a in get_store().list_artifacts(pid)
                  if a["kind"] == "intake-assessment")
    assert intake["is_business_case"] is True
    assert intake["suggested_name"]
    # O nome sugerido pelo Intake vira o nome oficial do projeto.
    assert project["name"] == intake["suggested_name"]
    assert project["name"] != "Avaliando business case…"


def test_intake_blocks_weak_project():
    pid = create_project(WEAK)
    final = run(pid)
    assert final.get("blocked") is True
    assert "informa" in final.get("block_reason", "").lower() or final.get("block_reason")
    # Bloqueado no Intake: nenhum agente de engenharia rodou.
    kinds = {a["agent_id"] for a in final.get("artifacts", [])}
    assert "08-frontend-dev" not in kinds
    assert get_store().get_project(pid)["status"] == "blocked"


def test_qa_executed_and_reviewer_marks_non_faithful_offline():
    pid = create_project(GOOD)
    run(pid)
    arts = {a["kind"]: a["content"] for a in get_store().list_artifacts(pid)}
    # QA executou de verdade (veredito por resultado real, não hardcoded).
    qa = arts["test-report"]
    assert qa.get("executed") is True
    assert qa["verdict"] == "passed"
    assert qa["cases_total"] >= 4 and qa["cases_failed"] == 0
    # Reviewer: fidelidade obrigatória ok → entrega; mas offline é 'não-fiel' (G6).
    rev = arts["review-report"]
    assert rev["go_live"] is True
    assert rev["faithful"] is False
    assert "não-fiel" in rev["decision"]
    assert rev["mandatory_fidelity"]["backend_implementa_openapi"] is True
    assert rev["mandatory_fidelity"]["front_distinto_da_fabrica"] is True
    # ADR-005 C5 — estados de entrega honestos: estrutural ok, mas NÃO fiel ao domínio.
    assert rev["structural_ok"] is True
    assert rev["domain_faithful"] is False
    assert rev["delivery_state"] == "delivered_demo"
    assert rev["go_live_faithful"] is False
    assert "GO-LIVE aprovado" not in rev["decision"]        # demo não anuncia go-live fiel


def test_generated_ci_is_honest():
    pid = create_project(GOOD)
    run(pid)
    ci = (Path("data") / "projects" / pid / "app" / "ci.yml").read_text("utf-8")
    assert "pytest" in ci                                 # gate obrigatório real
    assert "gitleaks-action" in ci                        # scan de segredos real
    assert "bandit" in ci and "pip-audit" in ci           # SAST/SCA reais
    # Sem `echo` fingindo que um scan passou.
    for fake in ('echo "gitleaks', 'echo "semgrep', 'echo "trivy', 'echo "checkov',
                 'echo "cosign', 'echo "syft'):
        assert fake not in ci


def test_pm_blocks_needs_input_when_specs_incomplete():
    # Modo user_provided mas SEM telas → navegação é obrigatória e o PM bloqueia em
    # needs_input; a engenharia (08+) não roda. (No modo designed, nav vazia seria válida.)
    sub = {
        "business_case": ("Portal de Reembolsos. Problema: colaboradores perdem horas com "
                          "planilhas manuais e há retrabalho no financeiro ao aprovar as "
                          "despesas dos times, sem visibilidade nem rastreabilidade."),
        "navigation_spec": "",
        "navigation_mode": "user_provided",
        "data_spec": "reembolso, colaborador",
        "user_approved": True,
    }
    pid = create_project(sub)
    final = run(pid)
    assert final.get("blocked") is True
    assert get_store().get_project(pid)["status"] == "needs_input"
    assert "navega" in final.get("block_reason", "").lower()
    kinds = {a["agent_id"] for a in final.get("artifacts", [])}
    assert "02-project-manager" in kinds   # PM rodou e produziu artefato
    assert "08-frontend-dev" not in kinds  # engenharia não rodou


def test_audit_trail_recorded():
    pid = create_project(GOOD)
    run(pid)
    audit = get_store().list_audit(pid)
    assert any(e["event"] == "model_call" for e in audit)
