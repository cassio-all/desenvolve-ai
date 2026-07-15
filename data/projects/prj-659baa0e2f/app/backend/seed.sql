-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-659baa0e2f
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5219', 'Ana Colaborador', 'cancelado', 232.19, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-659baa0e2f', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8723', 'Bruno Colaborador', 'cancelado', 467.23, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-659baa0e2f', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4805', 'Carla Colaborador', 'pendente', 108.05, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-659baa0e2f', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9628', 'Diego Colaborador', 'ativo', 486.28, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-659baa0e2f', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3756', 'Elena Colaborador', 'ativo', 387.56, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-659baa0e2f', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2017', 'Fábio Colaborador', 'pendente', 350.17, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-659baa0e2f', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4793', 'Gisele Colaborador', 'pendente', 417.93, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-659baa0e2f', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7052', 'Hugo Colaborador', 'ativo', 20.52, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-659baa0e2f', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4779', 'Ana Solicitacao', 'cancelado', 387.79, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-659baa0e2f', 'REF-37779', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6546', 'Bruno Solicitacao', 'concluido', 205.46, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-659baa0e2f', 'REF-69546', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6423', 'Carla Solicitacao', 'cancelado', 474.23, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-659baa0e2f', 'REF-46423', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7321', 'Diego Solicitacao', 'pendente', 93.21, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-659baa0e2f', 'REF-58321', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3104', 'Elena Solicitacao', 'ativo', 161.04, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-659baa0e2f', 'REF-65104', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-7728', 'Fábio Solicitacao', 'ativo', 97.28, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-659baa0e2f', 'REF-08728', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4019', 'Gisele Solicitacao', 'cancelado', 280.19, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-659baa0e2f', 'REF-27019', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-6862', 'Hugo Solicitacao', 'concluido', 388.62, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-659baa0e2f', 'REF-37862', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3993', 'Ana Aprovacao', 'pendente', 429.93, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-659baa0e2f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1887', 'Bruno Aprovacao', 'cancelado', 418.87, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-659baa0e2f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5879', 'Carla Aprovacao', 'cancelado', 248.79, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-659baa0e2f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6111', 'Diego Aprovacao', 'cancelado', 361.11, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-659baa0e2f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-7620', 'Elena Aprovacao', 'ativo', 36.2, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-659baa0e2f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2133', 'Fábio Aprovacao', 'pendente', 261.33, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-659baa0e2f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9002', 'Gisele Aprovacao', 'concluido', 260.02, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-659baa0e2f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-2283', 'Hugo Aprovacao', 'cancelado', 272.83, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-659baa0e2f');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1160', 'Ana Anexo', 'ativo', 171.6, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-659baa0e2f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8156', 'Bruno Anexo', 'ativo', 461.56, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-659baa0e2f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-3511', 'Carla Anexo', 'cancelado', 335.11, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-659baa0e2f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3684', 'Diego Anexo', 'ativo', 16.84, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-659baa0e2f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2993', 'Elena Anexo', 'pendente', 439.93, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-659baa0e2f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5548', 'Fábio Anexo', 'ativo', 85.48, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-659baa0e2f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7382', 'Gisele Anexo', 'concluido', 153.82, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-659baa0e2f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8705', 'Hugo Anexo', 'pendente', 287.05, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-659baa0e2f');
