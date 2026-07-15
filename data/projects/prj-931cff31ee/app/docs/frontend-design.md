# Design de Front-end — Problema, dor, impacto e urgência. Estratégia, OKR

> Gerado pelo agente **08 Front-end Dev**, fundamentado na base de conhecimento de
> front-end (RAG) — JS/TS, design systems, Atomic Design, UX/a11y, performance, animação.

## 1. Telas (jornada)
Login, Escolher, selecionar, preencher, Confirmar, acompanhar, status. Menu, botão, voltar, próximo, tela, página. Produto, app, plataforma, simples, foco, mvp, intuitivo, claro. MVP viável, primeira versão, escopo, futuro, fase 2. Campos: nome, status, preço, documento, preencher. Erro, exceção, inválido, sem acesso, validação, feedback. Usuário, cliente, gestor, admin, persona. Conversão, métrica, satisfação, sucesso.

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
/health, /v1/usuarios, /v1/usuarios/{usuarioId}, /v1/items, /v1/items/{itemId}, /v1/transacaos, /v1/transacaos/{transacaoId}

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
