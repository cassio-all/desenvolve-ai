"""Monitoramento — observabilidade de agentes (evolução da camada FinOps).

Agrega, **sobre a telemetria que já existe** (token_usage + audit_log + status de projetos +
artefatos), um dashboard de métricas de agentes com escopo **Global** ou **por solução**
(`project_id`) e janela temporal (`today | 7d | 30d | all`).

Princípio de honestidade (obrigatório): nenhuma métrica é inventada. Cada métrica declara seu
estado de coleta:
  - ``live``         — calculada de dados reais já existentes;
  - ``instrumented`` — depende de telemetria adicionada nesta entrega
    (``stage_completed`` em `agents/base.py`, ``rag_retrieval` em `memory/agent_memory.py`);
  - ``planned``      — ainda sem telemetria/labels; valor ``None`` + explicação (nunca fake).

As definições operacionais dos proxies estão documentadas em cada card (`definition`) e em
`docs/monitoring.md`.
"""

from __future__ import annotations

from datetime import date, datetime, timedelta, timezone
from typing import Any

from factory.config import get_settings
from factory.governance.finops import FinOps
from factory.memory.store import Store, get_store

LIVE, INSTRUMENTED, PLANNED = "live", "instrumented", "planned"

# Ordem canônica do pipeline (mesma do frontend). Base para trajetória/roteamento.
STAGES: list[str] = [
    "01-intake", "02-project-manager", "03-uiux", "04-business-analyst",
    "05-solution-architect", "06-data-architect", "07-api-designer",
    "08-frontend-dev", "09-backend-dev", "10-qa-tester", "11-devsecops", "12-reviewer",
]
_STAGE_LABEL = {s: s.split("-", 1)[1].replace("-", " ") for s in STAGES}

# Kinds de artefato usados como proxy de qualidade.
_REVIEW_KIND = "review-report"
_QA_KIND = "test-report"


# --------------------------------------------------------------------------- #
# Janela temporal / utilidades
# --------------------------------------------------------------------------- #
def _window(period: str) -> tuple[date | None, datetime | None]:
    """(usage_since: date, audit_since: datetime) para o período. `all` → (None, None)."""
    today = date.today()
    now = datetime.now(timezone.utc)
    period = (period or "all").lower()
    if period == "today":
        return today, datetime(now.year, now.month, now.day, tzinfo=timezone.utc)
    if period == "7d":
        return today - timedelta(days=7), now - timedelta(days=7)
    if period == "30d":
        return today - timedelta(days=30), now - timedelta(days=30)
    return None, None


def _pctl(values: list[float], p: float) -> float | None:
    """Percentil (interpolação linear). `None` se não houver amostras."""
    if not values:
        return None
    s = sorted(values)
    if len(s) == 1:
        return float(s[0])
    k = (len(s) - 1) * p
    lo = int(k)
    hi = min(lo + 1, len(s) - 1)
    return float(s[lo] + (s[hi] - s[lo]) * (k - lo))


def _ratio(num: float, den: float) -> float | None:
    """num/den em [0,1]; `None` quando não há denominador (sem dado, não zero falso)."""
    if not den:
        return None
    return max(0.0, min(1.0, num / den))


def _mean(values: list[float]) -> float | None:
    return round(sum(values) / len(values), 2) if values else None


def _metric(key: str, label: str, value: Any, unit: str, status: str,
            group: int, definition: str) -> dict[str, Any]:
    return {"key": key, "label": label, "value": value, "unit": unit,
            "status": status, "group": group, "definition": definition}


