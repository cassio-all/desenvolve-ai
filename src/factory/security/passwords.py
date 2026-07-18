"""Hash de senha e token de sessão opaco — ADR-004.

Único ponto que manipula credenciais (regra `backend-security.md`: "Use proven cryptographic
libraries; do not design cryptographic protocols" + "Store passwords with an approved adaptive
password hash").

Preferimos **Argon2id** (`argon2-cffi`). Em ambientes sem a dependência instalada (ex.: PyPI
bloqueado no sandbox offline), caímos para **`hashlib.scrypt`** — também um hash adaptativo
memory-hard aprovado, e disponível na stdlib. O esquema fica embutido no próprio hash
(`$argon2id$...` ou `scrypt$...`), então a verificação reconhece ambos e a migração é natural.
"""

from __future__ import annotations

import hashlib
import hmac
import secrets

try:  # Preferencial: Argon2id
    from argon2 import PasswordHasher
    from argon2.exceptions import InvalidHashError, VerifyMismatchError

    _hasher: PasswordHasher | None = PasswordHasher()
except Exception:  # noqa: BLE001 — dependência ausente (offline): usa scrypt da stdlib
    _hasher = None

# Parâmetros scrypt (fallback). n=2**14 é o mínimo recomendado (OWASP) e roda rápido o bastante
# para login interativo. r=8, p=1 são os valores canônicos.
_SCRYPT_N = 2 ** 14
_SCRYPT_R = 8
_SCRYPT_P = 1
_SCRYPT_DKLEN = 32

_ARGON2_PREFIXES = ("$argon2id$", "$argon2i$", "$argon2d$")


def _scrypt_hash(plain: str) -> str:
    salt = secrets.token_bytes(16)
    dk = hashlib.scrypt(plain.encode("utf-8"), salt=salt, n=_SCRYPT_N, r=_SCRYPT_R,
                        p=_SCRYPT_P, dklen=_SCRYPT_DKLEN)
    return f"scrypt${_SCRYPT_N}${_SCRYPT_R}${_SCRYPT_P}${salt.hex()}${dk.hex()}"


def _scrypt_verify(plain: str, hashed: str) -> bool:
    try:
        _, n, r, p, salt_hex, dk_hex = hashed.split("$")
        dk = hashlib.scrypt(plain.encode("utf-8"), salt=bytes.fromhex(salt_hex),
                            n=int(n), r=int(r), p=int(p), dklen=len(dk_hex) // 2)
        return hmac.compare_digest(dk.hex(), dk_hex)
    except Exception:  # noqa: BLE001 — hash malformado = credencial inválida, não 500
        return False


def hash_password(plain: str) -> str:
    """Hash adaptativo da senha em claro (Argon2id se disponível, senão scrypt)."""
    if _hasher is not None:
        return _hasher.hash(plain)
    return _scrypt_hash(plain)


def verify_password(plain: str, hashed: str) -> bool:
    """True se a senha corresponde ao hash. Falha fechada (nunca levanta)."""
    if not hashed:
        return False
    if hashed.startswith(_ARGON2_PREFIXES):
        if _hasher is None:
            return False  # hash Argon2 mas sem a lib para verificar
        try:
            return _hasher.verify(hashed, plain)
        except (VerifyMismatchError, InvalidHashError, Exception):  # noqa: BLE001
            return False
    if hashed.startswith("scrypt$"):
        return _scrypt_verify(plain, hashed)
    return False


def is_password_hash(value: str | None) -> bool:
    """True se o valor parece um hash (guarda contra persistir senha em claro)."""
    return bool(value) and (value.startswith(_ARGON2_PREFIXES) or value.startswith("scrypt$"))


def new_session_token() -> str:
    """Token de sessão opaco, imprevisível (URL-safe). Fonte: `secrets` (CSPRNG)."""
    return secrets.token_urlsafe(32)
