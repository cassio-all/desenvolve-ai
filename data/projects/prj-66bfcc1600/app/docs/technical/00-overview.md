# Visão técnica da solução — Aplicação

## 1. Objetivo
Entregar **Aplicação** como aplicação web funcional (SPA + API) gerada pela fábrica. # Business Case — Business case Talent counselor

## Contexto (a partir do material enviado)

Business case Talent counselor
Business Case Nome sugerido da solução: Talent Counselor
O Talent Counselor é uma aplicação para apoiar profissionais, recrutadores e consultores de carreira na análise de aderência entre currículos e descrições de vagas, transformando dados dispersos de CVs, vagas e competê

## 2. Escopo
- Incluído: Objetivo do produto: permitir que o usuário resolva Business case Talent counselor de ponta a ponta, com uma ação principal clara — iniciar, concluir e acompanhar o fluxo sem depender de planilhas ou e-mail., Usuários-alvo (personas): solicitante/cliente interno, gestor aprovador, operador responsável pelo processamento e admin de políticas/configuração., Jornada principal: (1) Login/acesso; (2) Escolher e selecionar o tipo de solicitação; (3) Preencher formulário e anexos; (4) Confirmar envio; (5) Acompanhar status até a conclusão., Navegação: menu com Início, Nova solicitação, Minhas solicitações e Acompanhamento. Botões Próximo, Voltar, Enviar e Salvar rascunho; links de detalhe por item; rotas/páginas claras por etapa., Produto simples, com foco no MVP mínimo: poucas telas, fluxo intuitivo, claro e rápido, sem excesso de opções na primeira versão., MVP viável na primeira versão com escopo fechado; melhorias avançadas ficam em fase 2/backlog, de forma incremental., Campos e dados: nome, status, valor/preço, documento/anexo, histórico e identificadores do fluxo (formulário completo e rastreável)., Tratamento de erros: validação de campo incompleto, anexo inválido, usuário sem acesso, solicitação recusada e falha de integração — com feedback claro na tela., Métricas de sucesso: conversão de solicitações concluídas, tempo economizado, satisfação do usuário e taxa de sucesso do ciclo ponta a ponta.
- Fora: deploy em nuvem/produção, autenticação de usuário final, dados reais (usa seed sintético).

## 3. Contexto
- processo manual
- falta de visibilidade
- retrabalho

## 4. Requisitos relacionados
- KPIs: tempo de ciclo, taxa de conversão, custo por transação
- Jobs To Be Done: Quando preciso executar o processo, quero uma ferramenta simples e clara, para concluir com rapidez e sem retrabalho.
- NFRs de arquitetura (05): ver solution-architecture.md

