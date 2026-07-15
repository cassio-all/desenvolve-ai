# Navegação e telas — CareerMatch AI

Fluxo do usuário e o que cada tela faz.

## 1. Tela 1: Login/Cadastro  `/`
- **Objetivo:** Autenticar o usuário para acessar o sistema.
- **Ações:** entrar
- **Campos do formulário:** —
- **Chamadas de API:** —
- **Estado vazio:** —
- **Erros:** credenciais inválidas, falha de rede — tentar de novo

## 2. Ações: entrar com Google, LinkedIn, Microsoft, e-mail.  `/a-es-entrar-com-google-linkedin-microsoft-e-mail`
- **Objetivo:** Autenticar o usuário para acessar o sistema.
- **Ações:** entrar
- **Campos do formulário:** —
- **Chamadas de API:** —
- **Estado vazio:** —
- **Erros:** credenciais inválidas, falha de rede — tentar de novo

## 3. Próxima: Dashboard.  `/pr-xima-dashboard`
- **Objetivo:** Listar e acompanhar os alunos do usuário.
- **Ações:** filtrar, abrir item
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 4. Tela 2: Dashboard de Carreira  `/tela-2-dashboard-de-carreira`
- **Objetivo:** Listar e acompanhar os alunos do usuário.
- **Ações:** filtrar, abrir item
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 5. Mostra: score geral, vagas recomendadas, últimos currículos  `/mostra-score-geral-vagas-recomendadas-ltimos-curr-culos`
- **Objetivo:** Etapa 'Mostra: score geral, vagas recomendadas, últimos currículos' do fluxo do usuário.
- **Ações:** mostra:
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 6. Ações: analisar nova vaga, otimizar currículo, iniciar entre  `/a-es-analisar-nova-vaga-otimizar-curr-culo-iniciar-entre`
- **Objetivo:** Registrar um novo aluno com os dados necessários.
- **Ações:** ações:, salvar
- **Campos do formulário:** nome, status, data
- **Chamadas de API:** `POST /v1/alunos`
- **Estado vazio:** —
- **Erros:** campo obrigatório vazio, valor inválido, falha de rede — tentar de novo

