"""Verificações de segurança/qualidade da fábrica (redesign §25.5, §28, §30)."""

from factory.security.scan import (
    Finding,
    scan_forbidden_placeholders,
    scan_secrets,
)

__all__ = ["Finding", "scan_secrets", "scan_forbidden_placeholders"]
