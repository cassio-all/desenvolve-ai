# Business Case — Business Case — Business case Talent counselor

## Problema
Business Case — Business case Talent counselor

## Público / usuários
TODO: definir público e stakeholders

## Proposta de valor
TODO: proposta de valor

## Resultado esperado (métrica)
- TODO: KPI principal
- TODO: KPI secundário

## Escopo
- **Dentro:** TODO: detalhar escopo
- **Fora:** TODO: detalhar escopo

## Restrições e regras
- - texto: # Fluxo de Navegação Talent counselor.docx
Fluxo de Navegação A primeira tela da aplicação deve ser um dashboard operacional, não uma landing page. O usuário vê indicadores principais: total de currículos cadastrados, vagas cadastradas, análises realizadas, análises concluídas, análises com erro, competências mais frequentes e últimos relatórios gerados. A navegação principal deve ter as seções: Dashboard, Currículos, Vagas, Análises, Relatórios, Competências e Configurações.
Dashboard O usuário entra na aplicação e visualiza uma visão geral do sistema. Deve haver cards com:
Currículos processados.
Vagas cadastradas.
Relatórios gerados.
Score médio de aderência.
Principais competências da base.
Últimas análises executadas.
A partir do dashboard, o usuário pode clicar em “Nova análise”, “Cadastrar currículo”, “Cadastrar vaga” ou abrir um relatório recente.
Currículos Tela para listar currículos existentes. A tabela deve mostrar nome do candidato, tags, status de processamento, data de criação, data de atualização e ações. Ações: ver detalhes, editar metadados, processar/reprocessar, selecionar para análise.
A tela de detalhe do currículo deve mostrar:
Nome do candidato.
Tags associadas.
Status de processamento.
Competências/ngrams identificados.
Tópico dominante do perfil.
Histórico de análises feitas com esse currículo.
Botão “Comparar com vaga”.
Também deve haver um fluxo de cadastro/importação de currículo:
Upload de arquivo ou cadastro manual.
Confirmação de nome e tags.
Processamento de texto.
Extração de competências.
Exibição de resultado ou erro de processamento.
Vagas Tela para listar vagas. A tabela deve mostrar título curto da vaga, status, conta/origem, data de criação, data de atualização e ações. Ações: ver detalhes, editar, selecionar para análise, gerar relatório.
A tela de detalhe da vaga deve mostrar:
Descrição curta.
Descrição completa.
Competências exigidas detectadas.
Senioridade inferida, quando possível.
Área/família de atuação, quando possível.
Currículos já analisados contra essa vaga.
Botão “Analisar candidatos”.
Fluxo de cadastro de vaga:
Usuário cola uma descrição de vaga ou importa arquivo/texto.
Sistema salva a descrição completa.
Sistema extrai competências e termos importantes.
Sistema mostra uma prévia das competências detectadas.
Usuário confirma e salva.
Nova Análise Fluxo principal da aplicação:
Passo 1: escolher uma vaga.
Passo 2: escolher um currículo ou múltiplos currículos.
Passo 3: confirmar parâmetros da análise: peso de competências técnicas, peso de liderança, peso de domínio de negócio, peso de ferramentas, idioma e senioridade.
Passo 4: executar análise.
Passo 5: visualizar resultado.
Resultado da análise:
Score geral de aderência.
Competências encontradas no currículo e exigidas na vaga.
Competências faltantes ou fracas.
Competências transferíveis.
Termos recomendados para reforçar o currículo.
Resumo interpretativo.
Riscos de baixa aderência.
Próximas ações sugeridas.
Botão para gerar relatório.
Relatórios Tela de histórico de relatórios. Deve listar relatórios por vaga, currículo, status, data e arquivo gerado. Ações: abrir relatório, baixar, regerar, comparar com nova versão.
Detalhe do relatório:
Dados da vaga.
Dados do candidato.
Score de aderência.
Mapa de competências.
Lacunas prioritárias.
Recomendações de ajuste do currículo.
Sugestão de posicionamento profissional.
Histórico de status.
Exportação em PDF/DOCX ou visualização HTML.
Competências Tela para explorar a taxonomia extraída da base de ngrams. Deve apresentar:
Ranking de competências mais frequentes.
Busca por termo.
Agrupamentos/tópicos identificados por LDA ou regra equivalente.
Perfis relacionados a cada competência.
Vagas relacionadas a cada competência.
Essa tela ajuda o consultor a entender tendências da base, como predominância de data science, machine learning, data analytics, liderança, data pipeline, product owner, business analytics e cloud computing.
Configurações Tela administrativa para:
Gerenciar usuários.
Configurar pesos padrão de análise.
Configurar status de análise.
Importar seed CSV.
Reprocessar competências.
Definir política de retenção de dados.
Baixar ou limpar dados de demonstração.
Dados Necessários Entidades principais:
CandidateCV: id, nome, título, tags, status de processamento, caminho do arquivo bruto, caminho de ngrams, caminho de metadados, conta, datas.
JobPosting: id, descrição curta, descrição completa, status, conta, datas.
SkillTerm: id, termo, categoria, frequência, origem.
CandidateSkill: currículo, termo, peso/presença.
JobAnalysis: id, currículo, vaga, score, status, relatório, lacunas, recomendações, datas.
TopicCluster: id, nome, termos principais, perfis associados.
Report: id, análise, arquivo, versão, status.
Seed inicial:
687 currículos de talent_counselor_cv.csv.
41 análises/relatórios de talent_counselor_jobreport.csv.
683 perfis com matriz de 930 termos em consolidated_ngrams.csv.
Regras de Negócio
Um currículo pode ser comparado com várias vagas.
Uma vaga pode ser comparada com vários currículos.
Uma análise deve sempre guardar o snapshot da vaga e do currículo usado no momento da execução.
Score não pode ser apresentado sem explicação.
Relatórios devem indicar limitações e não podem declarar aprovação/reprovação automática do candidato.
Dados pessoais devem poder ser removidos ou anonimizados.
Currículos com status não processado devem exibir ação de reprocessamento antes da análise.
Quando uma vaga não tiver competências suficientes extraídas, o sistema deve pedir complementação manual.
Tratamento de Erros
Arquivo de currículo ilegível: mostrar erro e permitir novo upload.
Descrição de vaga vazia: bloquear cadastro e pedir texto mínimo.
Currículo sem competências extraídas: permitir edição manual de tags/competências.
Análise sem score confiável: marcar como “necessita revisão” e explicar o motivo.
Relatório não gerado: manter análise salva e permitir regeneração.
Métricas de Sucesso
Tempo médio para gerar análise.
Percentual de currículos processados com sucesso.
Percentual de análises com relatório gerado.
Quantidade média de lacunas identificadas por vaga.
Reuso de relatórios por consultor.
Aderência média por família de vaga.
Satisfação do usuário com as recomendações.
Escopo Fora do MVP
Scraping automático de LinkedIn ou sites de vaga.
Decisão automática de contratação.
Integração completa com ATS corporativo.
Ranking discriminatório de candidatos.
Envio automático de candidatura.
	•		•	Análise psicológica ou inferência sensível de perfil pessoal.
- referencias: []
- TODO: SLAs e regras operacionais

## Riscos
- TODO: detalhar escopo
