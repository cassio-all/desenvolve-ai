import os
import sys
from pathlib import Path

os.environ.setdefault("FACTORY_OFFLINE", "true")
# Rate limit de auth generoso nos testes funcionais (o limite estrito é validado à parte).
os.environ.setdefault("FACTORY_AUTH_RATE_LIMIT", "1000/minute")
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))

import pytest  # noqa: E402

from factory.memory import store as store_mod  # noqa: E402
from factory.memory import vector as vector_mod  # noqa: E402


@pytest.fixture(autouse=True)
def _clean_store():
    """Isola cada teste num Store in-memory e num índice RAG novos (independe de infra)."""
    store_mod._store = store_mod.MemoryBackend()
    vector_mod.reset_vector()
    yield
    store_mod._store = None
    vector_mod.reset_vector()
