# Qualidade, segurança e entrega

## Responsividade
Breakpoints; layouts adaptativos; navegação; tabelas; formulários; modais; touch; teclado
virtual; orientação; conexão limitada.

## Acessibilidade
Semântica; headings; landmarks; labels; teclado; foco; contraste; leitor de tela; live
regions; mensagens de erro; reduced motion; zoom; touch targets. Implementar e testar.

## Conteúdo e localização
Labels; mensagens; erros; confirmações; empty states; ajuda; conteúdo legal; i18n;
formatação local; timezone; pluralização.

## Analytics e observabilidade
Eventos; funis; erros; Web Vitals; traces; correlation IDs; versão do build; feature flags;
falhas de API. Redaction e privacidade. Produzir `frontend-analytics-spec` e
`frontend-observability-spec`.

## Segurança
Validar: XSS; CSRF; CSP; token handling; redirects; uploads; dependencies; source maps;
dados no browser; secrets; clickjacking; DOM injection.

Produzir `frontend-security-report`. Nenhum secret no bundle.

## Mocks
Mock server ou handlers baseados nos contratos: sucesso; vazio; latência; erro; timeout;
permissões; processamento; conflito; rate limit.

## Testes
Unitários; componentes; hooks; adapters; formulários; integração; contrato; acessibilidade;
E2E; visual regression; responsividade; performance; segurança; smoke.

Produzir `frontend-test-report` e `visual-regression-baseline`.

## Performance
LCP; CLS; INP; bundle size; route size; image budgets; network budgets; API latency impact;
code splitting; lazy loading; caching; prefetch.

Produzir `frontend-performance-report`.

## Ambientes e configuração
Environment schema; configuration validation; configs de development/test/staging/
production; feature flags; endpoint mapping.

## Entrega
Build; assets; source maps controlados; container ou pacote quando aplicável; deployment
manifest; runtime configuration; health check; smoke test; rollback instructions.
