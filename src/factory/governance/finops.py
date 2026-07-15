"""FinOps — custo por token, orçamento e alertas (camada FINOPS do diagrama).

Antes de cada chamada de modelo, o router pergunta ao FinOps se há orçamento
(diário, mensal e por projeto). O consumo real é registrado depois da chamada.
"""

from __future__ import annotations

from factory.config import get_settings
from factory.governance.policies import MODEL_CATALOG, ModelSpec
from factory.memory.store import Store, get_store
from factory.observability.logging import get_logger

log = get_logger("finops")


class BudgetExceeded(Exception):
    """Levantada quando nenhuma opção de modelo cabe no orçamento restante."""


def cost_of(spec: ModelSpec, tokens_in: int, tokens_out: int) -> float:
    return (tokens_in / 1000) * spec.price_in + (tokens_out / 1000) * spec.price_out


class FinOps:
    def __init__(self, store: Store | None = None) -> None:
        self._store = store or get_store()
        self._s = get_settings()

    # ---- Checagens de orçamento (limite de orçamento da política) ----
    def can_spend(self, project_id: str, estimated_usd: float) -> bool:
        """True se a despesa estimada cabe em TODOS os limites."""
        if self.cost_today() + estimated_usd > self._s.finops_daily_budget_usd:
            log.warning("budget_daily_block", estimated=estimated_usd)
            return False
        if self.cost_month() + estimated_usd > self._s.finops_monthly_budget_usd:
            log.warning("budget_monthly_block", estimated=estimated_usd)
            return False
        proj = self.cost_project(project_id)
        if proj + estimated_usd > self._s.finops_per_project_budget_usd:
            log.warning("budget_project_block", project=project_id, estimated=estimated_usd)
            return False
        return True

    def affordable_estimate(self, spec: ModelSpec,
                            est_tokens_in: int = 1500, est_tokens_out: int = 1500) -> float:
        return cost_of(spec, est_tokens_in, est_tokens_out)

    def record(self, project_id: str, agent_id: str, spec: ModelSpec,
               tokens_in: int, tokens_out: int) -> float:
        cost = cost_of(spec, tokens_in, tokens_out)
        self._store.record_usage({
            "project_id": project_id,
            "agent_id": agent_id,
            "model": spec.model,
            "tokens_in": tokens_in,
            "tokens_out": tokens_out,
            "cost_usd": cost,
        })
        self._maybe_alert(project_id)
        return cost

    # ---- Consultas (dashboard FinOps do portal) ----
    def cost_today(self) -> float:
        return self._store.cost_today()

    def cost_month(self) -> float:
        return self._store.cost_month()

    def cost_project(self, project_id: str) -> float:
        return self._store.cost_today(project_id)

    def summary(self) -> dict[str, float]:
        return {
            "cost_today": round(self.cost_today(), 4),
            "cost_month": round(self.cost_month(), 4),
            "daily_budget": self._s.finops_daily_budget_usd,
            "monthly_budget": self._s.finops_monthly_budget_usd,
        }

    def _maybe_alert(self, project_id: str) -> None:
        ratio = (self.cost_today() / self._s.finops_daily_budget_usd
                 if self._s.finops_daily_budget_usd else 0)
        if ratio >= self._s.finops_alert_threshold:
            log.warning("budget_alert", ratio=round(ratio, 2),
                        threshold=self._s.finops_alert_threshold)


def cheapest_expert() -> ModelSpec:
    return min(MODEL_CATALOG.values(), key=lambda s: s.price_out)
