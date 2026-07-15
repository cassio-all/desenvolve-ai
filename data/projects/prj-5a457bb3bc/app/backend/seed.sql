-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-5a457bb3bc
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8824', 'Ana Colaborador', 'ativo', 138.24, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-5a457bb3bc', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1782', 'Bruno Colaborador', 'concluido', 157.82, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-5a457bb3bc', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1909', 'Carla Colaborador', 'pendente', 89.09, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-5a457bb3bc', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2355', 'Diego Colaborador', 'cancelado', 123.55, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-5a457bb3bc', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7976', 'Elena Colaborador', 'ativo', 289.76, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-5a457bb3bc', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6666', 'Fábio Colaborador', 'concluido', 176.66, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-5a457bb3bc', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4850', 'Gisele Colaborador', 'concluido', 478.5, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-5a457bb3bc', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6269', 'Hugo Colaborador', 'pendente', 312.69, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-5a457bb3bc', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2558', 'Ana Solicitacao', 'concluido', 135.58, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-5a457bb3bc', 'REF-62558', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3447', 'Bruno Solicitacao', 'cancelado', 24.47, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-5a457bb3bc', 'REF-51447', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6608', 'Carla Solicitacao', 'ativo', 396.08, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-5a457bb3bc', 'REF-38608', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6042', 'Diego Solicitacao', 'concluido', 310.42, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-5a457bb3bc', 'REF-30042', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4452', 'Elena Solicitacao', 'ativo', 454.52, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-5a457bb3bc', 'REF-44452', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9475', 'Fábio Solicitacao', 'cancelado', 284.75, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-5a457bb3bc', 'REF-77475', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2400', 'Gisele Solicitacao', 'ativo', 284.0, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-5a457bb3bc', 'REF-77400', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-6772', 'Hugo Solicitacao', 'ativo', 217.72, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-5a457bb3bc', 'REF-20772', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9550', 'Ana Aprovacao', 'concluido', 15.5, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-5a457bb3bc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2882', 'Bruno Aprovacao', 'concluido', 228.82, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-5a457bb3bc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2322', 'Carla Aprovacao', 'concluido', 303.22, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-5a457bb3bc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3096', 'Diego Aprovacao', 'ativo', 470.96, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-5a457bb3bc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8860', 'Elena Aprovacao', 'ativo', 158.6, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-5a457bb3bc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-5164', 'Fábio Aprovacao', 'ativo', 421.64, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-5a457bb3bc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5272', 'Gisele Aprovacao', 'ativo', 392.72, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-5a457bb3bc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9238', 'Hugo Aprovacao', 'concluido', 262.38, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-5a457bb3bc');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4847', 'Ana Anexo', 'cancelado', 108.47, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-5a457bb3bc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4490', 'Bruno Anexo', 'concluido', 74.9, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-5a457bb3bc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8145', 'Carla Anexo', 'pendente', 11.45, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-5a457bb3bc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5345', 'Diego Anexo', 'pendente', 163.45, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-5a457bb3bc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1601', 'Elena Anexo', 'pendente', 476.01, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-5a457bb3bc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7743', 'Fábio Anexo', 'cancelado', 167.43, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-5a457bb3bc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2669', 'Gisele Anexo', 'pendente', 146.69, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-5a457bb3bc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2033', 'Hugo Anexo', 'pendente', 440.33, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-5a457bb3bc');
