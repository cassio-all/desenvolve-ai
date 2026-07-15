-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-081104332c
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7523', 'Ana Colaborador', 'cancelado', 265.23, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-081104332c', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7303', 'Bruno Colaborador', 'cancelado', 33.03, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-081104332c', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9624', 'Carla Colaborador', 'ativo', 446.24, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-081104332c', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5729', 'Diego Colaborador', 'pendente', 427.29, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-081104332c', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6188', 'Elena Colaborador', 'ativo', 71.88, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-081104332c', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7604', 'Fábio Colaborador', 'ativo', 46.04, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-081104332c', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1980', 'Gisele Colaborador', 'ativo', 509.8, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-081104332c', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9590', 'Hugo Colaborador', 'concluido', 115.9, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-081104332c', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2388', 'Ana Solicitacao', 'ativo', 363.88, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-081104332c', 'REF-35388', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8239', 'Bruno Solicitacao', 'cancelado', 182.39, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-081104332c', 'REF-67239', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5329', 'Carla Solicitacao', 'pendente', 383.29, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-081104332c', 'REF-87329', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6297', 'Diego Solicitacao', 'pendente', 502.97, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-081104332c', 'REF-49297', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3290', 'Elena Solicitacao', 'concluido', 252.9, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-081104332c', 'REF-74290', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5141', 'Fábio Solicitacao', 'pendente', 51.41, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-081104332c', 'REF-54141', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3360', 'Gisele Solicitacao', 'ativo', 213.6, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-081104332c', 'REF-20360', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7343', 'Hugo Solicitacao', 'cancelado', 43.43, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-081104332c', 'REF-03343', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2818', 'Ana Aprovacao', 'concluido', 48.18, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-081104332c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3576', 'Bruno Aprovacao', 'ativo', 185.76, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-081104332c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7643', 'Carla Aprovacao', 'cancelado', 476.43, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-081104332c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6612', 'Diego Aprovacao', 'ativo', 96.12, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-081104332c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6258', 'Elena Aprovacao', 'concluido', 412.58, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-081104332c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6891', 'Fábio Aprovacao', 'cancelado', 378.91, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-081104332c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8792', 'Gisele Aprovacao', 'ativo', 277.92, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-081104332c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-6004', 'Hugo Aprovacao', 'ativo', 350.04, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-081104332c');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4426', 'Ana Anexo', 'concluido', 384.26, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-081104332c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3892', 'Bruno Anexo', 'ativo', 398.92, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-081104332c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1032', 'Carla Anexo', 'ativo', 40.32, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-081104332c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6947', 'Diego Anexo', 'cancelado', 479.47, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-081104332c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2113', 'Elena Anexo', 'pendente', 111.13, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-081104332c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5900', 'Fábio Anexo', 'ativo', 309.0, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-081104332c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7643', 'Gisele Anexo', 'cancelado', 126.43, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-081104332c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-9556', 'Hugo Anexo', 'ativo', 405.56, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-081104332c');