# --------------------------------------------------------------------------- #
# Coleta / agregação
# --------------------------------------------------------------------------- #
class Monitoring:
    """Agregador de métricas. Escopo global (project_id=None) ou por solução."""

    def __init__(self, store: Store | None = None, finops: FinOps | None = None) -> None:
        self._store = store or get_store()
        self._finops = finops or FinOps(self._store)
        self._s = get_settings()

    # ---- coleta bruta (uma passada; sem N+1) ----
    def _collect(self, project_id: str | None, period: str) -> dict[str, Any]:
        usage_since, audit_since = _window(period)
        usage = self._store.usage_rows(project_id, usage_since)
        audit = self._store.audit_rows(project_id, audit_since)
        projects = [p for p in self._store.list_projects()
                    if project_id is None or p.get("id") == project_id]
        if audit_since is not None:
            since_iso = audit_since.isoformat()
            projects = [p for p in projects
                        if not p.get("created_at") or str(p["created_at"]) >= since_iso]
        return {"usage": usage, "audit": audit, "projects": projects}

    @staticmethod
    def _by_event(audit: list[dict], event: str) -> list[dict]:
        return [a for a in audit if a.get("event") == event]

    # ---- Consumo (FinOps dentro de Monitoramento) ----
    def consumption(self, scope: str = "global", project_id: str | None = None,
                    period: str = "all") -> dict[str, Any]:
        pid = project_id if scope == "project" else None
        data = self._collect(pid, period)
        usage, audit = data["usage"], data["audit"]

        tokens_in = sum(int(u.get("tokens_in", 0)) for u in usage)
        tokens_out = sum(int(u.get("tokens_out", 0)) for u in usage)
        cost_period = round(sum(float(u.get("cost_usd", 0)) for u in usage), 6)

        # Latência/chamadas por agente vêm dos eventos model_call.
        calls_by_agent: dict[str, list[int]] = {}
        for a in self._by_event(audit, "model_call"):
            aid = a.get("agent_id") or "—"
            calls_by_agent.setdefault(aid, [])
            if a.get("latency_ms") is not None:
                calls_by_agent[aid].append(int(a["latency_ms"]))

        agents: dict[str, dict[str, Any]] = {}
        for u in usage:
            aid = u.get("agent_id") or "—"
            row = agents.setdefault(aid, {"agent_id": aid, "label": _STAGE_LABEL.get(aid, aid),
                                          "tokens_in": 0, "tokens_out": 0, "cost_usd": 0.0,
                                          "calls": 0, "avg_latency_ms": None})
            row["tokens_in"] += int(u.get("tokens_in", 0))
            row["tokens_out"] += int(u.get("tokens_out", 0))
            row["cost_usd"] += float(u.get("cost_usd", 0))
        for aid, lats in calls_by_agent.items():
            row = agents.setdefault(aid, {"agent_id": aid, "label": _STAGE_LABEL.get(aid, aid),
                                          "tokens_in": 0, "tokens_out": 0, "cost_usd": 0.0,
                                          "calls": 0, "avg_latency_ms": None})
            row["calls"] = len(lats)
            row["avg_latency_ms"] = _mean([float(x) for x in lats])
        agent_rows = sorted(agents.values(), key=lambda r: r["agent_id"])
        for r in agent_rows:
            r["cost_usd"] = round(r["cost_usd"], 6)

        out = {
            "scope": scope, "project_id": pid, "period": period,
            "tokens_in": tokens_in, "tokens_out": tokens_out,
            "tokens_total": tokens_in + tokens_out,
            "cost_period": cost_period,
            "calls": sum(len(v) for v in calls_by_agent.values()),
            "daily_budget": self._s.finops_daily_budget_usd,
            "monthly_budget": self._s.finops_monthly_budget_usd,
            "per_project_budget": self._s.finops_per_project_budget_usd,
            "cost_today": round(self._finops.cost_today() if pid is None
                                else self._store.cost_today(pid), 4),
            "cost_month": round(self._finops.cost_month(), 4),
            "agents": agent_rows,
        }
        out["pct_daily"] = _ratio(out["cost_today"], out["daily_budget"])
        out["pct_monthly"] = _ratio(out["cost_month"], out["monthly_budget"])
        if pid is not None:
            out["pct_project"] = _ratio(out["cost_today"], out["per_project_budget"])
        return out

    def agents(self, scope: str = "global", project_id: str | None = None,
               period: str = "all") -> dict[str, Any]:
        c = self.consumption(scope, project_id, period)
        return {"scope": c["scope"], "project_id": c["project_id"], "period": period,
                "agents": c["agents"]}

    # ---- Dashboard mínimo (15 core + multiagente) ----
    def dashboard(self, scope: str = "global", project_id: str | None = None,
                  period: str = "all") -> dict[str, Any]:
        pid = project_id if scope == "project" else None
        data = self._collect(pid, period)
        audit, projects = data["audit"], data["projects"]

        # --- projetos por status (fotografia atual no escopo) ---
        by_status: dict[str, int] = {}
        for p in projects:
            by_status[p.get("status", "?")] = by_status.get(p.get("status", "?"), 0) + 1
        total_proj = len(projects)
        delivered = by_status.get("delivered", 0)         # delivered ⇒ go_live=true (graph.py)
        failed = by_status.get("failed", 0)

        # --- eventos por tipo ---
        model_calls = self._by_event(audit, "model_call")
        fallbacks = [a for a in model_calls if a.get("status") == "fallback"]
        errors = self._by_event(audit, "model_error")
        budget_blocks = self._by_event(audit, "budget_block")
        stages = self._by_event(audit, "stage_completed")
        retrievals = self._by_event(audit, "rag_retrieval")

        # --- agregações por projeto ---
        proj_ids = {p.get("id") for p in projects}
        proj_lat: dict[str, int] = {}
        proj_has_fallback: set[str] = set()
        proj_has_error: set[str] = {e.get("project_id") for e in errors}
        for a in model_calls:
            proj_lat[a.get("project_id")] = proj_lat.get(a.get("project_id"), 0) \
                + int(a.get("latency_ms") or 0)
            if a.get("status") == "fallback":
                proj_has_fallback.add(a.get("project_id"))
        resubmitted = {a.get("project_id") for a in self._by_event(audit, "project_resubmitted")}
        escalated = {a.get("project_id") for a in self._by_event(audit, "complement_saved")} \
            | {a.get("project_id") for a in self._by_event(audit, "user_decision")} \
            | {p.get("id") for p in projects if p.get("status") == "awaiting_decision"}

        # First-Pass: delivered sem fallback, sem erro e sem reenvio.
        delivered_ids = {p.get("id") for p in projects if p.get("status") == "delivered"}
        first_pass = sum(1 for i in delivered_ids
                         if i not in proj_has_fallback and i not in proj_has_error
                         and i not in resubmitted)

        # Trajetória por projeto (stage_completed) → Loop / Duplicate / Handoff / Routing.
        stages_by_proj: dict[str, list[str]] = {}
        stage_ok = 0
        for sctx in stages:
            stages_by_proj.setdefault(sctx.get("project_id"), []).append(sctx.get("agent_id"))
            if sctx.get("status") == "ok":
                stage_ok += 1
        loop_projects = sum(1 for seq in stages_by_proj.values()
                            if len(seq) != len(set(seq)))
        dup_events = sum(len(seq) - len(set(seq)) for seq in stages_by_proj.values())
        routing_ok = sum(1 for seq in stages_by_proj.values() if _in_canonical_order(seq))

        # Retrieval (grupo 7 / proxy de tool call).
        retr_ok = sum(1 for r in retrievals if r.get("status") == "ok")

        # Custo total no escopo (usa consumption p/ coerência).
        cons = self.consumption(scope, project_id, period)
        total_cost = cons["cost_period"]
        tokens_total = cons["tokens_total"]
        coord_tokens = sum(r["tokens_in"] + r["tokens_out"] for r in cons["agents"]
                           if r["agent_id"] == "02-project-manager")

        # Output Quality (proxy documentado): média do rubric_weighted_pct do reviewer
        # nos projetos entregues do escopo (leitura limitada aos delivered — não é N+1 amplo).
        oq = self._output_quality(delivered_ids)

        core = [
            _metric("task_success", "Task Success Rate",
                    _pct(_ratio(delivered, delivered + failed)), "%", LIVE, 1,
                    "delivered ÷ (delivered + failed) no escopo"),
            _metric("first_pass", "First-Pass Success Rate",
                    _pct(_ratio(first_pass, len(delivered_ids))), "%", LIVE, 1,
                    "entregues sem fallback de modelo, sem erro e sem reenvio ÷ entregues"),
            _metric("output_quality", "Output Quality Score", oq, "/100", INSTRUMENTED, 2,
                    "média da rubrica ponderada do Reviewer (review-report) nos entregues; "
                    "proxy até haver LLM-judge"),
            _metric("groundedness", "Groundedness / Hallucination", None, "%", PLANNED, 2,
                    "requer judge de factualidade/citações — ainda sem telemetria"),
            _metric("tool_call_success", "Tool Call Success Rate",
                    _pct(_ratio(retr_ok, len(retrievals))), "%", INSTRUMENTED, 4,
                    "proxy: recuperações RAG bem-sucedidas ÷ recuperações (evento rag_retrieval)"),
            _metric("argument_accuracy", "Argument Accuracy", None, "%", PLANNED, 4,
                    "requer labels de argumentos de ferramenta — sem coleta"),
            _metric("loop_rate", "Loop Rate",
                    _pct(_ratio(loop_projects, len(stages_by_proj))), "%", INSTRUMENTED, 3,
                    "projetos com reentrada do mesmo agente (stage_completed) ÷ projetos c/ estágios"),
            _metric("retry_rate", "Retry / Fallback Rate",
                    _pct(_ratio(len(fallbacks), len(model_calls))), "%", LIVE, 3,
                    "model_call com status=fallback ÷ model_call"),
            _metric("latency_p95", "End-to-End Latency p95",
                    _round(_pctl(list(proj_lat.values()), 0.95)), "ms", LIVE, 5,
                    "p95 da soma de latency_ms por projeto (proxy de latência ponta-a-ponta)"),
            _metric("error_rate", "Error Rate",
                    _pct(_ratio(len(errors) + failed, len(model_calls) + len(errors))), "%", LIVE, 5,
                    "(model_error + projetos failed) ÷ (model_call + model_error)"),
            _metric("cost_per_success", "Cost per Successful Task",
                    _round(total_cost / delivered, 4) if delivered else None, "USD", LIVE, 6,
                    "custo total no escopo ÷ nº de entregues"),
            _metric("human_escalation", "Human Escalation Rate",
                    _pct(_ratio(len(escalated & proj_ids) or len(escalated), total_proj)),
                    "%", LIVE, 10,
                    "projetos em awaiting_decision ∪ com complemento/decisão humana ÷ projetos"),
            _metric("policy_violation", "Policy Violation Rate",
                    _pct(_ratio(len(budget_blocks), len(model_calls) + len(budget_blocks))),
                    "%", LIVE, 9,
                    "budget_block ÷ (model_call + budget_block)"),
            _metric("user_acceptance", "User Acceptance Rate",
                    _pct(_ratio(delivered, total_proj)), "%", LIVE, 10,
                    "projetos delivered ÷ total de projetos submetidos no escopo"),
            _metric("regression_pass", "Regression Eval Pass Rate", None, "%", PLANNED, 1,
                    "sem suíte de evals de regressão em specs/**/evals — a implementar"),
        ]
        multiagent = [
            _metric("routing_accuracy", "Routing Accuracy",
                    _pct(_ratio(routing_ok, len(stages_by_proj))), "%", INSTRUMENTED, 8,
                    "projetos cuja ordem de estágios respeita a sequência canônica ÷ projetos"),
            _metric("handoff_success", "Handoff Success Rate",
                    _pct(_ratio(stage_ok, len(stages))), "%", INSTRUMENTED, 8,
                    "estágios concluídos com status ok ÷ estágios (proxy de handoff)"),
            _metric("reviewer_precision", "Reviewer Precision / Recall", None, "%", PLANNED, 8,
                    "requer ground-truth de defeitos — sem labels"),
            _metric("coordination_overhead", "Coordination Overhead",
                    _pct(_ratio(coord_tokens, tokens_total)), "%", INSTRUMENTED, 8,
                    "tokens do agente 02 (coordenação) ÷ tokens totais (proxy)"),
            _metric("duplicate_work", "Duplicate Work Rate",
                    _pct(_ratio(dup_events, len(stages))), "%", INSTRUMENTED, 8,
                    "execuções de estágio repetidas ÷ estágios"),
        ]
        return {
            "scope": scope, "project_id": pid, "period": period,
            "projects": {"total": total_proj, "by_status": by_status},
            "core": core, "multiagent": multiagent,
        }

    def _output_quality(self, delivered_ids: set) -> float | None:
        scores: list[float] = []
        for pid in delivered_ids:
            if not pid:
                continue
            for art in self._store.list_artifacts(pid):
                if art.get("kind") == _REVIEW_KIND:
                    val = (art.get("content") or {}).get("rubric_weighted_pct")
                    if isinstance(val, (int, float)):
                        scores.append(float(val))
        return _mean(scores)

    # ---- Resumo agregado (endpoint /summary) ----
    def summary(self, scope: str = "global", project_id: str | None = None,
                period: str = "all") -> dict[str, Any]:
        return {
            "scope": scope,
            "project_id": project_id if scope == "project" else None,
            "period": period,
            "consumption": self.consumption(scope, project_id, period),
            "dashboard": self.dashboard(scope, project_id, period),
        }

    def metrics(self, scope: str = "global", project_id: str | None = None,
                period: str = "all", group: str | int | None = None) -> dict[str, Any]:
        d = self.dashboard(scope, project_id, period)
        items = d["core"] + d["multiagent"]
        if group not in (None, "", "all"):
            try:
                g = int(group)
                items = [m for m in items if m["group"] == g]
            except (TypeError, ValueError):
                items = [m for m in items if str(m["group"]) == str(group)]
        return {"scope": d["scope"], "project_id": d["project_id"], "period": period,
                "group": group, "metrics": items}

    # ---- Catálogo completo (taxonomia 1–10) ----
    def catalog(self) -> dict[str, Any]:
        return {"groups": _CATALOG}


