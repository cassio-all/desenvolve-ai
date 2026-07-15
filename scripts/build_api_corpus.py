#!/usr/bin/env python3
"""Gera o **corpus de conhecimento de design de API** do API Designer (agente 07).

Emite dois arquivos em `data/knowledge/api/`:

  1. `sources_manifest.jsonl` — catálogo de TODAS as fontes (guidelines REST, semântica HTTP,
     OpenAPI/JSON Schema, OAuth/segurança, AsyncAPI/GraphQL, tooling e APIs de referência),
     com metadados de governança e **política de ingestão** (`full_text` | `reference_only`).

  2. `frameworks_corpus.jsonl` — resumos curados, **autorais e livres de cópia protegida**,
     de cada padrão, com citação da fonte (conhecimento offline).

Rode `scripts/seed_api_knowledge.py` em seguida para ingerir tudo no ChromaDB.
"""

from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "data" / "knowledge" / "api"

MANIFEST: list[dict] = [
    # ---- Guidelines de design de API ----
    {"id": "google-aip", "source_title": "Google API Design Guide (AIP)",
     "owner": "Google", "framework": "Google AIP", "domain": "api-guidelines",
     "url": "https://docs.cloud.google.com/apis/design",
     "type": "web", "ingestion": "reference_only", "license": "Google docs (proprietary)",
     "classification": "public", "topics": ["resource-oriented", "standard-methods",
      "custom-methods", "naming"]},
    {"id": "ms-api-guidelines", "source_title": "Microsoft REST API Guidelines",
     "owner": "Microsoft", "framework": "Microsoft API", "domain": "api-guidelines",
     "url": "https://github.com/microsoft/api-guidelines",
     "type": "repo", "ingestion": "reference_only", "license": "CC BY 4.0",
     "classification": "public", "topics": ["rest", "versioning", "pagination", "errors"]},
    {"id": "zalando-guidelines", "source_title": "Zalando RESTful API Guidelines",
     "owner": "Zalando", "framework": "Zalando API", "domain": "api-guidelines",
     "url": "https://opensource.zalando.com/restful-api-guidelines/",
     "type": "web", "ingestion": "reference_only", "license": "CC BY 4.0",
     "classification": "public", "topics": ["rest", "conventions", "problem-json", "must-should"]},
    {"id": "ibm-api-handbook", "source_title": "IBM API Handbook",
     "owner": "IBM", "framework": "IBM API", "domain": "api-guidelines",
     "url": "https://cloud.ibm.com/docs/api-handbook?topic=api-handbook-intro",
     "type": "web", "ingestion": "reference_only", "license": "IBM docs (proprietary)",
     "classification": "public", "topics": ["rest", "handbook", "conventions"]},
    {"id": "heroku-http-api-design", "source_title": "HTTP API Design Guide (interagent/Heroku)",
     "owner": "interagent / Heroku", "framework": "HTTP API Design", "domain": "api-guidelines",
     "url": "https://github.com/interagent/http-api-design",
     "type": "repo", "ingestion": "reference_only", "license": "CC / MIT",
     "classification": "public", "topics": ["rest", "conventions", "pragmatic"]},
    {"id": "apistylebook", "source_title": "API Stylebook",
     "owner": "API Stylebook", "framework": "API Stylebook", "domain": "api-guidelines",
     "url": "https://apistylebook.com/",
     "type": "web", "ingestion": "reference_only", "license": "aggregator",
     "classification": "public", "topics": ["design-guidelines", "topics", "companies"]},

    # ---- PDFs (ingestão full_text — RFCs IETF, redistribuição livre) ----
    {"id": "rfc-9110", "source_title": "RFC 9110 — HTTP Semantics",
     "owner": "IETF", "framework": "RFC 9110", "domain": "http",
     "url": "https://www.rfc-editor.org/rfc/rfc9110.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "IETF Trust (free redistribution)",
     "classification": "public", "topics": ["methods", "status-codes", "idempotent", "safe",
      "content-negotiation", "conditional-requests"]},
    {"id": "rfc-9457", "source_title": "RFC 9457 — Problem Details for HTTP APIs",
     "owner": "IETF", "framework": "RFC 9457", "domain": "http",
     "url": "https://www.rfc-editor.org/rfc/rfc9457.pdf",
     "type": "pdf", "ingestion": "full_text", "license": "IETF Trust (free redistribution)",
     "classification": "public", "topics": ["problem+json", "type", "title", "status",
      "detail", "instance"]},

    # ---- Especificações / standards ----
    {"id": "openapi-3-2", "source_title": "OpenAPI Specification 3.2.0",
     "owner": "OpenAPI Initiative", "framework": "OpenAPI", "domain": "spec",
     "url": "https://spec.openapis.org/oas/v3.2.0.html",
     "type": "web", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["paths", "operations", "components", "schemas"]},
    {"id": "json-schema-2020-12", "source_title": "JSON Schema draft 2020-12",
     "owner": "JSON Schema", "framework": "JSON Schema", "domain": "spec",
     "url": "https://json-schema.org/draft/2020-12",
     "type": "web", "ingestion": "reference_only", "license": "open",
     "classification": "public", "topics": ["validation", "ref", "formats", "vocabulary"]},
    {"id": "oauth-2-1", "source_title": "OAuth 2.1 (draft-ietf-oauth-v2-1)",
     "owner": "IETF", "framework": "OAuth 2.1", "domain": "security",
     "url": "https://datatracker.ietf.org/doc/draft-ietf-oauth-v2-1/",
     "type": "ref", "ingestion": "reference_only", "license": "IETF",
     "classification": "public", "topics": ["authorization-code", "pkce", "scopes", "tokens"]},
    {"id": "asyncapi", "source_title": "AsyncAPI",
     "owner": "AsyncAPI Initiative", "framework": "AsyncAPI", "domain": "event-driven",
     "url": "https://www.asyncapi.com/",
     "type": "web", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["events", "channels", "messages", "bindings"]},
    {"id": "graphql", "source_title": "GraphQL",
     "owner": "GraphQL Foundation", "framework": "GraphQL", "domain": "api-style",
     "url": "https://graphql.org/",
     "type": "web", "ingestion": "reference_only", "license": "OWFa / MIT",
     "classification": "public", "topics": ["schema", "queries", "mutations", "subscriptions"]},

    # ---- Ebooks / livros ----
    {"id": "apigee-web-api-design", "source_title": "Web API Design: The Missing Link (Apigee)",
     "owner": "Google / Apigee", "framework": "Apigee", "domain": "api-guidelines",
     "url": "https://cloud.google.com/files/apigee/apigee-web-api-design-the-missing-link-ebook.pdf",
     "type": "pdf", "ingestion": "reference_only", "license": "Google (freely distributed)",
     "classification": "public", "topics": ["pragmatic-rest", "nouns", "versioning", "errors"]},
    {"id": "infoq-web-api-design", "source_title": "Web API Design (InfoQ / Brian Mulloy)",
     "owner": "InfoQ", "framework": "Web API Design", "domain": "api-guidelines",
     "url": "https://www.infoq.com/news/2012/03/web-api-design-book/",
     "type": "web", "ingestion": "reference_only", "license": "InfoQ (proprietary)",
     "classification": "public", "topics": ["rest", "pragmatic", "book"]},
    {"id": "redhat-api-owners-manual", "source_title": "API Owner's Manual (Red Hat)",
     "owner": "Red Hat", "framework": "Red Hat API", "domain": "api-guidelines",
     "url": "https://www.redhat.com/en/resources/api-owners-manual-ebook",
     "type": "web", "ingestion": "reference_only", "license": "Red Hat (proprietary)",
     "classification": "public", "topics": ["api-program", "lifecycle", "governance"]},
    {"id": "nordic-apis-ebooks", "source_title": "Nordic APIs eBooks",
     "owner": "Nordic APIs", "framework": "Nordic APIs", "domain": "api-guidelines",
     "url": "https://nordicapis.com/ebooks/",
     "type": "web", "ingestion": "reference_only", "license": "Nordic APIs",
     "classification": "public", "topics": ["api-strategy", "security", "design"]},

    # ---- Segurança ----
    {"id": "owasp-api-security", "source_title": "OWASP API Security Project (API Top 10)",
     "owner": "OWASP", "framework": "OWASP API Security", "domain": "security",
     "url": "https://owasp.org/www-project-api-security/",
     "type": "web", "ingestion": "reference_only", "license": "CC BY-SA",
     "classification": "public", "topics": ["bola", "broken-auth", "bfla", "ssrf",
      "rate-limiting", "inventory"]},

    # ---- Tooling ----
    {"id": "openapi-specification-repo", "source_title": "OpenAPI Specification (repo)",
     "owner": "OpenAPI Initiative", "framework": "OpenAPI", "domain": "tooling",
     "url": "https://github.com/oai/openapi-specification",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["spec", "versions", "schema"]},
    {"id": "github-rest-api-description", "source_title": "GitHub REST API description (OpenAPI)",
     "owner": "GitHub", "framework": "OpenAPI", "domain": "reference-api",
     "url": "https://github.com/github/rest-api-description",
     "type": "repo", "ingestion": "reference_only", "license": "MIT",
     "classification": "public", "topics": ["openapi", "real-world", "reference"]},
    {"id": "spectral", "source_title": "Spectral (API linter)",
     "owner": "Stoplight", "framework": "Spectral", "domain": "tooling",
     "url": "https://github.com/stoplightio/spectral/",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["linting", "rulesets", "governance", "ci"]},
    {"id": "openapi-generator", "source_title": "OpenAPI Generator",
     "owner": "OpenAPITools", "framework": "OpenAPI Generator", "domain": "tooling",
     "url": "https://github.com/openapitools/openapi-generator/",
     "type": "repo", "ingestion": "reference_only", "license": "Apache-2.0",
     "classification": "public", "topics": ["codegen", "clients", "servers", "contract-first"]},
    {"id": "redocly-lint", "source_title": "Redocly CLI (lint)",
     "owner": "Redocly", "framework": "Redocly", "domain": "tooling",
     "url": "https://redocly.com/docs/cli/commands/lint",
     "type": "web", "ingestion": "reference_only", "license": "Redocly docs",
     "classification": "public", "topics": ["lint", "bundle", "docs", "governance"]},
    {"id": "awesome-openapi3", "source_title": "Awesome OpenAPI 3 (tools)",
     "owner": "APIs.guru", "framework": "OpenAPI", "domain": "tooling",
     "url": "https://github.com/APIs-guru/awesome-openapi3/blob/master/docs/_data/tools.yaml",
     "type": "repo", "ingestion": "reference_only", "license": "list",
     "classification": "public", "topics": ["tools", "landscape", "openapi"]},

    # ---- APIs de referência / Open Banking / gateway ----
    {"id": "openbanking-brasil", "source_title": "Open Banking Brasil (specs)",
     "owner": "Open Banking Brasil", "framework": "Open Banking BR", "domain": "reference-api",
     "url": "https://github.com/OpenBanking-Brasil/",
     "type": "repo", "ingestion": "reference_only", "license": "open",
     "classification": "public", "topics": ["fapi", "consent", "financial-apis", "security"]},
    {"id": "openbanking-uk", "source_title": "Open Banking UK read/write API specs",
     "owner": "OpenBankingUK", "framework": "Open Banking UK", "domain": "reference-api",
     "url": "https://github.com/OpenBankingUK/read-write-api-specs/",
     "type": "repo", "ingestion": "reference_only", "license": "open",
     "classification": "public", "topics": ["read-write", "consent", "swagger", "standards"]},
    {"id": "stripe-idempotency", "source_title": "Stripe API — Idempotent Requests",
     "owner": "Stripe", "framework": "Stripe", "domain": "reference-api",
     "url": "https://docs.stripe.com/api/idempotent_requests",
     "type": "web", "ingestion": "reference_only", "license": "Stripe docs",
     "classification": "public", "topics": ["idempotency-key", "retries", "replay"]},
    {"id": "github-rest-docs", "source_title": "GitHub REST API docs",
     "owner": "GitHub", "framework": "GitHub API", "domain": "reference-api",
     "url": "https://docs.github.com/en/rest/",
     "type": "web", "ingestion": "reference_only", "license": "GitHub docs",
     "classification": "public", "topics": ["pagination", "rate-limit", "auth", "media-types"]},
    {"id": "twilio-errors", "source_title": "Twilio API — Errors",
     "owner": "Twilio", "framework": "Twilio", "domain": "reference-api",
     "url": "https://www.twilio.com/docs/api/errors/",
     "type": "web", "ingestion": "reference_only", "license": "Twilio docs",
     "classification": "public", "topics": ["error-codes", "stable-codes", "docs"]},
    {"id": "azure-apim", "source_title": "Azure API Management — Key Concepts",
     "owner": "Microsoft", "framework": "Azure APIM", "domain": "api-management",
     "url": "https://learn.microsoft.com/en-us/azure/api-management/api-management-key-concepts/",
     "type": "web", "ingestion": "reference_only", "license": "Microsoft docs (proprietary)",
     "classification": "public", "topics": ["gateway", "products", "policies", "developer-portal"]},
]