## 5. Restrições
- Stack: FastAPI (Python 3.11) + SPA vanilla self-contained.
- Execução local; sem dependência de nuvem em runtime.
- {'texto': '# Fluxo de Navegação Talent counselor.docx\nFluxo de Navegação\u2028A primeira tela da aplicação deve ser um dashboard operacional, não uma landing page. O usuário vê indicadores principais: total de currículos cadastrados, vagas cadastradas, análises realizadas, análises concluídas, análises com erro, competências mais frequentes e últimos relatórios gerados. A navegação principal deve ter as seções: Dashboard, Currículos, Vagas, Análises, Relatórios, Competências e Configurações.\nDashboard\u2028O usuário entra na aplicação e visualiza uma visão geral do sistema. Deve haver cards com:\nCurrículos processados.\nVagas cadastradas.\nRelatórios gerados.\nScore médio de aderência.\nPrincipais competências da base.\nÚltimas análises executadas.\nA partir do dashboard, o usuário pode clicar em “Nova análise”, “Cadastrar currículo”, “Cadastrar vaga” ou abrir um relatório recente.\nCurrículos\u2028Tela para listar currículos existentes. A tabela deve mostrar nome do candidato, tags, status de processamento, data de criação, data de atualização e ações. Ações: ver detalhes, editar metadados, processar/reprocessar, selecionar para análise.\nA tela de detalhe do currículo deve mostrar:\nNome do candidato.\nTags associadas.\nStatus de processamento.\nCompetências/ngrams identificados.\nTópico dominante do perfil.\nHistórico de análises feitas com esse currículo.\nBotão “Comparar com vaga”.\nTambém deve haver um fluxo de cadastro/importação de currículo:\nUpload de arquivo ou cadastro manual.\nConfirmação de nome e tags.\nProcessamento de texto.\nExtração de competências.\nExibição de resultado ou erro de processamento.\nVagas\u2028Tela para listar vagas. A tabela deve mostrar título curto da vaga, status, conta/origem, data de criação, data de atualização e ações. Ações: ver detalhes, editar, selecionar para análise, gerar relatório.\nA tela de detalhe da vaga deve mostrar:\nDescrição curta.\nDescrição completa.\nCompetências exigidas detectadas.\nSenioridade inferida, quando possível.\nÁrea/família de atuação, quando possível.\nCurrículos já analisados contra essa vaga.\nBotão “Analisar candidatos”.\nFluxo de cadastro de vaga:\nUsuário cola uma descrição de vaga ou importa arquivo/texto.\nSistema salva a descrição completa.\nSistema extrai competências e termos importantes.\nSistema mostra uma prévia das competências detectadas.\nUsuário confirma e salva.\nNova Análise\u2028Fluxo principal da aplicação:\nPasso 1: escolher uma vaga.\nPasso 2: escolher um currículo ou múltiplos currículos.\nPasso 3: confirmar parâmetros da análise: peso de competências técnicas, peso de liderança, peso de domínio de negócio, peso de ferramentas, idioma e senioridade.\nPasso 4: executar análise.\nPasso 5: visualizar resultado.\nResultado da análise:\nScore geral de aderência.\nCompetências encontradas no currículo e exigidas na vaga.\nCompetências faltantes ou fracas.\nCompetências transferíveis.\nTermos recomendados para reforçar o currículo.\nResumo interpretativo.\nRiscos de baixa aderência.\nPróximas ações sugeridas.\nBotão para gerar relatório.\nRelatórios\u2028Tela de histórico de relatórios. Deve listar relatórios por vaga, currículo, status, data e arquivo gerado. Ações: abrir relatório, baixar, regerar, comparar com nova versão.\nDetalhe do relatório:\nDados da vaga.\nDados do candidato.\nScore de aderência.\nMapa de competências.\nLacunas prioritárias.\nRecomendações de ajuste do currículo.\nSugestão de posicionamento profissional.\nHistórico de status.\nExportação em PDF/DOCX ou visualização HTML.\nCompetências\u2028Tela para explorar a taxonomia extraída da base de ngrams. Deve apresentar:\nRanking de competências mais frequentes.\nBusca por termo.\nAgrupamentos/tópicos identificados por LDA ou regra equivalente.\nPerfis relacionados a cada competência.\nVagas relacionadas a cada competência.\nEssa tela ajuda o consultor a entender tendências da base, como predominância de data science, machine learning, data analytics, liderança, data pipeline, product owner, business analytics e cloud computing.\nConfigurações\u2028Tela administrativa para:\nGerenciar usuários.\nConfigurar pesos padrão de análise.\nConfigurar status de análise.\nImportar seed CSV.\nReprocessar competências.\nDefinir política de retenção de dados.\nBaixar ou limpar dados de demonstração.\nDados Necessários\u2028Entidades principais:\nCandidateCV: id, nome, título, tags, status de processamento, caminho do arquivo bruto, caminho de ngrams, caminho de metadados, conta, datas.\nJobPosting: id, descrição curta, descrição completa, status, conta, datas.\nSkillTerm: id, termo, categoria, frequência, origem.\nCandidateSkill: currículo, termo, peso/presença.\nJobAnalysis: id, currículo, vaga, score, status, relatório, lacunas, recomendações, datas.\nTopicCluster: id, nome, termos principais, perfis associados.\nReport: id, análise, arquivo, versão, status.\nSeed inicial:\n687 currículos de talent_counselor_cv.csv.\n41 análises/relatórios de talent_counselor_jobreport.csv.\n683 perfis com matriz de 930 termos em consolidated_ngrams.csv.\nRegras de Negócio\nUm currículo pode ser comparado com várias vagas.\nUma vaga pode ser comparada com vários currículos.\nUma análise deve sempre guardar o snapshot da vaga e do currículo usado no momento da execução.\nScore não pode ser apresentado sem explicação.\nRelatórios devem indicar limitações e não podem declarar aprovação/reprovação automática do candidato.\nDados pessoais devem poder ser removidos ou anonimizados.\nCurrículos com status não processado devem exibir ação de reprocessamento antes da análise.\nQuando uma vaga não tiver competências suficientes extraídas, o sistema deve pedir complementação manual.\nTratamento de Erros\nArquivo de currículo ilegível: mostrar erro e permitir novo upload.\nDescrição de vaga vazia: bloquear cadastro e pedir texto mínimo.\nCurrículo sem competências extraídas: permitir edição manual de tags/competências.\nAnálise sem score confiável: marcar como “necessita revisão” e explicar o motivo.\nRelatório não gerado: manter análise salva e permitir regeneração.\nMétricas de Sucesso\nTempo médio para gerar análise.\nPercentual de currículos processados com sucesso.\nPercentual de análises com relatório gerado.\nQuantidade média de lacunas identificadas por vaga.\nReuso de relatórios por consultor.\nAderência média por família de vaga.\nSatisfação do usuário com as recomendações.\nEscopo Fora do MVP\nScraping automático de LinkedIn ou sites de vaga.\nDecisão automática de contratação.\nIntegração completa com ATS corporativo.\nRanking discriminatório de candidatos.\nEnvio automático de candidatura.\n\t•\t\t•\tAnálise psicológica ou inferência sensível de perfil pessoal.', 'referencias': []}

