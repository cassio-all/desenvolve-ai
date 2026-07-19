"""Execução assíncrona real por ondas (asyncio + to_thread) — testes 1–8 da spec.

Prova paralelismo de agentes independentes, dependências explícitas via `reads`, gates,
tratamento de falha (nunca preso em running) e guarda de dupla execução.
"""

from __future__ import annotations

import asyncio
import threading
import time

from factory.orchestration.agents import AGENTS
from factory.orchestration.agents.registry import AGENTS_BY_ID
from factory.orchestration.graph import compute_waves, run_project_async
from factory.orchestration.router import RouteResult
from factory.memory.store import get_store
from factory.orchestration.service import create_project, run

RICH_BC = (
    "Problema, dor, impacto e urgencia no reembolso. Estrategia, OKR, crescimento, "
    "eficiencia, risco, vantagem competitiva, valor, resolve, solucao, diferenciada, cliente, "
    "negocio, reducao de custo, produtividade, receita, qualidade, 30%, R$, ROI, payback, VPL, "
    "TIR, margem, CAPEX, OPEX, TCO, orcamento, tecnologia, stack, dados, processo, equipe, "
    "dependencia, LGPD, seguranca, mitigacao, contingencia, adocao, fase, milestone, roadmap, "
    "owner, governanca, KPI, criterio de sucesso, benchmark, piloto, PoC, entrevista, hipotese, "
    "premissa, transparente, fonte."
)


def _designed(**extra) -> str:
    return create_project({"business_case": RICH_BC, "navigation_spec": "",
                           "navigation_mode": "designed", "auto_cutoff": True,
                           "data_spec": "Reembolsos, despesas, colaboradores.", **extra})


class _FakeRouter:
    """Router falso: registra a janela [start,end] de cada agente e dorme `delay`s.
    Se `fail_agent` for dado, levanta ao ser chamado por aquele agente (testa falha)."""

    def __init__(self, delay: float = 0.0, fail_agent: str | None = None) -> None:
        self.delay = delay
        self.fail_agent = fail_agent
        self.calls: dict[str, tuple[float, float]] = {}
        self._lock = threading.Lock()

    def route(self, *, agent_id, project_id, system, prompt, policy=None, max_tokens=1200):
        if agent_id == self.fail_agent:
            raise RuntimeError(f"falha simulada em {agent_id}")
        start = time.perf_counter()
        if self.delay:
            time.sleep(self.delay)
        end = time.perf_counter()
        with self._lock:
            self.calls[agent_id] = (start, end)
        return RouteResult(text="analise simulada", model="fake", provider="fake",
                           tokens_in=1, tokens_out=1, cost_usd=0.0, latency_ms=0,
                           status="ok", attempts=["fake"])


# --- 1 -------------------------------------------------------------------- #
def test_pipeline_bom_entrega_12_artefatos():
    pid = _designed()
    final = run(pid)
    assert get_store().get_project(pid)["status"] == "delivered"
    assert final.get("go_live") is True
    kinds = {a["kind"] for a in get_store().list_artifacts(pid)}
    assert len(kinds) == 12
    assert final.get("completed_stages") == [a.id for a in AGENTS]


# --- 2 -------------------------------------------------------------------- #
def test_projeto_fraco_bloqueia_no_intake():
    pid = create_project({"business_case": "Fazer um app.", "auto_cutoff": True})
    run(pid)
    assert get_store().get_project(pid)["status"] in ("blocked", "needs_input")
    kinds = {a["kind"] for a in get_store().list_artifacts(pid)}
    assert kinds == {"intake-assessment"}          # não avançou além do Intake


