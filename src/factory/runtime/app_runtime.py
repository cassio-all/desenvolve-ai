"""Runtime manager das aplicações geradas.

Cada projeto `delivered` tem um backend próprio (`app/backend/main.py`, FastAPI) que a fábrica
sobe **sob demanda** numa **porta dedicada e estável por projeto**, com o mesmo interpretador da
fábrica (`uvicorn`/`fastapi` já instalados). A fábrica faz proxy de `/apps/<id>/api/*` para essa
porta (same-origin, sem CORS) — ver `factory.api.main`.

Garantias:
- **idempotente**: se o backend já está *healthy*, reusa o processo (não duplica);
- **health-gated**: só libera a URL depois de `GET /health` responder;
- **porta estável**: mesma porta para o mesmo projeto quando possível (hash), com varredura da
  faixa se houver colisão;
- **seguro**: só projetos `delivered`; entrypoint fixo (`uvicorn main:app`), sem shell;
  `project_id` validado no Store (bloqueia path traversal); escuta em `127.0.0.1`;
- **limpo**: mata os processos filhos no shutdown da fábrica.
"""

from __future__ import annotations

import hashlib
import os
import re
import signal
import socket
import subprocess
import sys
import threading
import time
from dataclasses import dataclass
from pathlib import Path

import httpx

from factory.config import get_settings
from factory.memory.store import get_store
from factory.observability.logging import get_logger

log = get_logger("app_runtime")

_PID_RE = re.compile(r"^[A-Za-z0-9._-]+$")   # ids seguros (bloqueia "/" e "..")


class AppIncompleteError(Exception):
    """A aplicação do projeto não pode subir (não existe / não está pronta)."""

    def __init__(self, message: str, status_code: int = 404) -> None:
        super().__init__(message)
        self.status_code = status_code


class RuntimeStartError(Exception):
    """Falha ao iniciar/health-check do backend da app."""

    def __init__(self, message: str, status_code: int = 503) -> None:
        super().__init__(message)
        self.status_code = status_code


@dataclass
class _Runtime:
    project_id: str
    port: int
    proc: subprocess.Popen
    started_at: float


_registry: dict[str, _Runtime] = {}
_lock = threading.RLock()


# --------------------------------------------------------------------------- #
# Caminhos / validação
# --------------------------------------------------------------------------- #
def _backend_dir(project_id: str) -> Path:
    return Path(get_settings().data_dir) / "projects" / project_id / "app" / "backend"


def _validate(project_id: str) -> None:
    """Só projetos existentes e `delivered` podem subir runtime."""
    if not _PID_RE.match(project_id):
        raise AppIncompleteError("identificador de projeto inválido", status_code=400)
    project = get_store().get_project(project_id)
    if not project:
        raise AppIncompleteError("projeto não encontrado", status_code=404)
    if project.get("status") != "delivered":
        raise RuntimeStartError(
            "a aplicação só pode ser aberta após a entrega (status delivered)",
            status_code=409)
    if not (_backend_dir(project_id) / "main.py").is_file():
        raise AppIncompleteError(
            "aplicação incompleta: app/backend/main.py não encontrado", status_code=422)


# --------------------------------------------------------------------------- #
# Portas
# --------------------------------------------------------------------------- #
def _preferred_port(project_id: str) -> int:
    s = get_settings()
    h = int(hashlib.sha1(project_id.encode()).hexdigest(), 16)
    return s.factory_app_port_base + (h % max(1, s.factory_app_port_span))


def _is_free(port: int) -> bool:
    with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as sock:
        sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        try:
            sock.bind(("127.0.0.1", port))
            return True
        except OSError:
            return False


def _allocate_port(project_id: str) -> int:
    """Porta preferida (estável por projeto); se ocupada, varre a faixa por uma livre."""
    s = get_settings()
    base, span = s.factory_app_port_base, max(1, s.factory_app_port_span)
    start = _preferred_port(project_id)
    for i in range(span):
        port = base + ((start - base + i) % span)
        if _is_free(port):
            return port
    raise RuntimeStartError(
        f"nenhuma porta livre na faixa {base}–{base + span - 1}", status_code=503)


# --------------------------------------------------------------------------- #
# Health / processo
# --------------------------------------------------------------------------- #
def _healthy(port: int, timeout: float = 1.0) -> bool:
    try:
        r = httpx.get(f"http://127.0.0.1:{port}/health", timeout=timeout)
        return r.status_code == 200
    except Exception:  # noqa: BLE001
        return False


