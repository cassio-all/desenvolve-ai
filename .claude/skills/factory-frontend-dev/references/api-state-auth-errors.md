# API, estado, formulários, auth e erros

## Integração com APIs

Produzir: clientes tipados; adapters; interceptors; autenticação; correlação; timeout;
cancelamento; retry controlado; serialização; upload; download; streaming; subscriptions.

Utilizar geração a partir de OpenAPI, GraphQL ou Protobuf quando compatível. Não acessar
API não registrada.

## Mapeamento tela–API

Produzir `frontend-api-binding-matrix`:

```text
tela → interação → capacidade → operação → request → response → estado → erro → teste
```

Nenhuma interação remota pode ficar sem vínculo.

## View models

Separar: API DTO; domain model; view model; form model. Toda transformação em adapter
testável. Não acoplar ao modelo físico do banco.

## Estado e cache

Por domínio: estado local; global; servidor; cache; invalidação; optimistic update;
rollback; persistência; sincronização; real time.

Produzir `frontend-state-model`.

## Formulários

Schema; validação; máscaras; dependências; dirty state; autosave; submit; duplicidade;
preservação; erros; acessibilidade.

Produzir `frontend-form-contracts`.

## Autenticação e autorização

Login; logout; callback; refresh; expiração; sessão; MFA quando aplicável; rotas e
componentes protegidos; field visibility; tenant context; acesso negado.

Produzir `frontend-auth-model`. Ocultação visual ≠ autorização. O Back-end permanece
responsável pela autorização definitiva.

## Erros

Consumir `api-error-catalog` → `frontend-error-mapping`. Cobrir: validação; autenticação;
autorização; conflito; negócio; timeout; indisponibilidade; rate limit; dependência
externa; dados insuficientes; processamento assíncrono; erro desconhecido.

## Operações assíncronas e real time

Polling; SSE; WebSocket; subscriptions; progress; cancelamento; retomada; background
operations; notificações; cache invalidation.

## Dados e IA na UI

Quando houver previsões/inferências: resultado; confiança; explicação; versão; timestamp;
alertas; necessidade de revisão; override; feedback. Não apresentar score sem significado
operacional.