# --------------------------------------------------------------------------- #
# Corpus curado (resumos autorais — conhecimento offline)                     #
# --------------------------------------------------------------------------- #
def _c(cid, title, owner, url, framework, domain, section, text, topics):
    return {"id": f"corpus::{cid}", "source_title": title, "owner": owner, "url": url,
            "framework": framework, "domain": domain, "type": "corpus",
            "ingestion": "full_text", "classification": "public",
            "license": "resumo autoral (paráfrase), fonte citada",
            "metadata": {"section": section, "topics": topics}, "text": text}


CORPUS: list[dict] = [
    _c("rest-resource-design", "Resource-oriented API design", "Google AIP / Zalando / Microsoft",
       "https://docs.cloud.google.com/apis/design", "REST Design", "api-guidelines",
       "Recursos e métodos",
       "APIs REST devem ser orientadas a recursos (substantivos), não a ações (RPC). Use "
       "coleções no plural e identificadores no path: GET/POST /customers, "
       "GET/PATCH/DELETE /customers/{customerId}, GET /customers/{customerId}/orders. Métodos "
       "padrão mapeiam CRUD: GET (ler, seguro), POST (criar), PUT (substituir), PATCH "
       "(atualizar parcial), DELETE (remover). Para operações que não são CRUD natural, use "
       "métodos customizados explícitos (POST /orders/{id}:cancel). Path em kebab-case, "
       "propriedades JSON em camelCase, IDs como string, datas em RFC 3339. Não exponha nomes "
       "de tabela/framework no path.",
       ["resources", "plural-nouns", "standard-methods", "custom-methods", "naming"]),
    _c("http-semantics", "HTTP Semantics", "IETF (RFC 9110)",
       "https://www.rfc-editor.org/rfc/rfc9110.pdf", "RFC 9110", "http", "Métodos e status",
       "O RFC 9110 define a semântica de HTTP. Métodos seguros (GET, HEAD, OPTIONS) não alteram "
       "estado; métodos idempotentes (GET, PUT, DELETE, HEAD) podem ser repetidos com o mesmo "
       "efeito — POST não é idempotente por padrão (use Idempotency-Key). Classes de status: "
       "2xx sucesso (200 OK, 201 Created + Location, 202 Accepted, 204 No Content), 3xx "
       "redirecionamento e cache, 4xx erro do cliente (400, 401, 403, 404, 405, 409, 412, 415, "
       "422, 429), 5xx erro do servidor (500, 502, 503, 504). Suporta negociação de conteúdo, "
       "requisições condicionais (ETag/If-Match para concorrência otimista) e controle de cache.",
       ["methods", "status-codes", "idempotent", "safe", "etag", "conditional"]),
    _c("problem-details", "Problem Details for HTTP APIs", "IETF (RFC 9457)",
       "https://www.rfc-editor.org/rfc/rfc9457.pdf", "RFC 9457", "http", "Erros padronizados",
       "O RFC 9457 padroniza erros de API com media type application/problem+json. Campos "
       "canônicos: type (URI que identifica o tipo do problema), title (resumo legível), "
       "status (código HTTP), detail (explicação específica da ocorrência) e instance (URI da "
       "ocorrência). Extensões comuns e recomendadas: code (código de erro estável), "
       "correlationId/traceId e errors[] (erros de validação por campo). Não vaze detalhes "
       "internos (stack traces, SQL). Mantenha códigos de erro estáveis e documentados — é o "
       "contrato de erro que os consumidores tratam programaticamente.",
       ["problem+json", "type", "title", "status", "detail", "instance", "correlationId"]),
    _c("openapi", "OpenAPI Specification", "OpenAPI Initiative",
       "https://spec.openapis.org/oas/v3.2.0.html", "OpenAPI", "spec", "Contract-first",
       "OpenAPI descreve APIs HTTP de forma legível por máquina: info, servers, paths "
       "(operations com parameters, requestBody, responses), e components reutilizáveis "
       "(schemas, responses, parameters, securitySchemes, examples). Adote design-first: "
       "escreva/gere o contrato antes do código, valide-o com linters (Spectral/Redocly) e "
       "gere clientes/servidores e docs a partir dele (OpenAPI Generator). O contrato é a fonte "
       "única da verdade entre front e back e habilita testes de contrato e mocks.",
       ["paths", "operations", "components", "schemas", "security-schemes"]),
    _c("json-schema", "JSON Schema 2020-12", "JSON Schema",
       "https://json-schema.org/draft/2020-12", "JSON Schema", "spec", "Validação",
       "JSON Schema (draft 2020-12, base do OpenAPI 3.1+) valida a estrutura de payloads: "
       "types, required, enum, formatos (date-time, email, uuid), restrições (minimum, "
       "maxLength, pattern), composição (allOf/anyOf/oneOf), $ref para reuso e "
       "additionalProperties:false para rejeitar campos desconhecidos quando a extensibilidade "
       "não é intencional. Reuse schemas em components e versione-os junto ao contrato.",
       ["validation", "ref", "formats", "additionalProperties", "composition"]),
    _c("versioning", "Versionamento e evolução de API", "Microsoft / Zalando / Apigee",
       "https://github.com/microsoft/api-guidelines", "API Versioning", "api-guidelines",
       "Compatibilidade",
       "Prefira evolução compatível: adicionar campos/endpoints é não-quebra; remover/renomear "
       "campos, mudar tipos, tornar opcional obrigatório ou alterar semântica são breaking "
       "changes. Estratégias de versão: no path (/v1), por header ou por media type; escolha uma "
       "e seja consistente. Sinalize deprecação (header Deprecation/Sunset, docs), dê prazo de "
       "migração e mantenha versões antigas por uma janela. Trate campos desconhecidos com "
       "tolerância no cliente (robustness principle) e rejeite-os no servidor quando a "
       "extensibilidade não for intencional.",
       ["breaking-changes", "path-versioning", "deprecation", "sunset"]),
    _c("pagination", "Paginação, filtros e ordenação", "Google AIP / GitHub / Stripe",
       "https://docs.cloud.google.com/apis/design", "Pagination", "api-guidelines", "Listas",
       "Para coleções, prefira cursor pagination (pageToken/nextPageToken) em listas grandes ou "
       "mutáveis — é estável sob inserções/remoções; offset/limit é simples mas sofre com drift "
       "e custo em páginas profundas. Retorne metadados de paginação (nextPageToken, hasMore) "
       "junto de data[]. Filtros e ordenação com nomes explícitos e documentados "
       "(?status=paid&sort=-createdAt). Defina limites máximos de page size e comportamento "
       "default.",
       ["cursor", "offset", "pageToken", "filtering", "sorting"]),
    _c("idempotency", "Idempotência de requisições", "Stripe / IETF",
       "https://docs.stripe.com/api/idempotent_requests", "Idempotency", "api-guidelines",
       "Retries seguros",
       "Operações com efeito colateral e risco de retry (POST de criação/pagamento) devem "
       "aceitar um header Idempotency-Key (UUID gerado pelo cliente). O servidor persiste a "
       "chave e a resposta; um replay com a mesma chave retorna a resposta original sem "
       "reexecutar o efeito. Defina: escopo da chave (por endpoint/usuário), janela de retenção, "
       "resposta em replay e tratamento de payload divergente com a mesma chave (409/422). GET, "
       "PUT e DELETE já são idempotentes por semântica HTTP.",
       ["idempotency-key", "retries", "replay", "conflict"]),
    _c("auth", "Autenticação e autorização", "IETF (OAuth 2.1)",
       "https://datatracker.ietf.org/doc/draft-ietf-oauth-v2-1/", "OAuth 2.1", "security",
       "AuthN/AuthZ",
       "Para APIs de terceiros/usuário, use OAuth 2.1: authorization code flow com PKCE, tokens "
       "de acesso Bearer de vida curta e refresh tokens; escopos declaram permissões por "
       "operação. Para serviço-a-serviço, client credentials ou mTLS. Marque endpoints públicos "
       "explicitamente; endpoints protegidos declaram securitySchemes e scopes no OpenAPI. A "
       "autorização deve checar posse/política do recurso (evitar BOLA), não só autenticação. "
       "API keys servem para identificação/quotas, não como autorização forte.",
       ["oauth", "pkce", "scopes", "bearer", "mtls", "api-keys"]),
    _c("api-security", "OWASP API Security Top 10", "OWASP",
       "https://owasp.org/www-project-api-security/", "OWASP API Security", "security",
       "Riscos de API",
       "O OWASP API Security Top 10 lista os principais riscos: BOLA (Broken Object Level "
       "Authorization — checar posse do objeto), Broken Authentication, Broken Object Property "
       "Level Authorization (expor/aceitar campos sensíveis), Unrestricted Resource Consumption "
       "(faltar rate limit/quota), Broken Function Level Authorization (BFLA), Unrestricted "
       "Access to Sensitive Business Flows, SSRF, Security Misconfiguration, Improper Inventory "
       "Management (versões/endpoints fantasmas) e Unsafe Consumption of APIs. Use como checklist "
       "de segurança por endpoint, junto com a validação de entrada e a não-exposição de "
       "campos sensíveis por default.",
       ["bola", "broken-auth", "bfla", "ssrf", "rate-limiting", "inventory"]),
    _c("rate-limiting", "Rate limiting e quotas", "Azure APIM / GitHub",
       "https://learn.microsoft.com/en-us/azure/api-management/api-management-key-concepts/",
       "Rate Limiting", "api-management", "Throttling",
       "Proteja a API com rate limiting e quotas: responda 429 Too Many Requests com header "
       "Retry-After e exponha limites via headers (ex.: RateLimit-Limit/Remaining/Reset). "
       "Diferencie limites por cliente/produto/plano. Em gateways de API management (Azure APIM, "
       "Apigee), aplique políticas de throttling, autenticação, transformação e caching na borda, "
       "com produtos, assinaturas e portal do desenvolvedor. Nesta fábrica, o equivalente é o "
       "middleware de throttling (slowapi) na camada de API Management.",
       ["429", "retry-after", "quota", "gateway", "policies"]),
    _c("asyncapi-events", "AsyncAPI e APIs orientadas a eventos", "AsyncAPI Initiative",
       "https://www.asyncapi.com/", "AsyncAPI", "event-driven", "Eventos e webhooks",
       "Para comunicação assíncrona/eventos, o AsyncAPI descreve channels, messages, payloads e "
       "bindings (Kafka, AMQP, WebSocket, MQTT) — o análogo do OpenAPI para event-driven. "
       "Webhooks são eventos HTTP push para consumidores: defina o schema do evento, entrega com "
       "retries e backoff, deduplicação (idempotência), assinatura/HMAC para autenticidade e um "
       "endpoint de verificação. Versione o schema do evento e documente a política de entrega.",
       ["channels", "messages", "webhooks", "hmac", "retries"]),
    _c("graphql-vs-rest", "GraphQL vs REST", "GraphQL Foundation",
       "https://graphql.org/", "GraphQL", "api-style", "Escolha de estilo",
       "GraphQL expõe um schema tipado único com queries (leitura), mutations (escrita) e "
       "subscriptions (tempo real); o cliente pede exatamente os campos que precisa, evitando "
       "over/under-fetching — útil para front-ends ricos e BFF. Custos: caching HTTP mais "
       "complexo, risco de queries caras (limite profundidade/complexidade), e autorização por "
       "campo. REST é mais simples, cacheável e universal. Escolha por caso: REST para recursos "
       "estáveis e integração ampla; GraphQL para agregação flexível de dados no cliente.",
       ["schema", "queries", "mutations", "over-fetching", "bff"]),
    _c("governance-linting", "Governança e linting de API", "Stoplight / Redocly",
       "https://github.com/stoplightio/spectral/", "API Governance", "tooling", "Style guides",
       "Padronize APIs com um style guide executável: Spectral e Redocly CLI validam o contrato "
       "OpenAPI/AsyncAPI contra rulesets (naming, obrigatoriedade de exemplos, problem+json, "
       "segurança declarada, versionamento), rodando no CI como gate. Assim as convenções "
       "deixam de ser recomendação e viram verificação automática. Combine com revisão de "
       "breaking changes (diff de contrato) antes do merge.",
       ["spectral", "redocly", "rulesets", "ci-gate", "breaking-change-diff"]),
    _c("contract-first", "Contract-first e geração de código", "OpenAPITools",
       "https://github.com/openapitools/openapi-generator/", "Contract-First", "tooling",
       "Design-first",
       "No fluxo design-first, o contrato OpenAPI é escrito/revisado antes do código e vira a "
       "fonte da verdade: gere SDKs de cliente, stubs de servidor, documentação e mocks com "
       "OpenAPI Generator, e valide implementações com testes de contrato (provider/consumer). "
       "Isso desacopla front (08) e back (09) — ambos programam contra o mesmo contrato — e "
       "detecta divergências cedo. Contratos versionados evitam quebras silenciosas.",
       ["codegen", "mocks", "contract-testing", "sdk", "single-source-of-truth"]),
    _c("api-management", "API Management e o programa de APIs", "Microsoft / Apigee / Red Hat",
       "https://learn.microsoft.com/en-us/azure/api-management/api-management-key-concepts/",
       "API Management", "api-management", "Gateway e ciclo de vida",
       "Um gateway de API management (Azure APIM, Apigee) centraliza borda: autenticação, "
       "throttling/quota, transformação, caching, versionamento e observabilidade, expondo APIs "
       "como produtos com assinaturas e portal do desenvolvedor. Além da tecnologia, um programa "
       "de APIs cuida do ciclo de vida (design→publicação→deprecação), governança, "
       "descoberta/catálogo e DX (documentação, exemplos, changelog). Nesta fábrica, a camada "
       "API Management é a FastAPI + middleware (auth por API key, throttling).",
       ["gateway", "products", "developer-portal", "lifecycle", "dx"]),
    _c("dx-docs", "Developer Experience e documentação", "Nordic APIs / Redocly",
       "https://nordicapis.com/ebooks/", "API DX", "api-guidelines", "Consumibilidade",
       "A qualidade de uma API se mede pela facilidade de consumo (DX): documentação gerada do "
       "contrato com exemplos executáveis, mensagens de erro acionáveis (problem+json com code), "
       "consistência de convenções, changelog e política de deprecação claros, SDKs e um "
       "getting-started curto. Nomes previsíveis, defaults sensatos e erros claros reduzem o "
       "tempo até a primeira chamada bem-sucedida — o principal KPI de adoção de API.",
       ["documentation", "examples", "changelog", "sdk", "consistency"]),
]


def _write_jsonl(path: Path, rows: list[dict]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", encoding="utf-8") as fh:
        for row in rows:
            fh.write(json.dumps(row, ensure_ascii=False) + "\n")


def main() -> None:
    _write_jsonl(OUT / "sources_manifest.jsonl", MANIFEST)
    _write_jsonl(OUT / "frameworks_corpus.jsonl", CORPUS)
    print(f"manifesto:  {len(MANIFEST):>2} fontes  → {OUT / 'sources_manifest.jsonl'}")
    print(f"corpus:     {len(CORPUS):>2} resumos → {OUT / 'frameworks_corpus.jsonl'}")
    pdfs = [m for m in MANIFEST if m["type"] == "pdf" and m["ingestion"] == "full_text"]
    print(f"PDFs full_text (ingestão real): {', '.join(m['id'] for m in pdfs)}")


if __name__ == "__main__":
    main()
