-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7afc6da3be
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5270', 'Ana Colaborador', 'concluido', 372.7, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7afc6da3be', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5231', 'Bruno Colaborador', 'cancelado', 442.31, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7afc6da3be', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2123', 'Carla Colaborador', 'cancelado', 201.23, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7afc6da3be', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4705', 'Diego Colaborador', 'pendente', 287.05, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7afc6da3be', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8906', 'Elena Colaborador', 'concluido', 179.06, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7afc6da3be', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8231', 'Fábio Colaborador', 'cancelado', 182.31, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7afc6da3be', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3825', 'Gisele Colaborador', 'pendente', 268.25, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7afc6da3be', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6848', 'Hugo Colaborador', 'ativo', 418.48, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7afc6da3be', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-8963', 'Ana Solicitacao', 'cancelado', 209.63, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-7afc6da3be', 'REF-19963', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5496', 'Bruno Solicitacao', 'ativo', 474.96, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-7afc6da3be', 'REF-46496', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7247', 'Carla Solicitacao', 'cancelado', 92.47, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-7afc6da3be', 'REF-08247', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6098', 'Diego Solicitacao', 'concluido', 200.98, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-7afc6da3be', 'REF-19098', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4870', 'Elena Solicitacao', 'concluido', 158.7, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-7afc6da3be', 'REF-14870', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9460', 'Fábio Solicitacao', 'ativo', 274.6, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-7afc6da3be', 'REF-76460', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3409', 'Gisele Solicitacao', 'pendente', 394.09, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-7afc6da3be', 'REF-88409', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4707', 'Hugo Solicitacao', 'cancelado', 167.07, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-7afc6da3be', 'REF-15707', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2682', 'Ana Aprovacao', 'concluido', 166.82, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-7afc6da3be');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9892', 'Bruno Aprovacao', 'ativo', 368.92, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-7afc6da3be');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5715', 'Carla Aprovacao', 'cancelado', 227.15, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-7afc6da3be');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2881', 'Diego Aprovacao', 'pendente', 338.81, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-7afc6da3be');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3191', 'Elena Aprovacao', 'cancelado', 381.91, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-7afc6da3be');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1872', 'Fábio Aprovacao', 'ativo', 398.72, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-7afc6da3be');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9172', 'Gisele Aprovacao', 'ativo', 331.72, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-7afc6da3be');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7038', 'Hugo Aprovacao', 'concluido', 170.38, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-7afc6da3be');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6024', 'Ana Anexo', 'ativo', 480.24, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-7afc6da3be');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4300', 'Bruno Anexo', 'ativo', 483.0, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-7afc6da3be');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4204', 'Carla Anexo', 'ativo', 272.04, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-7afc6da3be');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1202', 'Diego Anexo', 'concluido', 432.02, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-7afc6da3be');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2429', 'Elena Anexo', 'pendente', 334.29, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-7afc6da3be');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4092', 'Fábio Anexo', 'ativo', 350.92, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-7afc6da3be');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2620', 'Gisele Anexo', 'ativo', 216.2, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-7afc6da3be');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-9431', 'Hugo Anexo', 'cancelado', 504.31, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-7afc6da3be');
