-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c5287b9703
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3954', 'Ana Colaborador', 'concluido', 429.54, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c5287b9703', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5341', 'Bruno Colaborador', 'pendente', 123.41, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c5287b9703', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3415', 'Carla Colaborador', 'cancelado', 354.15, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c5287b9703', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7276', 'Diego Colaborador', 'ativo', 182.76, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c5287b9703', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7118', 'Elena Colaborador', 'concluido', 11.18, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c5287b9703', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4134', 'Fábio Colaborador', 'concluido', 451.34, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c5287b9703', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2111', 'Gisele Colaborador', 'cancelado', 271.11, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c5287b9703', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1071', 'Hugo Colaborador', 'cancelado', 140.71, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c5287b9703', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1030', 'Ana Solicitacao', 'concluido', 330.3, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-c5287b9703', 'REF-32030', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7355', 'Bruno Solicitacao', 'cancelado', 283.55, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-c5287b9703', 'REF-27355', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5861', 'Carla Solicitacao', 'pendente', 108.61, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-c5287b9703', 'REF-09861', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6338', 'Diego Solicitacao', 'concluido', 283.38, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-c5287b9703', 'REF-77338', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3195', 'Elena Solicitacao', 'cancelado', 311.95, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-c5287b9703', 'REF-30195', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5195', 'Fábio Solicitacao', 'cancelado', 351.95, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-c5287b9703', 'REF-84195', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5927', 'Gisele Solicitacao', 'cancelado', 309.27, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-c5287b9703', 'REF-79927', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-3593', 'Hugo Solicitacao', 'pendente', 425.93, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-c5287b9703', 'REF-41593', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9578', 'Ana Aprovacao', 'concluido', 495.78, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-c5287b9703');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1101', 'Bruno Aprovacao', 'pendente', 141.01, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-c5287b9703');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-8288', 'Carla Aprovacao', 'ativo', 482.88, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-c5287b9703');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6491', 'Diego Aprovacao', 'cancelado', 104.91, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-c5287b9703');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8377', 'Elena Aprovacao', 'pendente', 383.77, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-c5287b9703');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2522', 'Fábio Aprovacao', 'concluido', 495.22, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-c5287b9703');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3647', 'Gisele Aprovacao', 'cancelado', 326.47, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-c5287b9703');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3279', 'Hugo Aprovacao', 'cancelado', 212.79, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-c5287b9703');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5422', 'Ana Anexo', 'concluido', 34.22, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-c5287b9703');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4977', 'Bruno Anexo', 'pendente', 359.77, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-c5287b9703');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4943', 'Carla Anexo', 'cancelado', 269.43, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-c5287b9703');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4417', 'Diego Anexo', 'pendente', 244.17, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-c5287b9703');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2393', 'Elena Anexo', 'pendente', 323.93, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-c5287b9703');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2692', 'Fábio Anexo', 'ativo', 416.92, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-c5287b9703');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2554', 'Gisele Anexo', 'concluido', 265.54, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-c5287b9703');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5952', 'Hugo Anexo', 'ativo', 239.52, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-c5287b9703');