def _alive(proc: subprocess.Popen) -> bool:
    return proc.poll() is None


def _terminate(proc: subprocess.Popen) -> None:
    """Encerra o processo (e seu grupo, no POSIX) de forma silenciosa."""
    if proc.poll() is not None:
        return
    try:
        if os.name == "posix":
            os.killpg(os.getpgid(proc.pid), signal.SIGTERM)
        else:  # pragma: no cover - alvo é POSIX
            proc.terminate()
        try:
            proc.wait(timeout=5)
        except subprocess.TimeoutExpired:
            if os.name == "posix":
                os.killpg(os.getpgid(proc.pid), signal.SIGKILL)
            else:  # pragma: no cover
                proc.kill()
    except (ProcessLookupError, PermissionError):
        pass


def _spawn(project_id: str, port: int) -> subprocess.Popen:
    backend_dir = _backend_dir(project_id)
    cmd = [sys.executable, "-m", "uvicorn", "main:app",
           "--host", "127.0.0.1", "--port", str(port)]
    kwargs: dict = {
        "cwd": str(backend_dir),
        "env": {**os.environ, "PYTHONUNBUFFERED": "1"},
        "stdout": subprocess.DEVNULL,
        "stderr": subprocess.STDOUT,
    }
    if os.name == "posix":
        kwargs["start_new_session"] = True   # grupo próprio → kill limpo
    return subprocess.Popen(cmd, **kwargs)   # noqa: S603 (cmd fixo, sem shell)


def _info(rt: _Runtime, status_str: str = "running") -> dict:
    return {
        "project_id": rt.project_id,
        "port": rt.port,
        "status": status_str,
        "app_url": f"/apps/{rt.project_id}/",
        "backend_url": f"http://127.0.0.1:{rt.port}",
    }


# --------------------------------------------------------------------------- #
# API pública
# --------------------------------------------------------------------------- #
def ensure_started(project_id: str) -> dict:
    """Sobe o backend da app (se necessário) e devolve `{port, app_url, status, ...}`.

    Idempotente: reusa o processo se já estiver *healthy*.
    """
    with _lock:
        rt = _registry.get(project_id)
        if rt and _alive(rt.proc) and _healthy(rt.port):
            return _info(rt)
        if rt:                                   # processo morto/insano → limpa
            _terminate(rt.proc)
            _registry.pop(project_id, None)

        _validate(project_id)
        port = _allocate_port(project_id)
        proc = _spawn(project_id, port)

        deadline = time.monotonic() + get_settings().factory_app_start_timeout_s
        while time.monotonic() < deadline:
            if proc.poll() is not None:
                raise RuntimeStartError(
                    f"o backend da app encerrou ao iniciar (código {proc.returncode})")
            if _healthy(port):
                rt = _Runtime(project_id, port, proc, time.time())
                _registry[project_id] = rt
                log.info("app_runtime_started", project_id=project_id, port=port)
                return _info(rt)
            time.sleep(0.25)

        _terminate(proc)
        raise RuntimeStartError("timeout ao aguardar /health do backend da app")


def preferred_port(project_id: str) -> int:
    """Porta preferida (estável) do projeto — útil para badge no Consumo e testes."""
    return _preferred_port(project_id)


def status(project_id: str) -> dict:
    """Estado atual do runtime do projeto (sem iniciar nada)."""
    with _lock:
        rt = _registry.get(project_id)
        if rt and _alive(rt.proc) and _healthy(rt.port):
            return _info(rt)
        return {"project_id": project_id, "status": "stopped",
                "port": _preferred_port(project_id),
                "app_url": f"/apps/{project_id}/"}


def stop(project_id: str) -> dict:
    """Para o backend da app, se estiver rodando."""
    with _lock:
        rt = _registry.pop(project_id, None)
        if not rt:
            return {"project_id": project_id, "status": "stopped"}
        _terminate(rt.proc)
        log.info("app_runtime_stopped", project_id=project_id, port=rt.port)
        return {"project_id": project_id, "status": "stopped"}


def port_of(project_id: str) -> int | None:
    """Porta registrada do projeto (para proxy), ou None se não estiver rodando."""
    rt = _registry.get(project_id)
    return rt.port if rt else None


def shutdown_all() -> None:
    """Encerra todos os backends de app (chamado no shutdown da fábrica)."""
    with _lock:
        for project_id, rt in list(_registry.items()):
            _terminate(rt.proc)
            _registry.pop(project_id, None)
