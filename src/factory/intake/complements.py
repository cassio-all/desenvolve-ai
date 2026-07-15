"""Complementos do usuário aos critérios do Intake.

Quando um projeto fica abaixo da nota de corte (ou o usuário optou por decidir
manualmente), cada critério deficiente pode ser complementado com texto — escrito pelo
usuário ou aceitando a recomendação ótima gerada a partir da base de conhecimento (RAG).
As escolhas são **sempre persistidas** (memória long-term do agente, por projeto+critério),
mesmo em resubmissões.
"""

from __future__ import annotations

from datetime import datetime
from typing import Any

from factory.memory.agent_memory import AgentMemory

_PREFIX = "complement"


def _key(scorecard: str, criterion_id: str) -> str:
    return f"{_PREFIX}::{scorecard}::{criterion_id}"


def save_complement(mem: AgentMemory, scorecard: str, criterion_id: str, text: str,
                    source: str) -> dict[str, Any]:
    """source: 'user' (texto próprio) ou 'recommendation' (recomendação ótima aceita)."""
    entry = {"text": text, "source": source, "saved_at": datetime.utcnow().isoformat()}
    mem.save(_key(scorecard, criterion_id), entry)
    return entry


def load_complements(mem: AgentMemory,
                     criteria_ids: dict[str, list[str]]) -> dict[str, dict[str, Any]]:
    """criteria_ids: {"business_case": [ids...], "navigability": [ids...]}."""
    out: dict[str, dict[str, Any]] = {}
    for scorecard, ids in criteria_ids.items():
        out[scorecard] = {}
        for cid in ids:
            val = mem.load(_key(scorecard, cid))
            if val:
                out[scorecard][cid] = val
    return out
