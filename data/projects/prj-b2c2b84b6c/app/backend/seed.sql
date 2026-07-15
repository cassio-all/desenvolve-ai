-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b2c2b84b6c
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2562', 'Ana Colaborador', 'concluido', 425.62, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b2c2b84b6c', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3117', 'Bruno Colaborador', 'pendente', 21.17, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b2c2b84b6c', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7737', 'Carla Colaborador', 'pendente', 277.37, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b2c2b84b6c', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3187', 'Diego Colaborador', 'cancelado', 461.87, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b2c2b84b6c', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7308', 'Elena Colaborador', 'ativo', 123.08, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b2c2b84b6c', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6054', 'Fábio Colaborador', 'concluido', 380.54, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b2c2b84b6c', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3424', 'Gisele Colaborador', 'ativo', 134.24, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b2c2b84b6c', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3874', 'Hugo Colaborador', 'concluido', 238.74, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b2c2b84b6c', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1153', 'Ana Solicitacao', 'pendente', 51.53, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-b2c2b84b6c', 'REF-54153', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4943', 'Bruno Solicitacao', 'cancelado', 369.43, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-b2c2b84b6c', 'REF-85943', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-4695', 'Carla Solicitacao', 'cancelado', 336.95, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-b2c2b84b6c', 'REF-32695', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8303', 'Diego Solicitacao', 'cancelado', 93.03, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-b2c2b84b6c', 'REF-58303', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-8621', 'Elena Solicitacao', 'pendente', 16.21, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-b2c2b84b6c', 'REF-00621', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2524', 'Fábio Solicitacao', 'ativo', 495.24, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-b2c2b84b6c', 'REF-98524', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1712', 'Gisele Solicitacao', 'ativo', 177.12, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-b2c2b84b6c', 'REF-16712', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4578', 'Hugo Solicitacao', 'concluido', 505.78, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-b2c2b84b6c', 'REF-49578', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8234', 'Ana Aprovacao', 'concluido', 412.34, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-b2c2b84b6c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1044', 'Bruno Aprovacao', 'ativo', 130.44, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-b2c2b84b6c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-8420', 'Carla Aprovacao', 'ativo', 14.2, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-b2c2b84b6c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6467', 'Diego Aprovacao', 'cancelado', 64.67, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-b2c2b84b6c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8175', 'Elena Aprovacao', 'cancelado', 251.75, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-b2c2b84b6c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6341', 'Fábio Aprovacao', 'pendente', 153.41, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-b2c2b84b6c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3080', 'Gisele Aprovacao', 'ativo', 440.8, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-b2c2b84b6c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9260', 'Hugo Aprovacao', 'ativo', 452.6, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-b2c2b84b6c');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1273', 'Ana Anexo', 'pendente', 182.73, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-b2c2b84b6c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6899', 'Bruno Anexo', 'cancelado', 68.99, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-b2c2b84b6c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-9304', 'Carla Anexo', 'ativo', 173.04, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-b2c2b84b6c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2472', 'Diego Anexo', 'ativo', 364.72, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-b2c2b84b6c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-4033', 'Elena Anexo', 'pendente', 320.33, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-b2c2b84b6c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1988', 'Fábio Anexo', 'ativo', 359.88, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-b2c2b84b6c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3653', 'Gisele Anexo', 'pendente', 206.53, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-b2c2b84b6c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5703', 'Hugo Anexo', 'cancelado', 147.03, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-b2c2b84b6c');
