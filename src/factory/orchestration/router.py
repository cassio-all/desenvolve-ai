"""ModelRouter — Roteamento & Fallback (Gateway de Modelos).

Para cada chamada de agente, percorre a cadeia de fallback da política do agente:

    para cada modelo candidato (na ordem da política):
        se provedor indisponível        -> registra 'fallback' e tenta o próximo
        se estimativa estoura orçamento  -> registra 'fallback' e tenta o próximo
        tenta chamar o modelo:
            sucesso -> registra tokens/custo + auditoria 'ok'/'fallback', retorna
            erro    -> registra 'error' e tenta o próximo
    (o último elo é sempre 'safe-response', que nunca falha)

Assim, indisponibilidade OU limite de orçamento/consumo de tokens desviam a tarefa
para o próximo modelo definido na política — exatamente o requisito da fábrica.
"""

from __future__ import annotations

import threading
import time
from dataclasses import dataclass

from factory.config import get_settings
from factory.governance.audit import AuditTrail
from factory.governance.finops import FinOps
from factory.governance.policies import RoutingPolicy, policy_for_agent
from factory.orchestration.llm import BaseProvider, build_providers
from factory.observability.logging import get_logger
from factory.observability.tracing import trace_span

log = get_logger("router")

# Limita chamadas de modelo concorrentes (item 11) — os agentes rodam em threads
# (asyncio.to_thread), então um semáforo de threads é o mecanismo correto. Dimensionado
# uma vez a partir da config.
_MODEL_CALL_SEM = threading.BoundedSemaphore(
    max(1, get_settings().factory_max_model_calls_concurrent))


@dataclass
class RouteResult:
    text: str
    model: str
    provider: str
    tokens_in: int
    tokens_out: int
    cost_usd: float
    latency_ms: int
    status: str                 # ok | fallback | safe
    attempts: list[str]         # ids de modelos tentados, em ordem


class ModelRouter:
    def __init__(self, providers: dict[str, BaseProvider] | None = None) -> None:
        self._providers = providers or build_providers()
        self._finops = FinOps()
        self._audit = AuditTrail()

    def route(
        self,
        *,
        agent_id: str,
        project_id: str,
        system: str,
        prompt: str,
        policy: RoutingPolicy | None = None,
        max_tokens: int = 1200,
    ) -> RouteResult:
        policy = policy or policy_for_agent(agent_id)
        candidates = policy.candidates()
        attempts: list[str] = []
        first_choice = candidates[0].id if candidates else None

        with trace_span("router.route", agent_id=agent_id, project_id=project_id) as span:
            for spec in candidates:
                attempts.append(spec.id)
                provider = self._providers.get(spec.provider)

                # 1) Disponibilidade
                if provider is None or not provider.available():
                    self._audit.log_event(
                        "model_unavailable", project_id=project_id, agent_id=agent_id,
                        model=spec.model, provider=spec.provider, status="fallback",
                        detail={"reason": "provider_unavailable"})
                    continue

                # 2) Limite de orçamento / consumo de tokens
                est = self._finops.affordable_estimate(spec)
                if spec.id != "safe-response" and not self._finops.can_spend(project_id, est):
                    self._audit.log_event(
                        "budget_block", project_id=project_id, agent_id=agent_id,
                        model=spec.model, provider=spec.provider, status="fallback",
                        detail={"estimated_usd": est})
                    continue

                # 3) Chamada com contabilização (limitada por _MODEL_CALL_SEM)
                try:
                    t0 = time.perf_counter()
                    with _MODEL_CALL_SEM:
                        resp = provider.complete(spec, system, prompt, max_tokens=max_tokens)
                    latency = int((time.perf_counter() - t0) * 1000)
                except Exception as exc:  # noqa: BLE001
                    self._audit.log_event(
                        "model_error", project_id=project_id, agent_id=agent_id,
                        model=spec.model, provider=spec.provider, status="error",
                        detail={"error": repr(exc)})
                    log.warning("model_error", model=spec.id, error=repr(exc))
                    continue

                cost = self._finops.record(
                    project_id, agent_id, spec, resp.tokens_in, resp.tokens_out)
                status = "ok" if spec.id == first_choice else (
                    "safe" if spec.id == "safe-response" else "fallback")
                self._audit.log_event(
                    "model_call", project_id=project_id, agent_id=agent_id,
                    model=spec.model, provider=spec.provider,
                    tokens_in=resp.tokens_in, tokens_out=resp.tokens_out,
                    cost_usd=cost, latency_ms=latency, status=status,
                    detail={"attempts": attempts})
                span["model"] = spec.id
                span["status"] = status
                return RouteResult(
                    text=resp.text, model=spec.model, provider=spec.provider,
                    tokens_in=resp.tokens_in, tokens_out=resp.tokens_out,
                    cost_usd=cost, latency_ms=latency, status=status, attempts=attempts)

        # Não deveria acontecer: safe-response está sempre no fim da cadeia.
        raise RuntimeError(f"Nenhum modelo pôde atender {agent_id} (tentados: {attempts})")
