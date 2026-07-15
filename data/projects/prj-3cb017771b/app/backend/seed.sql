-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3cb017771b
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7203', 'Ana Colaborador', 'cancelado', 352.03, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3cb017771b', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4508', 'Bruno Colaborador', 'ativo', 115.08, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3cb017771b', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1891', 'Carla Colaborador', 'cancelado', 328.91, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3cb017771b', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7808', 'Diego Colaborador', 'ativo', 328.08, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3cb017771b', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4230', 'Elena Colaborador', 'concluido', 492.3, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3cb017771b', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8536', 'Fábio Colaborador', 'ativo', 465.36, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3cb017771b', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1953', 'Gisele Colaborador', 'pendente', 159.53, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3cb017771b', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1088', 'Hugo Colaborador', 'ativo', 410.88, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3cb017771b', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6678', 'Ana Solicitacao', 'concluido', 16.78, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-3cb017771b', 'REF-50678', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8872', 'Bruno Solicitacao', 'ativo', 438.72, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-3cb017771b', 'REF-92872', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8054', 'Carla Solicitacao', 'concluido', 240.54, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-3cb017771b', 'REF-23054', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6713', 'Diego Solicitacao', 'pendente', 277.13, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-3cb017771b', 'REF-26713', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-5823', 'Elena Solicitacao', 'cancelado', 78.23, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-3cb017771b', 'REF-06823', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1253', 'Fábio Solicitacao', 'pendente', 192.53, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-3cb017771b', 'REF-18253', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7104', 'Gisele Solicitacao', 'ativo', 211.04, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-3cb017771b', 'REF-20104', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2087', 'Hugo Solicitacao', 'cancelado', 230.87, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-3cb017771b', 'REF-72087', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3569', 'Ana Aprovacao', 'pendente', 445.69, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-3cb017771b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9520', 'Bruno Aprovacao', 'ativo', 175.2, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-3cb017771b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3105', 'Carla Aprovacao', 'pendente', 461.05, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-3cb017771b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7681', 'Diego Aprovacao', 'pendente', 116.81, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-3cb017771b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3080', 'Elena Aprovacao', 'ativo', 150.8, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-3cb017771b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1461', 'Fábio Aprovacao', 'pendente', 434.61, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-3cb017771b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-1485', 'Gisele Aprovacao', 'pendente', 114.85, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-3cb017771b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-2987', 'Hugo Aprovacao', 'cancelado', 189.87, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-3cb017771b');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3269', 'Ana Anexo', 'pendente', 232.69, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-3cb017771b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8684', 'Bruno Anexo', 'ativo', 116.84, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-3cb017771b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6128', 'Carla Anexo', 'ativo', 71.28, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-3cb017771b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2939', 'Diego Anexo', 'cancelado', 319.39, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-3cb017771b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-7568', 'Elena Anexo', 'ativo', 305.68, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-3cb017771b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6313', 'Fábio Anexo', 'pendente', 123.13, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-3cb017771b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2232', 'Gisele Anexo', 'ativo', 502.32, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-3cb017771b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6218', 'Hugo Anexo', 'concluido', 382.18, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-3cb017771b');
