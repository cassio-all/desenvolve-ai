-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4bca96d711
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3042', 'Ana Colaborador', 'concluido', 220.42, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4bca96d711', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1657', 'Bruno Colaborador', 'pendente', 126.57, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4bca96d711', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8779', 'Carla Colaborador', 'cancelado', 67.79, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4bca96d711', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2524', 'Diego Colaborador', 'ativo', 395.24, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4bca96d711', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1224', 'Elena Colaborador', 'ativo', 352.24, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4bca96d711', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6322', 'Fábio Colaborador', 'concluido', 443.22, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4bca96d711', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5800', 'Gisele Colaborador', 'ativo', 408.0, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4bca96d711', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1237', 'Hugo Colaborador', 'pendente', 482.37, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4bca96d711', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7400', 'Ana Solicitacao', 'ativo', 484.0, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-4bca96d711', 'REF-97400', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3413', 'Bruno Solicitacao', 'pendente', 314.13, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-4bca96d711', 'REF-30413', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3520', 'Carla Solicitacao', 'ativo', 335.2, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-4bca96d711', 'REF-32520', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4788', 'Diego Solicitacao', 'ativo', 287.88, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-4bca96d711', 'REF-77788', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-5463', 'Elena Solicitacao', 'cancelado', 224.63, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-4bca96d711', 'REF-21463', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4876', 'Fábio Solicitacao', 'ativo', 368.76, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-4bca96d711', 'REF-85876', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2642', 'Gisele Solicitacao', 'concluido', 426.42, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-4bca96d711', 'REF-91642', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8505', 'Hugo Solicitacao', 'pendente', 205.05, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-4bca96d711', 'REF-19505', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1988', 'Ana Aprovacao', 'ativo', 149.88, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-4bca96d711');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2680', 'Bruno Aprovacao', 'ativo', 36.8, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-4bca96d711');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4417', 'Carla Aprovacao', 'pendente', 204.17, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-4bca96d711');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9397', 'Diego Aprovacao', 'pendente', 53.97, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-4bca96d711');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4797', 'Elena Aprovacao', 'pendente', 497.97, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-4bca96d711');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8016', 'Fábio Aprovacao', 'ativo', 260.16, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-4bca96d711');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7316', 'Gisele Aprovacao', 'ativo', 313.16, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-4bca96d711');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9273', 'Hugo Aprovacao', 'pendente', 212.73, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-4bca96d711');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-8855', 'Ana Anexo', 'cancelado', 118.55, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-4bca96d711');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4319', 'Bruno Anexo', 'cancelado', 163.19, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-4bca96d711');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5888', 'Carla Anexo', 'ativo', 448.88, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-4bca96d711');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4388', 'Diego Anexo', 'ativo', 133.88, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-4bca96d711');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-7576', 'Elena Anexo', 'ativo', 385.76, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-4bca96d711');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2091', 'Fábio Anexo', 'cancelado', 370.91, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-4bca96d711');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6620', 'Gisele Anexo', 'ativo', 216.2, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-4bca96d711');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3118', 'Hugo Anexo', 'concluido', 371.18, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-4bca96d711');