## 6. Premissas
- Sem fontes de dados reais → seed sintético.
- A app roda no venv da fábrica (fastapi/uvicorn/pydantic presentes).

## 7. Arquitetura
- **Front** (`app/frontend/index.html`): SPA que chama a API em `location.pathname + '/api'`.
- **Back** (`app/backend/main.py`): FastAPI com seed em memória.
- **Fábrica**: sobe o backend numa porta dedicada e faz proxy de `/apps/<id>/api/*` → backend (same-origin, sem CORS).

## 8. Responsabilidades
- Front: navegação e apresentação.
- Back: expor entidades e health.
- Fábrica: runtime, proxy, entrega (ZIP/docs).

## 9. Fluxos de execução
- Consumo → **Abrir aplicação** → `runtime/start` sobe o backend → abre `/apps/<id>/` → o front consome `/apps/<id>/api/...`.

## 10. Interfaces
- Endpoints da app: /health, /v1/colaboradors, /v1/colaboradors/{colaboradorId}, /v1/solicitacaos, /v1/solicitacaos/{solicitacaoId}, /v1/aprovacaos, /v1/aprovacaos/{aprovacaoId}, /v1/anexos, /v1/anexos/{anexoId}
- Entrega: `/apps/<id>/` (app), `/api/projects/<id>/source.zip` (código), `/api/projects/<id>/docs` (docs).

## 11. Modelo de dados
- Entidades: colaborador, solicitacao, aprovacao, anexo
- Registros no seed: 32

## 12. Configuração
- Portal da fábrica: `FACTORY_APP_PORT_BASE` (8100), `FACTORY_APP_PORT_SPAN` (200), `FACTORY_APP_START_TIMEOUT_S` (15).
- Backend da app: lê `app/backend/seed.json` no startup; se ausente, usa o seed embutido.

## 13. Segurança
- Rotas da fábrica autenticadas (cookie/API key).
- Backend da app escuta em `127.0.0.1` (não exposto diretamente).
- Sem segredos no código gerado.

## 14. Observabilidade
- `GET /health` (entities/records).
- Auditoria e FinOps da fábrica cobrem a geração.

## 15. Resiliência
- Runtime health-gated e idempotente (reusa processo saudável).
- Seed embutido como fallback do `seed.json`.

## 16. Desempenho e capacidade
- Seed pequeno, latência local baixa; app single-worker.

## 17. Modos de falha
- App sem `main.py` → `503`.
- Porta preferida ocupada → varredura da faixa.

## 18. Deployment
- Local, pelo portal (Consumo → Abrir aplicação); `uvicorn main:app`.

## 19. Testes
- Veredito QA: passed · cobertura 82%
- Casos: 11 (falhas: 0)

## 20. Decisões arquiteturais
- ADR-001 — Arquitetura em camadas com API FastAPI e Postgres para o MVP (aceito)
- ADR-OPS01 — Esteira DevSecOps com gates de segurança shift-left, SBOM e assinatura (aceito)

## 21. Limitações conhecidas
- Runtime local single-process; sem orquestrador.
- Docs completas apenas para projetos gerados após esta versão.

## 22. Procedimentos de manutenção
- Baixe o código em **Consumo → Código-fonte** (`<nome>.zip`).
- Rode localmente: `cd app/backend && uvicorn main:app --port 8100`.
- Regerar documentação: reexecute o pipeline ou `POST /api/projects/<id>/docs/regenerate`.

## 23. Histórico de alterações
- 2026-07-12 — Documentação gerada automaticamente pela fábrica (agente 12 Reviewer).
