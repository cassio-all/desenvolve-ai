-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9017504389
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4604', 'Ana Colaborador', 'ativo', 156.04, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9017504389', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3056', 'Bruno Colaborador', 'ativo', 500.56, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9017504389', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3166', 'Carla Colaborador', 'concluido', 411.66, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9017504389', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8907', 'Diego Colaborador', 'cancelado', 489.07, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9017504389', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2224', 'Elena Colaborador', 'ativo', 402.24, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9017504389', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4250', 'Fábio Colaborador', 'concluido', 222.5, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9017504389', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8100', 'Gisele Colaborador', 'ativo', 71.0, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9017504389', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1939', 'Hugo Colaborador', 'cancelado', 449.39, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9017504389', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7025', 'Ana Solicitacao', 'pendente', 270.25, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-9017504389', 'REF-76025', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6189', 'Bruno Solicitacao', 'pendente', 411.89, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-9017504389', 'REF-90189', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-4999', 'Carla Solicitacao', 'cancelado', 139.99, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-9017504389', 'REF-12999', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7359', 'Diego Solicitacao', 'cancelado', 83.59, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-9017504389', 'REF-57359', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9736', 'Elena Solicitacao', 'ativo', 107.36, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-9017504389', 'REF-09736', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6286', 'Fábio Solicitacao', 'concluido', 132.86, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-9017504389', 'REF-62286', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8682', 'Gisele Solicitacao', 'concluido', 286.82, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-9017504389', 'REF-77682', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7919', 'Hugo Solicitacao', 'cancelado', 19.19, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-9017504389', 'REF-00919', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3448', 'Ana Aprovacao', 'ativo', 214.48, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-9017504389');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3306', 'Bruno Aprovacao', 'concluido', 303.06, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-9017504389');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1433', 'Carla Aprovacao', 'pendente', 214.33, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-9017504389');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7194', 'Diego Aprovacao', 'concluido', 271.94, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-9017504389');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-1911', 'Elena Aprovacao', 'cancelado', 459.11, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-9017504389');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2811', 'Fábio Aprovacao', 'cancelado', 68.11, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-9017504389');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5285', 'Gisele Aprovacao', 'pendente', 32.85, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-9017504389');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7223', 'Hugo Aprovacao', 'cancelado', 92.23, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-9017504389');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-7017', 'Ana Anexo', 'pendente', 120.17, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-9017504389');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-9743', 'Bruno Anexo', 'cancelado', 37.43, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-9017504389');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6627', 'Carla Anexo', 'cancelado', 226.27, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-9017504389');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-9489', 'Diego Anexo', 'pendente', 464.89, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-9017504389');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-4088', 'Elena Anexo', 'ativo', 130.88, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-9017504389');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4033', 'Fábio Anexo', 'pendente', 450.33, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-9017504389');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4615', 'Gisele Anexo', 'cancelado', 76.15, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-9017504389');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1832', 'Hugo Anexo', 'ativo', 238.32, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-9017504389');
