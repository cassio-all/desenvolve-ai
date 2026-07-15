"""Políticas de Roteamento & Fallback (Gateway de Modelos).

Dimensões de decisão (do diagrama — POLÍTICAS DE ROTEAMENTO):
  - Disponibilidade   (provedor respondendo / chave presente)
  - Custo por Token   (preço in/out)
  - Complexidade da tarefa (tier mínimo exigido pelo agente)
  - Latência          (tempo médio de resposta)
  - Limite de orçamento (checado pelo FinOps antes de cada chamada)

O `ModelRouter` percorre a cadeia de fallback do agente na ordem definida e usa o
primeiro modelo disponível cujo tier atenda à tarefa e cujo custo caiba no orçamento.
"""

from __future__ import annotations

from dataclasses import dataclass, field
from enum import IntEnum


class Capability(IntEnum):
    """Tier de capacidade — quanto maior, mais complexa a tarefa suportada."""

    BASIC = 1        # respostas curtas, extração
    STANDARD = 2     # análise, redação estruturada
    HIGH = 3         # arquitetura, raciocínio longo
    EXPERT = 4       # geração de código de aplicação (modelo especialista)


@dataclass(frozen=True)
class ModelSpec:
    id: str                       # id interno do modelo na fábrica
    provider: str                 # anthropic | openai | azure_openai | oss | safe
    model: str                    # nome real do modelo no provedor
    capability: Capability
    price_in: float               # USD por 1K tokens de entrada
    price_out: float              # USD por 1K tokens de saída
    avg_latency_ms: int
    note: str = ""


# ---- Catálogo (equivalente local do Gateway de Modelos do diagrama) --------
# Preços aproximados por 1K tokens; ajuste conforme contrato.
MODEL_CATALOG: dict[str, ModelSpec] = {
    # Modelo especialista em desenvolvimento de app (Anthropic Claude Opus)
    "claude-opus": ModelSpec(
        "claude-opus", "anthropic", "claude-opus-4-8",
        Capability.EXPERT, 0.015, 0.075, 2200, "Especialista em código"),
    # Modelo principal (alta capacidade)
    "gpt-principal": ModelSpec(
        "gpt-principal", "openai", "gpt-4.1",
        Capability.HIGH, 0.005, 0.015, 1800, "Modelo principal"),
    # Fallback 1 (custo/qualidade)
    "gpt-4o": ModelSpec(
        "gpt-4o", "openai", "gpt-4o",
        Capability.STANDARD, 0.0025, 0.010, 1200, "Fallback custo/qualidade"),
    # Fallback 2 (open-source hospedado — Llama/Mistral via endpoint OpenAI-compatível)
    "oss-llama": ModelSpec(
        "oss-llama", "oss", "llama-3.1-70b-instruct",
        Capability.STANDARD, 0.0006, 0.0008, 2500, "Open-source hospedado"),
    # Fallback 3 (outros modelos / menor capacidade, barato)
    "oss-mistral": ModelSpec(
        "oss-mistral", "oss", "mistral-7b-instruct",
        Capability.BASIC, 0.0002, 0.0003, 1500, "Outros modelos"),
    # Fallback 4 (resposta segura baseada em políticas — sem custo de modelo)
    "safe-response": ModelSpec(
        "safe-response", "safe", "policy-template",
        Capability.BASIC, 0.0, 0.0, 5, "Resposta segura por política"),
}

# Ordem de fallback padrão (principal -> ... -> resposta segura).
ROUTING_CHAIN: list[str] = [
    "claude-opus",
    "gpt-principal",
    "gpt-4o",
    "oss-llama",
    "oss-mistral",
    "safe-response",
]


@dataclass
class RoutingPolicy:
    """Política de roteamento aplicada a um agente."""

    min_capability: Capability = Capability.STANDARD
    chain: list[str] = field(default_factory=lambda: list(ROUTING_CHAIN))
    prefer_low_cost: bool = False        # se True, começa pelo mais barato que atende o tier
    max_latency_ms: int | None = None    # descarta modelos mais lentos que isto

    def candidates(self) -> list[ModelSpec]:
        specs = [MODEL_CATALOG[m] for m in self.chain if m in MODEL_CATALOG]
        specs = [s for s in specs if s.capability >= self.min_capability
                 or s.id == "safe-response"]
        if self.max_latency_ms is not None:
            specs = [s for s in specs
                     if s.avg_latency_ms <= self.max_latency_ms or s.id == "safe-response"]
        if self.prefer_low_cost:
            specs.sort(key=lambda s: (s.id == "safe-response", s.price_out))
        return specs


# ---- Política por agente ---------------------------------------------------
# Agentes de código exigem o tier EXPERT; arquitetura exige HIGH; discovery STANDARD.
_AGENT_POLICY: dict[str, RoutingPolicy] = {
    "01-intake": RoutingPolicy(min_capability=Capability.STANDARD, prefer_low_cost=True),
    "02-project-manager": RoutingPolicy(min_capability=Capability.STANDARD),
    "03-uiux": RoutingPolicy(min_capability=Capability.STANDARD),
    "04-business-analyst": RoutingPolicy(min_capability=Capability.STANDARD),
    "05-solution-architect": RoutingPolicy(min_capability=Capability.HIGH),
    "06-data-architect": RoutingPolicy(min_capability=Capability.HIGH),
    "07-api-designer": RoutingPolicy(min_capability=Capability.HIGH),
    "08-frontend-dev": RoutingPolicy(min_capability=Capability.EXPERT),
    "09-backend-dev": RoutingPolicy(min_capability=Capability.EXPERT),
    "10-qa-tester": RoutingPolicy(min_capability=Capability.STANDARD),
    "11-devsecops": RoutingPolicy(min_capability=Capability.HIGH),
    "12-reviewer": RoutingPolicy(min_capability=Capability.HIGH),
}


def policy_for_agent(agent_id: str) -> RoutingPolicy:
    return _AGENT_POLICY.get(agent_id, RoutingPolicy())
