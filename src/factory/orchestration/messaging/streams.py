"""Transporte de mensagens (§5) — Redis Streams com consumer groups + ACK.

Duas implementações com a mesma interface (`Bus`):
  - `RedisStreamsBus`: produção/async (XADD/XREADGROUP/XACK/XAUTOCLAIM).
  - `InMemoryBus`: testes e pump determinístico single-thread (sem Redis vivo).

Nomes de stream são estáveis e centralizados aqui.
"""

from __future__ import annotations

from typing import Protocol

from factory.config import get_settings
from factory.observability.logging import get_logger
from factory.orchestration.messaging.envelope import Envelope

log = get_logger("streams")

# ---- Nomes estáveis (§5) --------------------------------------------------- #
STREAM_ORCH_INBOX = "factory.orchestrator.inbox"     # API/sistema → Orchestrator
STREAM_ORCH_EVENTS = "factory.orchestrator.events"   # Workers/API → Orchestrator
STREAM_DLQ = "factory.dlq"                            # poison/esgotou retries

GROUP_ORCH = "orch"
GROUP_AGENTS = "agents"
GROUP_OPS = "ops"


def agent_inbox(agent_id: str) -> str:
    """Stream da inbox de um agente (só o Orchestrator escreve nela)."""
    return f"factory.agents.{agent_id}.inbox"


Delivery = tuple[str, Envelope]   # (stream_id, envelope)


class Bus(Protocol):
    def ensure_group(self, stream: str, group: str) -> None: ...
    def publish(self, stream: str, env: Envelope) -> str: ...
    def read(self, stream: str, group: str, consumer: str,
             count: int = 1, block_ms: int = 5000) -> list[Delivery]: ...
    def ack(self, stream: str, group: str, stream_id: str) -> None: ...
    def claim(self, stream: str, group: str, consumer: str,
              min_idle_ms: int, count: int = 10) -> list[Delivery]: ...


# --------------------------------------------------------------------------- #
# Redis
# --------------------------------------------------------------------------- #
class RedisStreamsBus:
    """Bus sobre Redis Streams. Usa um DB dedicado (default 1) para não colidir com o
    cache short-term (§15). Falha de conexão levanta na construção (o chamador decide)."""

    def __init__(self, url: str | None = None) -> None:
        import redis  # noqa: PLC0415

        self._client = redis.Redis.from_url(
            url or get_settings().redis_streams_url,
            socket_connect_timeout=2, decode_responses=True)
        self._client.ping()
        log.info("streams_backend", backend="redis")

    def ensure_group(self, stream: str, group: str) -> None:
        try:
            # MKSTREAM cria o stream se não existir; id "0" lê desde o início.
            self._client.xgroup_create(stream, group, id="0", mkstream=True)
        except Exception as exc:  # noqa: BLE001 — BUSYGROUP = já existe (ok)
            if "BUSYGROUP" not in str(exc):
                raise

    def publish(self, stream: str, env: Envelope) -> str:
        return self._client.xadd(stream, env.to_wire())

    def read(self, stream: str, group: str, consumer: str,
             count: int = 1, block_ms: int = 5000) -> list[Delivery]:
        resp = self._client.xreadgroup(
            group, consumer, {stream: ">"}, count=count, block=block_ms)
        out: list[Delivery] = []
        for _stream, entries in (resp or []):
            for sid, fields in entries:
                out.append((sid, Envelope.from_wire(fields)))
        return out

    def ack(self, stream: str, group: str, stream_id: str) -> None:
        self._client.xack(stream, group, stream_id)

    def claim(self, stream: str, group: str, consumer: str,
              min_idle_ms: int, count: int = 10) -> list[Delivery]:
        # XAUTOCLAIM reivindica mensagens entregues e não-ACKadas há > min_idle_ms.
        _cursor, entries, _deleted = self._client.xautoclaim(
            stream, group, consumer, min_idle_time=min_idle_ms, count=count)
        return [(sid, Envelope.from_wire(fields)) for sid, fields in entries]


# --------------------------------------------------------------------------- #
# In-memory (testes / pump determinístico)
# --------------------------------------------------------------------------- #
class InMemoryBus:
    """Implementação in-process. Não é thread-safe por design: os testes fazem um pump
    determinístico single-thread (orchestrator ↔ workers) drenando os streams."""

    def __init__(self) -> None:
        self._streams: dict[str, list[Delivery]] = {}
        self._cursor: dict[tuple[str, str], int] = {}   # (stream, group) → próximo índice
        self._acked: set[str] = set()
        self._seq = 0

    def ensure_group(self, stream: str, group: str) -> None:
        self._streams.setdefault(stream, [])
        self._cursor.setdefault((stream, group), 0)

    def publish(self, stream: str, env: Envelope) -> str:
        self._seq += 1
        sid = f"{self._seq}-0"
        self._streams.setdefault(stream, []).append((sid, env))
        return sid

    def read(self, stream: str, group: str, consumer: str,
             count: int = 1, block_ms: int = 5000) -> list[Delivery]:
        self.ensure_group(stream, group)
        key = (stream, group)
        idx = self._cursor[key]
        entries = self._streams[stream][idx: idx + count]
        self._cursor[key] = idx + len(entries)
        return entries

    def ack(self, stream: str, group: str, stream_id: str) -> None:
        self._acked.add(stream_id)

    def claim(self, stream: str, group: str, consumer: str,
              min_idle_ms: int, count: int = 10) -> list[Delivery]:
        return []  # sem órfãs no pump single-thread

    # --- Helpers de teste (fora do protocolo) ---
    def drain(self, stream: str, group: str = GROUP_ORCH,
              consumer: str = "test") -> list[Envelope]:
        """Lê todas as mensagens pendentes de um stream (para o pump dos testes)."""
        out: list[Envelope] = []
        while True:
            batch = self.read(stream, group, consumer, count=50, block_ms=0)
            if not batch:
                return out
            out.extend(env for _sid, env in batch)

    def all_of(self, stream: str) -> list[Envelope]:
        """Todas as mensagens já publicadas num stream (inspeção em teste)."""
        return [env for _sid, env in self._streams.get(stream, [])]
