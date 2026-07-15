-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-43855d7e24
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1075', 'Ana Colaborador', 'cancelado', 270.75, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-43855d7e24', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6072', 'Bruno Colaborador', 'ativo', 390.72, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-43855d7e24', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7589', 'Carla Colaborador', 'pendente', 105.89, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-43855d7e24', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1333', 'Diego Colaborador', 'pendente', 243.33, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-43855d7e24', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3484', 'Elena Colaborador', 'ativo', 14.84, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-43855d7e24', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9250', 'Fábio Colaborador', 'concluido', 122.5, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-43855d7e24', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6572', 'Gisele Colaborador', 'ativo', 255.72, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-43855d7e24', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2773', 'Hugo Colaborador', 'pendente', 277.73, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-43855d7e24', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7718', 'Ana Solicitacao', 'concluido', 277.18, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-43855d7e24', 'REF-26718', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-9756', 'Bruno Solicitacao', 'ativo', 487.56, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-43855d7e24', 'REF-97756', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2490', 'Carla Solicitacao', 'concluido', 24.9, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-43855d7e24', 'REF-51490', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8031', 'Diego Solicitacao', 'cancelado', 10.31, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-43855d7e24', 'REF-50031', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9794', 'Elena Solicitacao', 'concluido', 37.94, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-43855d7e24', 'REF-02794', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1644', 'Fábio Solicitacao', 'ativo', 186.44, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-43855d7e24', 'REF-17644', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1894', 'Gisele Solicitacao', 'concluido', 318.94, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-43855d7e24', 'REF-30894', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4865', 'Hugo Solicitacao', 'pendente', 18.65, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-43855d7e24', 'REF-50865', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8711', 'Ana Aprovacao', 'cancelado', 187.11, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-43855d7e24');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-4280', 'Bruno Aprovacao', 'ativo', 202.8, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-43855d7e24');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6269', 'Carla Aprovacao', 'pendente', 302.69, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-43855d7e24');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5842', 'Diego Aprovacao', 'concluido', 98.42, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-43855d7e24');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8898', 'Elena Aprovacao', 'concluido', 98.98, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-43855d7e24');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6585', 'Fábio Aprovacao', 'pendente', 175.85, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-43855d7e24');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6896', 'Gisele Aprovacao', 'ativo', 88.96, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-43855d7e24');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-2726', 'Hugo Aprovacao', 'concluido', 457.26, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-43855d7e24');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-7044', 'Ana Anexo', 'ativo', 330.44, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-43855d7e24');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4234', 'Bruno Anexo', 'concluido', 162.34, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-43855d7e24');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5006', 'Carla Anexo', 'concluido', 390.06, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-43855d7e24');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6683', 'Diego Anexo', 'cancelado', 106.83, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-43855d7e24');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6989', 'Elena Anexo', 'pendente', 269.89, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-43855d7e24');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-8769', 'Fábio Anexo', 'pendente', 197.69, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-43855d7e24');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7903', 'Gisele Anexo', 'cancelado', 379.03, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-43855d7e24');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4159', 'Hugo Anexo', 'cancelado', 71.59, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-43855d7e24');
