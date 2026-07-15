# Frontend da aplicação

## 1. Objetivo
SPA navegável que apresenta as telas da jornada e consome a API da app.

## 2. Escopo
- Incluído: navegação por telas, consumo de `/api`.
- Fora: build tooling (é self-contained, sem CDN).

## 3. Contexto
Entrypoint `app/frontend/index.html`; base da API = `location.pathname + '/api'`.

## 4. Requisitos relacionados
- Telas: Login e acesso, Escolher, selecionar e preencher formulário, Confirmar e acompanhar status, Menu, botão, voltar e próximo entre telas e páginas com navegação. Produto/app/plataforma simples, com foco, MVP mínimo, intuitivo, claro e rápido. MVP viável na primeira versão com escopo; futuro em fase 2/backlog. Campos: nome, status, preço, documento, histórico. Trata erro, exceção, campo incompleto, sem acesso e recusado, com validação e feedback. Usuário: cliente, gestor, operador, admin (persona). Métrica: conversão, tempo economizado, satisfação e sucesso.

## 5. Restrições
- HTML/CSS/JS puro, self-contained, sem dependências externas.

## 6. Premissas
- Servido pela fábrica em `/apps/<id>/`; API no mesmo path + `/api`.

## 7. Arquitetura
- SPA single-file; taxonomia: ui (átomos), layout, domain (features), feedback

## 8. Responsabilidades
- Renderizar telas e buscar dados do backend via proxy.

## 9. Fluxos de execução
- Carrega → busca `/api/health` e a 1ª coleção → renderiza amostra.

## 10. Interfaces
- Consome: /health, /v1/colaboradors, /v1/colaboradors/{colaboradorId}, /v1/solicitacaos, /v1/solicitacaos/{solicitacaoId}, /v1/aprovacaos, /v1/aprovacaos/{aprovacaoId}, /v1/anexos, /v1/anexos/{anexoId}

## 11. Modelo de dados
- Consome as entidades expostas pelo backend (ver doc de backend).

## 12. Configuração
- Nenhuma; base de API derivada do path de servição.

## 13. Segurança
- Sem segredos no cliente; conteúdo do backend tratado como não confiável.

## 14. Observabilidade
- Erros de fetch tratados com fallback visual.

## 15. Resiliência
- Se a API falhar, exibe estado de indisponibilidade sem quebrar a UI.

## 16. Desempenho e capacidade
- Core Web Vitals (LCP/CLS/INP)
- assets self-contained (sem CDN)
- transform/opacity nas animações

## 17. Modos de falha
- API indisponível → mensagem amigável; navegação continua.

## 18. Deployment
- Servido estaticamente pela fábrica em `/apps/<id>/`.

## 19. Testes
- Verificação visual + navegação; acessibilidade: HTML semântico, navegação por teclado + foco visível, contraste ≥ 4.5:1, prefers-reduced-motion

## 20. Decisões arquiteturais
- ADR-FE01 — SPA premium self-contained com efeitos em CSS/JS puro e a11y por padrão (aceito)

## 21. Limitações conhecidas
- Sem framework; ergonomia limitada em telas complexas.

## 22. Procedimentos de manutenção
- Edite `app/frontend/index.html` (single-file).

## 23. Histórico de alterações
- 2026-07-11 — Documentação gerada automaticamente pela fábrica (agente 12 Reviewer).