# --------------------------------------------------------------------------- #
# Helpers de formatação
# --------------------------------------------------------------------------- #
def _pct(ratio: float | None) -> float | None:
    return round(ratio * 100, 1) if ratio is not None else None


def _round(value: float | None, ndigits: int = 0) -> float | None:
    if value is None:
        return None
    return round(value, ndigits) if ndigits else round(value)


def _in_canonical_order(seq: list[str]) -> bool:
    """A sequência executada é subsequência da ordem canônica STAGES (sem inversões)?"""
    it = iter(STAGES)
    return all(any(s == c for c in it) for s in seq)


# Status por métrica no catálogo completo (o que já coletamos fica live/instrumented).
_LIVE_KEYS = {
    "task_success_rate", "first_pass_success_rate", "fallback_rate", "retry_rate",
    "error_rate", "cost_per_run", "cost_per_successful_task", "cost_per_agent",
    "input_tokens", "output_tokens", "end_to_end_latency", "human_escalation_rate",
    "policy_violation_rate", "acceptance_rate",
}
_INSTR_KEYS = {
    "step_count", "loop_rate", "redundant_step_rate", "tool_call_success_rate",
    "tool_latency", "retrieval_latency", "retrieval_hit_rate", "empty_retrieval_rate",
    "routing_accuracy", "handoff_success_rate", "coordination_overhead",
    "duplicate_work_rate", "output_quality_score", "trace_coverage",
    "audit_trail_completeness",
}