# --- 3 -------------------------------------------------------------------- #
def test_pm_bloqueia_specs_incompletas():
    # user_provided sem telas + BC ok via override → PM bloqueia em needs_input.
    pid = create_project({
        "business_case": ("Portal de Reembolsos. Problema: colaboradores perdem horas com "
                          "planilhas manuais e o financeiro faz retrabalho ao aprovar."),
        "navigation_spec": "", "navigation_mode": "user_provided",
        "data_spec": "reembolso, colaborador", "user_approved": True})
    run(pid)
    assert get_store().get_project(pid)["status"] == "needs_input"
    kinds = {a["kind"] for a in get_store().list_artifacts(pid)}
    assert "08-frontend-dev" not in {a["agent_id"] for a in get_store().list_artifacts(pid)}
    assert "frontend-app" not in kinds


# --- 4 -------------------------------------------------------------------- #
def test_ondas_respeitam_dependencias_e_paralelismo():
    # Agentes independentes caem na mesma onda; dependências reais são respeitadas. O BA (04)
    # consome ux-design (03), então roda em onda POSTERIOR (antes rodava junto e lia telas
    # vazias — corrigido pelo `reads` fiel).
    waves = compute_waves(AGENTS)
    ids = [[s.id for s in w] for w in waves]
    wave_of = {s.id: i for i, w in enumerate(waves) for s in w}
    assert ["08-frontend-dev", "09-backend-dev"] in ids       # engenharia em paralelo
    assert wave_of["04-business-analyst"] > wave_of["03-uiux"]  # 04 depende de 03 (ux-design)
    assert ids[0] == ["01-intake"] and ids[-1] == ["12-reviewer"]


# --- 5 -------------------------------------------------------------------- #
def test_04_roda_apos_03_e_08_09_em_paralelo():
    pid = _designed()
    router = _FakeRouter(delay=0.2)
    asyncio.run(run_project_async(pid, router))
    (s3, e3) = router.calls["03-uiux"]
    (s4, e4) = router.calls["04-business-analyst"]
    # 04 (BA) consome ux-design (03) → serial: inicia só após o 03 terminar (sem sobreposição).
    assert s4 >= e3, f"04 deveria iniciar após 03: 03={s3:.3f}-{e3:.3f}, 04 inicia {s4:.3f}"
    # 08 e 09 são independentes → continuam em paralelo (janelas se sobrepõem).
    (s8, e8) = router.calls["08-frontend-dev"]
    (s9, e9) = router.calls["09-backend-dev"]
    assert s8 < e9 and s9 < e8


# --- 6 -------------------------------------------------------------------- #
def test_08_depende_de_07_api_contract():
    assert "api-contract" in AGENTS_BY_ID["08-frontend-dev"].reads
    waves = compute_waves(AGENTS)
    wave_of = {s.id: i for i, w in enumerate(waves) for s in w}
    assert wave_of["08-frontend-dev"] > wave_of["07-api-designer"]


# --- 7 -------------------------------------------------------------------- #
def test_falha_de_agente_vira_failed_sem_travar():
    pid = _designed()
    router = _FakeRouter(fail_agent="05-solution-architect")
    final = asyncio.run(run_project_async(pid, router))
    assert final.get("failed") is True
    p = get_store().get_project(pid)
    assert p["status"] == "failed"                 # nunca preso em running
    assert p["status"] != "running"
    err = get_store().memory_get("_system", pid, "error")
    assert err and err["agent_id"] == "05-solution-architect"   # motivo persistido


# --- 8 -------------------------------------------------------------------- #
def test_dupla_chamada_nao_inicia_dois_pipelines(monkeypatch):
    import factory.orchestration.service as svc
    ran: list[str] = []

    def _slow(project_id, router=None):
        ran.append(project_id)
        time.sleep(0.3)
        return {"go_live": False, "completed_stages": []}

    monkeypatch.setattr(svc, "run_project", _slow)
    pid = "prj-double"
    results: list[dict] = []

    def _call():
        results.append(svc.run(pid))

    t1, t2 = threading.Thread(target=_call), threading.Thread(target=_call)
    t1.start()
    t2.start()
    t1.join()
    t2.join()

    assert len(ran) == 1                                       # só um pipeline rodou
    assert any(r.get("status") == "already_running" for r in results)
