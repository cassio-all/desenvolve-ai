"""Runtime das aplicações geradas (aba Consumo → Abrir aplicação)."""

from factory.runtime.app_runtime import (
    AppIncompleteError,
    RuntimeStartError,
    ensure_started,
    preferred_port,
    shutdown_all,
    status,
    stop,
)

__all__ = [
    "AppIncompleteError",
    "RuntimeStartError",
    "ensure_started",
    "preferred_port",
    "shutdown_all",
    "status",
    "stop",
]
