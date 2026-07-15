-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a287b1c5bb
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9506', 'Ana Colaborador', 'concluido', 455.06, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a287b1c5bb', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8014', 'Bruno Colaborador', 'concluido', 410.14, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a287b1c5bb', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8498', 'Carla Colaborador', 'concluido', 294.98, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a287b1c5bb', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7589', 'Diego Colaborador', 'pendente', 65.89, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a287b1c5bb', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4287', 'Elena Colaborador', 'cancelado', 42.87, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a287b1c5bb', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1713', 'Fábio Colaborador', 'pendente', 337.13, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a287b1c5bb', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4553', 'Gisele Colaborador', 'pendente', 345.53, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a287b1c5bb', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9148', 'Hugo Colaborador', 'ativo', 431.48, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a287b1c5bb', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7884', 'Ana Solicitacao', 'ativo', 348.84, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-a287b1c5bb', 'REF-33884', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5335', 'Bruno Solicitacao', 'cancelado', 493.35, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-a287b1c5bb', 'REF-48335', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6833', 'Carla Solicitacao', 'pendente', 288.33, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-a287b1c5bb', 'REF-27833', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9085', 'Diego Solicitacao', 'pendente', 230.85, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-a287b1c5bb', 'REF-72085', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6560', 'Elena Solicitacao', 'ativo', 235.6, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-a287b1c5bb', 'REF-72560', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6863', 'Fábio Solicitacao', 'cancelado', 88.63, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-a287b1c5bb', 'REF-57863', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2568', 'Gisele Solicitacao', 'ativo', 25.68, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-a287b1c5bb', 'REF-01568', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9192', 'Hugo Solicitacao', 'ativo', 61.92, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-a287b1c5bb', 'REF-55192', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2141', 'Ana Aprovacao', 'pendente', 471.41, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-a287b1c5bb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1668', 'Bruno Aprovacao', 'ativo', 436.68, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-a287b1c5bb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1840', 'Carla Aprovacao', 'ativo', 88.4, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-a287b1c5bb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-4537', 'Diego Aprovacao', 'pendente', 115.37, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-a287b1c5bb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5775', 'Elena Aprovacao', 'cancelado', 357.75, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-a287b1c5bb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6527', 'Fábio Aprovacao', 'cancelado', 445.27, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-a287b1c5bb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-2985', 'Gisele Aprovacao', 'pendente', 109.85, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-a287b1c5bb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-6228', 'Hugo Aprovacao', 'ativo', 222.28, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-a287b1c5bb');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3952', 'Ana Anexo', 'ativo', 279.52, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-a287b1c5bb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-9679', 'Bruno Anexo', 'cancelado', 456.79, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-a287b1c5bb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-2086', 'Carla Anexo', 'concluido', 290.86, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-a287b1c5bb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1399', 'Diego Anexo', 'cancelado', 163.99, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-a287b1c5bb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6071', 'Elena Anexo', 'cancelado', 320.71, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-a287b1c5bb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2126', 'Fábio Anexo', 'concluido', 121.26, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-a287b1c5bb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7938', 'Gisele Anexo', 'concluido', 259.38, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-a287b1c5bb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4774', 'Hugo Anexo', 'concluido', 317.74, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-a287b1c5bb');
