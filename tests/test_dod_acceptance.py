"""Bateria de aceitação (DoD): 2 projetos distintos entregam produtos distintos e honestos."""

from __future__ import annotations

import io
import zipfile
from pathlib import Path

from factory.codegen.smoke import smoke_e2e
from factory.codegen.verify import check_isolation, divergence, file_ratio
from factory.docs.generator import docs_cite_domain
from factory.memory.store import get_store
from factory.orchestration.service import create_project, run
from factory.packaging.source_zip import build_source_zip

_NAV = ("\nMenu, botão, voltar e próximo entre telas e páginas com navegação. Produto simples, "
        "com foco, MVP mínimo, intuitivo, claro e rápido. MVP viável na primeira versão com "
        "escopo; futuro em fase 2/backlog. Campos: nome, status, valor, data, documento, "
        "histórico. Trata erro, exceção, campo incompleto, sem acesso e recusado, com validação "
        "e feedback. Métrica: conversão, tempo economizado, satisfação e sucesso.")

REEMBOLSO = {
    "business_case": (
        "Portal de Reembolsos corporativos. Problema: colaboradores gastam horas com planilhas "
        "de despesas e o financeiro sofre retrabalho, atraso nas aprovações e falta de "
        "visibilidade — gargalo com urgência e impacto no caixa. Proposta de valor: digitalizar "
        "a solicitação e aprovação de reembolsos num fluxo único e rastreável, diferenciado das "
        "planilhas. Benefícios: reduzir o ciclo de 10 para 2 dias, cortar 30% do custo e elevar "
        "a satisfação. Financeiro: ROI acima de 120%, payback em 6 meses, VPL positivo, TIR, "
        "margem, CAPEX, OPEX, TCO e orçamento controlados. Viabilidade: stack web, API REST e "
        "dados de despesas disponíveis, equipe e recurso, sem dependência crítica. Riscos: LGPD, "
        "compliance fiscal e segurança de anexos, com mitigação, contingência e plano b de "
        "adoção. Roadmap em fases com milestones, cronograma, owner, governança, KPI e critério "
        "de sucesso. Evidências: benchmark, piloto, PoC, entrevistas e histórico, com premissas "
        "e fontes."),
    "navigation_spec": "- Login e acesso\n- Solicitar reembolso\n- Aprovar despesa\n"
    "- Acompanhar status" + _NAV + " Usuário: colaborador, gestor, operador, admin (persona).",
    "data_spec": "Reembolsos, despesas, colaboradores, centros de custo.",
    "constraints": {"lgpd": "mascarar CPF"},
}
AGENDA = {
    "business_case": (
        "Agenda de Clínicas médicas. Problema: pacientes ligam para marcar consultas e a "
        "recepção não enxerga a agenda dos médicos, gerando filas, faltas e horários ociosos — "
        "ineficiência com urgência e impacto na receita. Proposta de valor: paciente agenda, "
        "remarca e confirma a consulta online, com agenda sincronizada, diferenciada do "
        "telefone. Benefícios: reduzir faltas em 30%, aumentar ocupação e melhorar satisfação. "
        "Financeiro: ROI acima de 120%, payback em 6 meses, VPL positivo, TIR, margem, CAPEX, "
        "OPEX, TCO e orçamento controlados. Viabilidade: stack web, API REST e dados de agenda "
        "e especialidades disponíveis, equipe e recurso, sem dependência crítica. Riscos: LGPD "
        "de dados de saúde, compliance sanitário e segurança de prontuário, com mitigação, "
        "contingência e plano b de adoção. Roadmap em fases com milestones, cronograma, owner, "
        "governança, KPI e critério de sucesso. Evidências: benchmark, piloto, PoC, entrevistas "
        "e histórico, com premissas e fontes."),
    "navigation_spec": "- Entrar e acesso\n- Buscar especialidade\n- Escolher horário\n"
    "- Confirmar consulta" + _NAV + " Usuário: paciente, médico, recepcionista, admin (persona).",
    "data_spec": "Consultas, pacientes, médicos, horários, especialidades.",
}


def _deliver(sub: dict) -> dict:
    pid = create_project(sub)
    run(pid)
    ws = Path("data") / "projects" / pid
    arts = {a["kind"]: a["content"] for a in get_store().list_artifacts(pid)}
    front = (ws / "app/frontend/index.html").read_text("utf-8")
    back = (ws / "app/backend/main.py").read_text("utf-8")
    proj = get_store().get_project(pid)
    zipb = build_source_zip(ws, "produto", proj["name"], pid)
    return {"pid": pid, "ws": ws, "proj": proj, "arts": arts, "front": front, "back": back,
            "zip": zipb, "smoke": smoke_e2e(ws)}


def _assert_product(r: dict) -> None:
    arts = r["arts"]
    entity = arts["data-architecture"]["entities"][0]
    # A — funcional
    assert r["proj"]["status"] == "delivered"
    assert r["smoke"]["ok"], r["smoke"]["failures"]
    assert "fetch(API" in r["front"]                       # UI chama API real
    # B — distinção da fábrica
    assert check_isolation({"i.html": r["front"], "m.py": r["back"]})["ok"]
    # C — código-fonte
    names = zipfile.ZipFile(io.BytesIO(r["zip"])).namelist()
    for suffix in ("app/frontend/index.html", "app/backend/main.py", "app/serve.py", "/README.md"):
        assert any(n.endswith(suffix) for n in names)
    assert any("/app/tests/" in n for n in names) and any("/specs/" in n for n in names)
    assert not any(("src/factory" in n or "/.claude/" in n or n.endswith(".pyc")) for n in names)
    zip_txt = "\n".join(zipfile.ZipFile(io.BytesIO(r["zip"])).read(n).decode("utf-8", "ignore")
                        for n in names).lower()
    assert entity in zip_txt                               # identificador do domínio no pacote
    # D — documentação específica
    ops = arts["api-contract"].get("operations", [])
    docs = {f"app/docs/{n}": (r["ws"] / "app/docs" / n).read_text("utf-8")
            for n in ("navegacao.md", "api.md") if (r["ws"] / "app/docs" / n).is_file()}
    assert docs_cite_domain(docs, arts["ux-design"]["screens"], ops)["ok"]
    overview = (r["ws"] / "app/docs/overview.md").read_text("utf-8").lower()
    assert "fábrica" not in overview and "gerado pelo agente" not in overview
    # E — governança honesta
    qa = arts["test-report"]
    assert qa["executed"] is True and qa["verdict"] == "passed" and qa["cases_failed"] == 0
    rev = arts["review-report"]
    assert rev["go_live"] is True
    assert all(rev["mandatory_fidelity"].values())
    assert rev["faithful"] is False and "não-fiel" in rev["decision"]   # G6: offline honesto


def test_dod_two_distinct_projects_deliver_distinct_products():
    a = _deliver(REEMBOLSO)
    b = _deliver(AGENDA)
    _assert_product(a)
    _assert_product(b)

    # Projeto A ≠ Projeto B (telas, entidades, tema e docs divergem).
    ent_a = a["arts"]["data-architecture"]["entities"]
    ent_b = b["arts"]["data-architecture"]["entities"]
    assert set(ent_a).isdisjoint(ent_b), (ent_a, ent_b)
    dv = divergence(a["front"], b["front"], a["back"], b["back"])
    assert dv["distinct"] is True
    overview_ratio = file_ratio(
        (a["ws"] / "app/docs/overview.md").read_text("utf-8"),
        (b["ws"] / "app/docs/overview.md").read_text("utf-8"))
    assert overview_ratio < 0.6, overview_ratio
