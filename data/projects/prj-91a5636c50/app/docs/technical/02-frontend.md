# Frontend da aplicação

## 1. Objetivo
SPA navegável que apresenta as telas da jornada e consome a API da app.

## 2. Escopo
- Incluído: navegação por telas, consumo de `/api`.
- Fora: build tooling (é self-contained, sem CDN).

## 3. Contexto
Entrypoint `app/frontend/index.html`; base da API = `location.pathname + '/api'`.

## 4. Requisitos relacionados
- Telas: Login, Escolher, selecionar, preencher, Confirmar, acompanhar, status. Menu, botão, voltar, próximo, tela, página. Produto, app, plataforma, simples, foco, mvp, intuitivo, claro. MVP viável, primeira versão, escopo, futuro, fase 2. Campos: nome, status, preço, documento, preencher. Erro, exceção, inválido, sem acesso, validação, feedback. Usuário, cliente, gestor, admin, persona. Conversão, métrica, satisfação, sucesso.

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
- Consome: /health, /v1/usuarios, /v1/usuarios/{usuarioId}, /v1/items, /v1/items/{itemId}, /v1/transacaos, /v1/transacaos/{transacaoId}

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
- 2026-07-12 — Documentação gerada automaticamente pela fábrica (agente 12 Reviewer).
