# Referências de design (via MCP)

Os agentes **03 UX/UI** e **08 Front-end Dev** consultam estes repositórios pelo servidor MCP
`github` como sistema de design — **com preferência ao premium (Magic UI)**. Aplica-se tanto
ao **portal da fábrica** quanto às **aplicações geradas**.

## Curadoria (preferência ao premium)

| Camada | Repositório | Por que |
|---|---|---|
| **Efeito premium (wow)** ⭐ | `magicuidesign/magicui` | Componentes animados (border-beam, shine, particles, number-ticker, marquee). |
| Template premium pronto | `magicuidesign/app-template` | Landing já montada com Magic UI. |
| **Base de landing** | `leoMirandaa/shadcn-landing-page` | Estrutura completa (hero, features, pricing, FAQ, footer), dark mode, responsivo. |
| Base alternativa | `launch-ui/launch-ui` | Blocos shadcn/ui + Tailwind para montar seções modernas. |
| Blocos de alta conversão | `PageAI-Pro/page-ui` | Blocos copy-paste inspirados em shadcn (Tailwind v3). |
| **Produto real (SaaS)** | `dubinc/dub` | Estética B2B moderna: copy, layout, pricing, dashboard, onboarding. |
| **Plataforma multi-tenant** | `vercel/platforms` | Subdomínios por tenant (se a landing virar plataforma por cliente/agente). |
| Landing limpa/minimalista | `cruip/open-react-template`, `cruip/tailwind-landing-page-template` | Páginas leves e elegantes. |
| Base de engenharia | `ixartz/Next-JS-Landing-Page-Starter-Template`, `steven-tey/precedent`, `shadcn-ui/taxonomy` | Estrutura disciplinada (TS, ESLint, App Router, Server Components). |
| Produto open-source robusto | `makeplane/plane` | Consistência visual em escala. |

## Como é consumido

- **Online (com stack Next.js)**: o agente 08 clona/inspeciona blocos via MCP `github` e os
  adapta ao contrato de API da aplicação.
- **Self-contained (estático, como o portal e as apps demo)**: os efeitos do Magic UI
  (`border-beam`, `shine`, `blur-fade`, `dot-pattern`, `number-ticker`, gradientes animados)
  são **reproduzidos em CSS/JS puro**, sem CDNs — ver `frontend/styles.css` do portal e o
  template premium em `orchestration/agents/registry.py` (`_PREMIUM_APP_TEMPLATE`).

O token do GitHub vem de `${GITHUB_TOKEN}` no `.env`.