## 7. Tela 3: Perfil Profissional  `/tela-3-perfil-profissional`
- **Objetivo:** Etapa 'Tela 3: Perfil Profissional' do fluxo do usuário.
- **Ações:** tela
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 8. Campos: nome, cargo alvo, senioridade, localização, skills,  `/campos-nome-cargo-alvo-senioridade-localiza-o-skills`
- **Objetivo:** Etapa 'Campos: nome, cargo alvo, senioridade, localização, skills,' do fluxo do usuário.
- **Ações:** campos:
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 9. Tela 4: Upload/Importação de Currículo  `/tela-4-upload-importa-o-de-curr-culo`
- **Objetivo:** Etapa 'Tela 4: Upload/Importação de Currículo' do fluxo do usuário.
- **Ações:** tela
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 10. Ações: upload PDF/DOCX, importar LinkedIn, revisar dados ext  `/a-es-upload-pdf-docx-importar-linkedin-revisar-dados-ext`
- **Objetivo:** Revisar e confirmar um aluno.
- **Ações:** confirmar, voltar
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos/{alunoId}`
- **Estado vazio:** —
- **Erros:** item não encontrado (404), falha de rede — tentar de novo

## 11. Erros: arquivo inválido, currículo ilegível, campos obrigató  `/erros-arquivo-inv-lido-curr-culo-ileg-vel-campos-obrigat`
- **Objetivo:** Etapa 'Erros: arquivo inválido, currículo ilegível, campos obrigató' do fluxo do usuário.
- **Ações:** erros:
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 12. Tela 5: Cadastro/Importação de Vaga  `/tela-5-cadastro-importa-o-de-vaga`
- **Objetivo:** Registrar um novo aluno com os dados necessários.
- **Ações:** tela, salvar
- **Campos do formulário:** nome, status, data
- **Chamadas de API:** `POST /v1/alunos`
- **Estado vazio:** —
- **Erros:** campo obrigatório vazio, valor inválido, falha de rede — tentar de novo

## 13. Campos: URL da vaga ou descrição colada, empresa, cargo, sen  `/campos-url-da-vaga-ou-descri-o-colada-empresa-cargo-sen`
- **Objetivo:** Etapa 'Campos: URL da vaga ou descrição colada, empresa, cargo, sen' do fluxo do usuário.
- **Ações:** campos:
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 14. Ações: analisar vaga.  `/a-es-analisar-vaga`
- **Objetivo:** Etapa 'Ações: analisar vaga.' do fluxo do usuário.
- **Ações:** ações:
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 15. Tela 6: ATS Match Score  `/tela-6-ats-match-score`
- **Objetivo:** Etapa 'Tela 6: ATS Match Score' do fluxo do usuário.
- **Ações:** tela
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 16. Mostra: score de aderência, hard skills presentes, skills au  `/mostra-score-de-ader-ncia-hard-skills-presentes-skills-au`
- **Objetivo:** Etapa 'Mostra: score de aderência, hard skills presentes, skills au' do fluxo do usuário.
- **Ações:** mostra:
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 17. Ações: otimizar currículo, salvar análise.  `/a-es-otimizar-curr-culo-salvar-an-lise`
- **Objetivo:** Etapa 'Ações: otimizar currículo, salvar análise.' do fluxo do usuário.
- **Ações:** ações:
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 18. Tela 7: Otimizador de Currículo  `/tela-7-otimizador-de-curr-culo`
- **Objetivo:** Etapa 'Tela 7: Otimizador de Currículo' do fluxo do usuário.
- **Ações:** tela
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 19. Mostra: sugestões de reescrita sem inventar informações.  `/mostra-sugest-es-de-reescrita-sem-inventar-informa-es`
- **Objetivo:** Etapa 'Mostra: sugestões de reescrita sem inventar informações.' do fluxo do usuário.
- **Ações:** mostra:
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 20. Ações: gerar PDF, Word, versão LinkedIn.  `/a-es-gerar-pdf-word-vers-o-linkedin`
- **Objetivo:** Etapa 'Ações: gerar PDF, Word, versão LinkedIn.' do fluxo do usuário.
- **Ações:** ações:
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 21. Tela 8: Simulador de Entrevista  `/tela-8-simulador-de-entrevista`
- **Objetivo:** Etapa 'Tela 8: Simulador de Entrevista' do fluxo do usuário.
- **Ações:** tela
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 22. Ações: iniciar entrevista técnica, comportamental ou executi  `/a-es-iniciar-entrevista-t-cnica-comportamental-ou-executi`
- **Objetivo:** Etapa 'Ações: iniciar entrevista técnica, comportamental ou executi' do fluxo do usuário.
- **Ações:** ações:
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 23. Mostra: nota, feedback, clareza, assertividade.  `/mostra-nota-feedback-clareza-assertividade`
- **Objetivo:** Etapa 'Mostra: nota, feedback, clareza, assertividade.' do fluxo do usuário.
- **Ações:** mostra:
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 24. Tela 9: Roadmap de Carreira  `/tela-9-roadmap-de-carreira`
- **Objetivo:** Etapa 'Tela 9: Roadmap de Carreira' do fluxo do usuário.
- **Ações:** tela
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 25. Mostra: plano de evolução, cursos recomendados, certificaçõe  `/mostra-plano-de-evolu-o-cursos-recomendados-certifica-e`
- **Objetivo:** Etapa 'Mostra: plano de evolução, cursos recomendados, certificaçõe' do fluxo do usuário.
- **Ações:** mostra:
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 26. Tela 10: Acompanhamento de Candidaturas  `/tela-10-acompanhamento-de-candidaturas`
- **Objetivo:** Listar e acompanhar os alunos do usuário.
- **Ações:** filtrar, abrir item
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo

## 27. Mostra: vagas aplicadas, status, score, histórico e próximos  `/mostra-vagas-aplicadas-status-score-hist-rico-e-pr-ximos`
- **Objetivo:** Listar e acompanhar os alunos do usuário.
- **Ações:** filtrar, abrir item
- **Campos do formulário:** —
- **Chamadas de API:** `GET /v1/alunos`
- **Estado vazio:** Nenhum aluno ainda — comece criando um.
- **Erros:** falha de rede — tentar de novo
