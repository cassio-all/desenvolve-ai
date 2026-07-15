# Design de Front-end — Portal de Reembolsos. Problema: colaboradores perdem horas

> Gerado pelo agente **08 Front-end Dev**, fundamentado na base de conhecimento de
> front-end (RAG) — JS/TS, design systems, Atomic Design, UX/a11y, performance, animação.

## 1. Telas (jornada)
Login e acesso, Escolher, selecionar e preencher formulário, Confirmar e acompanhar status, Menu, botão, voltar e próximo entre telas e páginas com navegação. Produto/app/plataforma simples, com foco, MVP mínimo, intuitivo, claro e rápido. MVP viável na primeira versão com escopo; futuro em fase 2/backlog. Campos: nome, status, preço, documento, histórico. Trata erro, exceção, campo incompleto, sem acesso e recusado, com validação e feedback. Usuário: cliente, gestor, operador, admin (persona). Métrica: conversão, tempo economizado, satisfação e sucesso.

## 2. Stack e entrega
- vanilla SPA (design premium self-contained)
- Entrypoint: `app/frontend/index.html`

## 3. Taxonomia de componentes
ui (átomos), layout, domain (features), feedback

## 4. Acessibilidade
- HTML semântico
- navegação por teclado + foco visível
- contraste ≥ 4.5:1
- prefers-reduced-motion

## 5. Performance
- Core Web Vitals (LCP/CLS/INP)
- assets self-contained (sem CDN)
- transform/opacity nas animações

## 6. Animação/microinterações
- blur-fade na entrada
- gradiente animado
- easing ease-out 150–300ms

## 7. Integração com API
/health, /v1/colaboradors, /v1/colaboradors/{colaboradorId}, /v1/solicitacaos, /v1/solicitacaos/{solicitacaoId}, /v1/aprovacaos, /v1/aprovacaos/{aprovacaoId}, /v1/anexos, /v1/anexos/{anexoId}

## 8. Referências de design (repos via MCP github)
- **premium_effects:** magicuidesign/magicui
- **landing_base:** ['leoMirandaa/shadcn-landing-page', 'launch-ui/launch-ui']
- **blocks:** PageAI-Pro/page-ui
- **product_reference:** dubinc/dub
- **platform_architecture:** vercel/platforms
- **engineering_base:** ['ixartz/Next-JS-Landing-Page-Starter-Template', 'steven-tey/precedent', 'shadcn-ui/taxonomy']

## 9. Decisões de arquitetura (ADRs)
### ADR-FE01 — SPA premium self-contained com efeitos em CSS/JS puro e a11y por padrão (aceito)
- **Contexto:** Entrega estática servida pelo portal, offline-first, sem dependência de CDN em runtime; estética ancorada em Magic UI/shadcn.
- **Decisão:** HTML/CSS/JS self-contained, HTML semântico, tokens de tema claro/escuro, efeitos (blur-fade/dot-pattern) reproduzidos sem CDN e respeitando prefers-reduced-motion.
- **Consequências:** Portabilidade e performance; menos ergonomia que um framework — mitigado por taxonomia de componentes e padrões documentados.

## 10. Frameworks aplicados
Animation, Carbon, Design Systems, JavaScript, Laws of UX, Motion, Patterns.dev, Usability, WCAG/ARIA

## 11. Referências (RAG — base de conhecimento de front-end)
- Design systems e tokens (shadcn / Radix / IBM Carbon / GOV.UK) — Design Systems, p. 1 · https://github.com/shadcn-ui/ui/
- Carbon Design System (IBM) (IBM) — Carbon, Fonte recomendada (referência) · https://github.com/carbon-design-system/carbon/
- specs
- Acessibilidade (WCAG/ARIA) (Mozilla (MDN) / W3C) — WCAG/ARIA, p. 1 · https://developer.mozilla.org/en-US/docs/Web/Accessibility
- Eloquent JavaScript (3rd ed.) (Marijn Haverbeke) — JavaScript, p. 221 · https://eloquentjavascript.net/Eloquent_JavaScript.pdf
- Learning Patterns (patterns.dev) (Lydia Hallie & Addy Osmani) — Patterns.dev, p. 326–327 · https://archive.org/download/learning-patterns/learning-patterns-final-v1.1.pdf
- docs
- Animação e microinterações (Motion / GSAP) — Animation, p. 1 · https://motion.dev/
- Motion (Framer Motion / Motion One) (Motion) — Motion, Fonte recomendada (referência) · https://motion.dev/
- nota.md
- Laws of UX (Jon Yablonski) — Laws of UX, p. 1 · https://lawsofux.com/
- Usabilidade (Don't Make Me Think) (Steve Krug) — Usability, p. 1 · https://sensible.com/dont-make-me-think/