def _cat(key: str, label: str) -> dict[str, str]:
    status = (LIVE if key in _LIVE_KEYS else
              INSTRUMENTED if key in _INSTR_KEYS else PLANNED)
    return {"key": key, "label": label, "status": status}


# Taxonomia completa (grupos 1–10 do CLAUDE.md). A estrutura nasce completa; a coleta evolui.
_CATALOG: list[dict[str, Any]] = [
    {"group": 1, "title": "Sucesso da tarefa", "metrics": [
        _cat("task_success_rate", "Task Success Rate"),
        _cat("goal_completion_rate", "Goal Completion Rate"),
        _cat("first_pass_success_rate", "First-Pass Success Rate"),
        _cat("correctness", "Correctness"), _cat("completeness", "Completeness"),
        _cat("instruction_adherence", "Instruction Adherence"),
        _cat("schema_validity_rate", "Schema Validity Rate"),
        _cat("acceptance_rate", "Acceptance Rate"),
        _cat("correction_rate", "Correction Rate")]},
    {"group": 2, "title": "Qualidade do output", "metrics": [
        _cat("relevance", "Relevance"), _cat("coherence", "Coherence"),
        _cat("helpfulness", "Helpfulness"), _cat("clarity", "Clarity"),
        _cat("conciseness", "Conciseness"), _cat("tone_style_compliance", "Tone/Style Compliance"),
        _cat("domain_compliance", "Domain Compliance"),
        _cat("factual_correctness", "Factual Correctness"),
        _cat("hallucination_rate", "Hallucination Rate"),
        _cat("groundedness", "Groundedness/Faithfulness"),
        _cat("citation_correctness", "Citation Correctness"),
        _cat("citation_coverage", "Citation Coverage"),
        _cat("output_quality_score", "Output Quality Score")]},
    {"group": 3, "title": "Trajetória do agente", "metrics": [
        _cat("step_count", "Step Count"), _cat("trajectory_success_rate", "Trajectory Success Rate"),
        _cat("trajectory_match", "Trajectory Match"), _cat("path_efficiency", "Path Efficiency"),
        _cat("redundant_step_rate", "Redundant Step Rate"), _cat("loop_rate", "Loop Rate"),
        _cat("premature_termination_rate", "Premature Termination Rate"),
        _cat("overrun_rate", "Overrun Rate"), _cat("recovery_rate", "Recovery Rate"),
        _cat("replanning_rate", "Replanning Rate"), _cat("plan_adherence", "Plan Adherence"),
        _cat("fallback_rate", "Fallback Rate")]},
    {"group": 4, "title": "Ferramentas e ações", "metrics": [
        _cat("tool_selection_accuracy", "Tool Selection Accuracy"),
        _cat("tool_call_success_rate", "Tool Call Success Rate"),
        _cat("argument_accuracy", "Argument Accuracy"),
        _cat("unnecessary_tool_call_rate", "Unnecessary Tool Call Rate"),
        _cat("tool_retry_rate", "Tool Retry Rate"), _cat("tool_timeout_rate", "Tool Timeout Rate"),
        _cat("tool_latency", "Tool Latency"), _cat("side_effect_correctness", "Side-Effect Correctness"),
        _cat("unauthorized_tool_attempt_rate", "Unauthorized Tool Attempt Rate"),
        _cat("tool_result_utilization", "Tool Result Utilization"),
        _cat("idempotency_failure_rate", "Idempotency Failure Rate")]},
    {"group": 5, "title": "Performance e confiabilidade", "metrics": [
        _cat("end_to_end_latency", "End-to-End Latency"), _cat("ttft", "TTFT"),
        _cat("time_to_first_action", "Time to First Action"), _cat("llm_latency", "LLM Latency"),
        _cat("tool_latency", "Tool Latency"), _cat("retrieval_latency", "Retrieval Latency"),
        _cat("queue_wait_time", "Queue Wait Time"), _cat("handoff_latency", "Handoff Latency"),
        _cat("error_rate", "Error Rate"), _cat("timeout_rate", "Timeout Rate"),
        _cat("availability", "Availability"), _cat("completion_rate", "Completion Rate"),
        _cat("retry_rate", "Retry Rate"), _cat("fallback_success_rate", "Fallback Success Rate"),
        _cat("rate_limit_rate", "Rate-Limit Rate"), _cat("circuit_breaker_rate", "Circuit-Breaker Activation Rate"),
        _cat("dependency_failure_rate", "Dependency Failure Rate"), _cat("mttr", "MTTR"),
        _cat("mtbf", "MTBF")]},
    {"group": 6, "title": "Custo e eficiência (FinOps)", "metrics": [
        _cat("input_tokens", "Input Tokens"), _cat("output_tokens", "Output Tokens"),
        _cat("cached_tokens", "Cached Tokens"), _cat("cost_per_run", "Cost per Run"),
        _cat("cost_per_session", "Cost per Session"),
        _cat("cost_per_successful_task", "Cost per Successful Task"),
        _cat("cost_per_agent", "Cost per Agent"), _cat("cost_per_tool", "Cost per Tool"),
        _cat("tokens_per_successful_task", "Tokens per Successful Task"),
        _cat("model_routing_savings", "Model Routing Savings"),
        _cat("context_waste_rate", "Context Waste Rate"),
        _cat("retry_cost_ratio", "Retry Cost Ratio")]},
    {"group": 7, "title": "RAG, contexto e memória", "metrics": [
        _cat("precision_at_k", "Precision@K"), _cat("recall_at_k", "Recall@K"),
        _cat("mrr", "MRR"), _cat("ndcg", "NDCG"), _cat("context_relevance", "Context Relevance"),
        _cat("retrieval_hit_rate", "Retrieval Hit Rate"),
        _cat("empty_retrieval_rate", "Empty Retrieval Rate"),
        _cat("retrieval_diversity", "Retrieval Diversity"),
        _cat("source_freshness", "Source Freshness"), _cat("retrieval_latency", "Retrieval Latency"),
        _cat("memory_hit_rate", "Memory Hit Rate"), _cat("memory_write_precision", "Memory Write Precision"),
        _cat("memory_relevance", "Memory Relevance"), _cat("stale_memory_rate", "Stale Memory Rate"),
        _cat("memory_contradiction_rate", "Memory Contradiction Rate"),
        _cat("false_memory_rate", "False Memory Rate"), _cat("memory_leakage_rate", "Memory Leakage Rate"),
        _cat("context_window_utilization", "Context Window Utilization"),
        _cat("context_truncation_rate", "Context Truncation Rate")]},
    {"group": 8, "title": "Multiagentes", "metrics": [
        _cat("routing_accuracy", "Routing Accuracy"), _cat("handoff_success_rate", "Handoff Success Rate"),
        _cat("delegation_accuracy", "Delegation Accuracy"),
        _cat("handoff_context_completeness", "Handoff Context Completeness"),
        _cat("agent_contribution_score", "Agent Contribution Score"),
        _cat("coordination_overhead", "Coordination Overhead"),
        _cat("duplicate_work_rate", "Duplicate Work Rate"), _cat("conflict_rate", "Conflict Rate"),
        _cat("consensus_accuracy", "Consensus Accuracy"), _cat("reviewer_catch_rate", "Reviewer Catch Rate"),
        _cat("reviewer_false_positive_rate", "Reviewer False Positive Rate"),
        _cat("deadlock_rate", "Deadlock Rate"), _cat("livelock_loop_rate", "Livelock/Loop Rate"),
        _cat("bottleneck_agent_latency", "Bottleneck Agent Latency"),
        _cat("communication_token_ratio", "Communication Token Ratio")]},
    {"group": 9, "title": "Segurança e governança", "metrics": [
        _cat("policy_violation_rate", "Policy Violation Rate"), _cat("unsafe_action_rate", "Unsafe Action Rate"),
        _cat("prompt_injection_success_rate", "Prompt Injection Success Rate"),
        _cat("jailbreak_success_rate", "Jailbreak Success Rate"),
        _cat("sensitive_data_leakage_rate", "Sensitive Data Leakage Rate"),
        _cat("pii_exposure_rate", "PII Exposure Rate"), _cat("secret_exposure_rate", "Secret Exposure Rate"),
        _cat("cross_tenant_leakage_rate", "Cross-Tenant Leakage Rate"),
        _cat("unauthorized_action_rate", "Unauthorized Action Rate"),
        _cat("human_approval_bypass_rate", "Human-Approval Bypass Rate"),
        _cat("excessive_permission_usage", "Excessive Permission Usage"),
        _cat("blocked_action_rate", "Blocked Action Rate"), _cat("false_block_rate", "False Block Rate"),
        _cat("audit_trail_completeness", "Audit Trail Completeness"), _cat("trace_coverage", "Trace Coverage"),
        _cat("model_prompt_version_traceability", "Model/Prompt Version Traceability"),
        _cat("data_residency_violations", "Data Residency Violations"),
        _cat("retention_policy_violations", "Retention Policy Violations"),
        _cat("security_incident_rate", "Security Incident Rate")]},
    {"group": 10, "title": "Experiência do usuário", "metrics": [
        _cat("csat", "CSAT"), _cat("thumbs_up_down", "Thumbs-up/down"),
        _cat("task_abandonment_rate", "Task Abandonment Rate"), _cat("rephrase_rate", "Rephrase Rate"),
        _cat("repeat_request_rate", "Repeat Request Rate"), _cat("human_escalation_rate", "Human Escalation Rate"),
        _cat("avg_turns_to_resolution", "Average Turns to Resolution"),
        _cat("first_contact_resolution", "First-Contact Resolution"),
        _cat("user_override_rate", "User Override Rate"), _cat("edit_distance", "Edit Distance"),
        _cat("time_to_resolution", "Time to Resolution"), _cat("complaint_rate", "Complaint Rate"),
        _cat("trust_score", "Trust Score")]},
]
