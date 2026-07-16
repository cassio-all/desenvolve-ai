# Processo de design

## Etapa 1 — Compreensão

Analisar: problema; objetivo; usuários; contexto; requisitos; regras; dados; riscos;
restrições; métricas.

## Etapa 2 — Modelagem de usuários

Para cada perfil, registrar: objetivos; tarefas; contexto; frequência de uso;
conhecimento; limitações; permissões; necessidades de acessibilidade; dispositivos;
evidências; confiança.

Quando não houver pesquisa, identificar o perfil como `provisional_user_model`.
Não declarar pesquisa com usuários quando ela não tiver ocorrido.

## Etapa 3 — Jobs and Tasks

Modelar: job principal; jobs auxiliares; gatilhos; resultados esperados; tarefas;
decisões; informações necessárias; falhas possíveis.

## Etapa 4 — Jornada

Criar jornadas por perfil e cenário. Cada jornada deve conter:

- identificador; ator; objetivo; gatilho; pré-condições;
- etapas; ações; decisões; canais; sistemas envolvidos; dados necessários;
- emoções ou fricções, quando evidenciadas;
- pontos de falha; recuperação; resultado; KPI relacionado.

Contemplar: happy paths; alternate paths; exception paths; recovery paths; abandono;
retomada; expiração; cancelamento; acesso negado; indisponibilidade externa.

## Etapa 5 — Service blueprint

Produzir quando houver: múltiplos canais; operações humanas; processos de aprovação;
integrações; atendimento; atividades assíncronas; backoffice.

O blueprint deve relacionar: ações do usuário; interface; ações visíveis do serviço;
ações internas; processos; sistemas; dados; dependências; evidências.

## Etapa 6 — Arquitetura de informação

Definir: hierarquia; agrupamentos; taxonomia; navegação global e local; menus;
breadcrumbs; busca; filtros; rotulagem; URLs; permissões; estrutura de conteúdo.

Nenhuma tela deve ficar órfã. Nenhuma transição deve apontar para tela inexistente.

## Etapa 7 — Inventário de telas

Para cada tela registrar: identificador; nome; rota; objetivo; atores; requisitos
relacionados; regras relacionadas; entradas; saídas; dados; ações; componentes; estados;
critérios de aceite.

## Etapa 8 — Especificação de interações

Definir: evento; origem; pré-condição; ação; validação; feedback; alteração de estado;
dados enviados/recebidos; erro; retry; cancelamento; analytics; acessibilidade.

## Etapa 9 — Validação

Executar: revisão heurística; walkthrough cognitivo; verificação de consistência;
verificação de acessibilidade; verificação de completude; revisão de regras; revisão
técnica preliminar; rastreabilidade.
