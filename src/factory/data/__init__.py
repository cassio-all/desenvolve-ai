"""Capacidade de dados da fábrica: seed sintético para apps geradas."""

from factory.data.synthetic import (
    build_seed_bundle,
    has_real_data_sources,
    infer_entities,
)

__all__ = ["build_seed_bundle", "has_real_data_sources", "infer_entities"]
