"""Tracing distribuído simplificado (spans com duração e status)."""

from __future__ import annotations

import time
from contextlib import contextmanager
from typing import Iterator

from factory.observability.logging import get_logger

log = get_logger("trace")


@contextmanager
def trace_span(name: str, **attrs: object) -> Iterator[dict]:
    """Mede a duração de um bloco e emite um evento de trace.

    Uso:
        with trace_span("agent.run", agent_id="01-intake") as span:
            ...
            span["extra"] = "valor"
    """
    span: dict[str, object] = {"name": name, **attrs}
    start = time.perf_counter()
    status = "ok"
    try:
        yield span
    except Exception as exc:  # noqa: BLE001 — registramos e re-lançamos
        status = "error"
        span["error"] = repr(exc)
        raise
    finally:
        span["latency_ms"] = int((time.perf_counter() - start) * 1000)
        span["status"] = span.get("status", status)
        log.info("span", **span)
