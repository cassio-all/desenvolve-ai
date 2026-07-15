"""Provedores de modelo (fornecedores concretos por trás do Gateway).

Cada provedor implementa `available()` e `complete()`. O `ModelRouter` os consulta
na ordem da cadeia de fallback. Em `FACTORY_OFFLINE=true`, todos os provedores de rede
são substituídos por um provedor simulado determinístico — o pipeline roda sem chaves.
"""

from __future__ import annotations

from dataclasses import dataclass

from factory.config import get_settings
from factory.governance.policies import ModelSpec
from factory.observability.logging import get_logger

log = get_logger("llm")


@dataclass
class LLMResponse:
    text: str
    tokens_in: int
    tokens_out: int


def _estimate_tokens(text: str) -> int:
    # Aproximação simples (~4 chars/token) quando o provedor não retorna uso.
    return max(1, len(text) // 4)


def _provider_key_ok(value: str) -> bool:
    """Chave de provedor utilizável (vazia ou comentada com '#' no .env → indisponível)."""
    key = (value or "").strip()
    return bool(key) and not key.startswith("#")


class BaseProvider:
    name = "base"

    def available(self) -> bool:  # pragma: no cover - sobrescrito
        return False

    def complete(self, spec: ModelSpec, system: str, prompt: str,
                 max_tokens: int = 1200) -> LLMResponse:  # pragma: no cover
        raise NotImplementedError


class OfflineProvider(BaseProvider):
    """Simulador determinístico: gera um resumo estruturado sem chamar rede."""

    name = "offline"

    def available(self) -> bool:
        return True

    def complete(self, spec: ModelSpec, system: str, prompt: str,
                 max_tokens: int = 1200) -> LLMResponse:
        head = prompt.strip().splitlines()[0][:280] if prompt.strip() else ""
        text = (
            f"[simulado:{spec.model}] Análise concluída. "
            f"Foco: {head} "
            "Recomendações registradas conforme políticas e melhores práticas."
        )
        return LLMResponse(text, _estimate_tokens(system + prompt), _estimate_tokens(text))


class SafeResponseProvider(BaseProvider):
    """Fallback final: resposta segura baseada em política (sem modelo)."""

    name = "safe"

    def available(self) -> bool:
        return True

    def complete(self, spec: ModelSpec, system: str, prompt: str,
                 max_tokens: int = 1200) -> LLMResponse:
        text = (
            "RESPOSTA SEGURA (política): nenhum modelo disponível ou dentro do orçamento. "
            "Prosseguindo com template padrão e recomendações conservadoras. "
            "Recomenda-se revisão humana antes do Go-Live."
        )
        return LLMResponse(text, _estimate_tokens(prompt), _estimate_tokens(text))


class AnthropicProvider(BaseProvider):
    name = "anthropic"

    def available(self) -> bool:
        return _provider_key_ok(get_settings().anthropic_api_key)

    def complete(self, spec, system, prompt, max_tokens=1200):
        from anthropic import Anthropic  # noqa: PLC0415

        client = Anthropic(api_key=get_settings().anthropic_api_key)
        msg = client.messages.create(
            model=spec.model, max_tokens=max_tokens, system=system,
            messages=[{"role": "user", "content": prompt}],
        )
        text = "".join(b.text for b in msg.content if getattr(b, "type", "") == "text")
        return LLMResponse(text, msg.usage.input_tokens, msg.usage.output_tokens)


class OpenAIProvider(BaseProvider):
    name = "openai"

    def __init__(self, use_azure: bool = False) -> None:
        self.use_azure = use_azure

    def available(self) -> bool:
        s = get_settings()
        if self.use_azure:
            return _provider_key_ok(s.azure_openai_api_key) and bool(s.azure_openai_endpoint)
        return _provider_key_ok(s.openai_api_key)

    def complete(self, spec, system, prompt, max_tokens=1200):
        s = get_settings()
        if self.use_azure:
            from openai import AzureOpenAI  # noqa: PLC0415

            client = AzureOpenAI(api_key=s.azure_openai_api_key,
                                 azure_endpoint=s.azure_openai_endpoint,
                                 api_version="2024-08-01-preview")
        else:
            from openai import OpenAI  # noqa: PLC0415

            client = OpenAI(api_key=s.openai_api_key)
        resp = client.chat.completions.create(
            model=spec.model, max_tokens=max_tokens,
            messages=[{"role": "system", "content": system},
                      {"role": "user", "content": prompt}],
        )
        u = resp.usage
        return LLMResponse(resp.choices[0].message.content or "",
                           u.prompt_tokens, u.completion_tokens)


class OSSProvider(BaseProvider):
    """Modelos open-source via endpoint OpenAI-compatível (vLLM/Ollama)."""

    name = "oss"

    def available(self) -> bool:
        return bool((get_settings().oss_model_base_url or "").strip())

    def complete(self, spec, system, prompt, max_tokens=1200):
        from openai import OpenAI  # noqa: PLC0415

        s = get_settings()
        client = OpenAI(base_url=s.oss_model_base_url, api_key=s.oss_model_api_key)
        resp = client.chat.completions.create(
            model=spec.model, max_tokens=max_tokens,
            messages=[{"role": "system", "content": system},
                      {"role": "user", "content": prompt}],
        )
        u = resp.usage
        return LLMResponse(resp.choices[0].message.content or "",
                           u.prompt_tokens if u else _estimate_tokens(prompt),
                           u.completion_tokens if u else 0)


def build_providers() -> dict[str, BaseProvider]:
    """Mapa provider-name -> instância. Em modo offline, tudo vira OfflineProvider."""
    if get_settings().factory_offline:
        offline = OfflineProvider()
        return {
            "anthropic": offline, "openai": offline, "azure_openai": offline,
            "oss": offline, "safe": SafeResponseProvider(),
        }
    return {
        "anthropic": AnthropicProvider(),
        "openai": OpenAIProvider(use_azure=False),
        "azure_openai": OpenAIProvider(use_azure=True),
        "oss": OSSProvider(),
        "safe": SafeResponseProvider(),
    }
