-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e7ad598c64
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9121', 'Ana Colaborador', 'pendente', 241.21, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e7ad598c64', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2831', 'Bruno Colaborador', 'cancelado', 248.31, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e7ad598c64', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2020', 'Carla Colaborador', 'ativo', 20.2, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e7ad598c64', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9985', 'Diego Colaborador', 'pendente', 389.85, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e7ad598c64', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1508', 'Elena Colaborador', 'ativo', 505.08, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e7ad598c64', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5105', 'Fábio Colaborador', 'pendente', 311.05, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e7ad598c64', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7235', 'Gisele Colaborador', 'cancelado', 212.35, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e7ad598c64', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5357', 'Hugo Colaborador', 'pendente', 423.57, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e7ad598c64', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1434', 'Ana Solicitacao', 'concluido', 434.34, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-e7ad598c64', 'REF-42434', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8067', 'Bruno Solicitacao', 'cancelado', 150.67, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-e7ad598c64', 'REF-64067', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-9337', 'Carla Solicitacao', 'pendente', 63.37, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-e7ad598c64', 'REF-05337', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7923', 'Diego Solicitacao', 'cancelado', 329.23, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-e7ad598c64', 'REF-31923', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3547', 'Elena Solicitacao', 'cancelado', 395.47, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-e7ad598c64', 'REF-88547', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-7325', 'Fábio Solicitacao', 'pendente', 23.25, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-e7ad598c64', 'REF-01325', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2224', 'Gisele Solicitacao', 'ativo', 262.24, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-e7ad598c64', 'REF-75224', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9623', 'Hugo Solicitacao', 'cancelado', 206.23, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-e7ad598c64', 'REF-69623', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-4400', 'Ana Aprovacao', 'ativo', 224.0, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-e7ad598c64');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6841', 'Bruno Aprovacao', 'pendente', 68.41, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-e7ad598c64');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6952', 'Carla Aprovacao', 'ativo', 259.52, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-e7ad598c64');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5525', 'Diego Aprovacao', 'pendente', 285.25, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-e7ad598c64');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6828', 'Elena Aprovacao', 'ativo', 438.28, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-e7ad598c64');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8379', 'Fábio Aprovacao', 'cancelado', 373.79, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-e7ad598c64');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8884', 'Gisele Aprovacao', 'ativo', 178.84, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-e7ad598c64');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-6304', 'Hugo Aprovacao', 'ativo', 133.04, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-e7ad598c64');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5325', 'Ana Anexo', 'pendente', 133.25, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-e7ad598c64');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-9461', 'Bruno Anexo', 'pendente', 104.61, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-e7ad598c64');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7524', 'Carla Anexo', 'ativo', 365.24, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-e7ad598c64');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7541', 'Diego Anexo', 'pendente', 115.41, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-e7ad598c64');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9212', 'Elena Anexo', 'ativo', 82.12, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-e7ad598c64');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6098', 'Fábio Anexo', 'concluido', 90.98, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-e7ad598c64');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1985', 'Gisele Anexo', 'pendente', 149.85, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-e7ad598c64');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6876', 'Hugo Anexo', 'ativo', 298.76, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-e7ad598c64');
