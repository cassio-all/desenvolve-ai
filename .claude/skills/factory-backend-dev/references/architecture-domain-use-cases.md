# Arquitetura, domínio e casos de uso

## Arquitetura do Back-end

Produzir `backend-architecture`: runtime; framework; bounded contexts; módulos; camadas;
dependency rules; domain model; application services; ports; adapters; repositories;
integration clients; events; jobs; observability; deployment.

## Estrutura recomendada

```text
app/backend/
├── bootstrap/
├── domains/
│   └── <bounded-context>/
│       ├── domain/
│       ├── application/
│       ├── infrastructure/
│       └── interfaces/
├── shared/
├── migrations/
├── tests/
├── workers/
└── main.py
```

Adaptar à complexidade do projeto. Domínio **não** acoplado a FastAPI, SQLAlchemy ou infra.

## Modelo de domínio

Produzir: entidades; value objects; agregados; invariantes; serviços de domínio; políticas;
comandos; consultas; eventos de domínio.

Artefato: `backend-domain-model`.

## Casos de uso

Para cada capacidade: ator; comando ou consulta; pré-condições; regras; transação;
repositórios; integrações; eventos; erros; auditoria; critérios de aceite.

Artefato: `backend-use-case-catalog`.

## Implementação dos contratos

Produzir `backend-api-implementation-matrix`:

```text
operação → handler → caso de uso → domínio → repositório/integração
→ autorização → evento → teste
```

Nenhuma operação do escopo sem implementação ou justificativa. Não criar endpoint sem
capacidade, consumidor ou requisito.

## Controllers e transportes

Adapters para: REST; GraphQL; gRPC; eventos; webhooks; workers; comandos administrativos.

Controllers devem: validar transporte; autenticar; invocar caso de uso; mapear resultados e
erros; **não** conter regra de domínio. Não expor tabelas físicas como modelo de API.
