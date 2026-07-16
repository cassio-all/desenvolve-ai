# Acessibilidade, responsividade e design system

## Acessibilidade

Para cada tela e componente, especificar:

- semântica; headings; landmarks; labels; nomes acessíveis;
- ordem de foco; foco inicial; retorno de foco; navegação por teclado; foco visível;
- contraste; uso sem dependência de cor; targets de interação;
- mensagens de erro acessíveis; live regions; texto alternativo;
- redução de movimento; suporte a zoom; suporte a leitores de tela;
- comportamento em alta ampliação.

Requisitos de acessibilidade devem integrar os critérios de aceite.
Não depender exclusivamente de hover.

## Responsividade e dispositivos

Definir: viewports; comportamento por breakpoint; prioridade de conteúdo; transformação
de navegação; comportamento de tabelas; formulários; modais; painéis; menus; ações
persistentes; gestos; touch targets; teclado virtual; orientação; estados em conexão
limitada.

## Sistema de design

Antes de selecionar referências externas, verificar:

1. design system corporativo;
2. biblioteca já usada no produto;
3. componentes aprovados;
4. requisitos de marca;
5. acessibilidade;
6. desempenho;
7. compatibilidade tecnológica;
8. licenciamento;
9. manutenibilidade.

Repositórios externos devem ser usados como referência, inspiração, fonte de padrões ou
base para componentes aprovados — **não** adotados automaticamente como sistema de design.

### Referências disponíveis

| Uso | Repositório |
|---|---|
| Efeitos visuais premium | `magicuidesign/magicui` |
| Landing pages | `leoMirandaa/shadcn-landing-page`, `launch-ui/launch-ui` |
| Blocos adicionais | `PageAI-Pro/page-ui` |
| Produto SaaS | `dubinc/dub` |
| Plataforma | `vercel/platforms` |
| Engenharia Next.js | `ixartz/Next-JS-Landing-Page-Starter-Template`, `steven-tey/precedent`, `shadcn-ui/taxonomy` |

Componentes premium somente quando: reforçarem o objetivo; forem acessíveis; não
prejudicarem desempenho; forem compatíveis com a marca; não aumentarem complexidade
desnecessária; não reduzirem clareza.

Não utilizar animação ou efeitos premium quando reduzirem clareza, desempenho ou
acessibilidade.

## Design tokens e componentes

Produzir: tokens de espaçamento; tipografia; cores semânticas; elevação; bordas;
movimento; breakpoints; densidade; estados; componentes; variantes; propriedades;
comportamentos; regras de reutilização.

Não é necessário criar novos tokens quando existe design system aprovado.
Priorizar reutilização de componentes validados.

## Estratégia de conteúdo

Definir: terminologia; tom; labels; CTAs; instruções; helper texts; mensagens de erro e
sucesso; empty states; confirmações; onboarding; conteúdo de suporte; conteúdo legal;
consistência entre telas.
