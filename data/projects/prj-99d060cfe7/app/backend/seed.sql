-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-99d060cfe7
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1843', 'Ana Colaborador', 'cancelado', 48.43, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-99d060cfe7', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8527', 'Bruno Colaborador', 'cancelado', 105.27, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-99d060cfe7', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5729', 'Carla Colaborador', 'pendente', 117.29, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-99d060cfe7', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6596', 'Diego Colaborador', 'ativo', 115.96, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-99d060cfe7', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9577', 'Elena Colaborador', 'pendente', 455.77, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-99d060cfe7', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9241', 'Fábio Colaborador', 'pendente', 122.41, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-99d060cfe7', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2434', 'Gisele Colaborador', 'concluido', 494.34, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-99d060cfe7', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8825', 'Hugo Colaborador', 'pendente', 288.25, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-99d060cfe7', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3578', 'Ana Solicitacao', 'concluido', 265.78, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-99d060cfe7', 'REF-75578', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4669', 'Bruno Solicitacao', 'pendente', 106.69, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-99d060cfe7', 'REF-09669', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5385', 'Carla Solicitacao', 'pendente', 293.85, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-99d060cfe7', 'REF-28385', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9834', 'Diego Solicitacao', 'concluido', 428.34, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-99d060cfe7', 'REF-91834', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3729', 'Elena Solicitacao', 'pendente', 277.29, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-99d060cfe7', 'REF-76729', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6660', 'Fábio Solicitacao', 'ativo', 226.6, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-99d060cfe7', 'REF-21660', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3535', 'Gisele Solicitacao', 'cancelado', 225.35, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-99d060cfe7', 'REF-21535', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5774', 'Hugo Solicitacao', 'concluido', 427.74, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-99d060cfe7', 'REF-41774', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8422', 'Ana Aprovacao', 'concluido', 414.22, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-99d060cfe7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6305', 'Bruno Aprovacao', 'pendente', 353.05, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-99d060cfe7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2119', 'Carla Aprovacao', 'cancelado', 111.19, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-99d060cfe7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-4949', 'Diego Aprovacao', 'pendente', 39.49, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-99d060cfe7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-1550', 'Elena Aprovacao', 'concluido', 255.5, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-99d060cfe7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6499', 'Fábio Aprovacao', 'cancelado', 144.99, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-99d060cfe7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6570', 'Gisele Aprovacao', 'concluido', 405.7, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-99d060cfe7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1449', 'Hugo Aprovacao', 'pendente', 314.49, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-99d060cfe7');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6474', 'Ana Anexo', 'concluido', 344.74, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-99d060cfe7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7266', 'Bruno Anexo', 'concluido', 32.66, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-99d060cfe7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7068', 'Carla Anexo', 'ativo', 30.68, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-99d060cfe7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2905', 'Diego Anexo', 'pendente', 109.05, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-99d060cfe7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3598', 'Elena Anexo', 'concluido', 155.98, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-99d060cfe7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-9115', 'Fábio Anexo', 'cancelado', 401.15, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-99d060cfe7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6970', 'Gisele Anexo', 'concluido', 59.7, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-99d060cfe7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6556', 'Hugo Anexo', 'ativo', 475.56, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-99d060cfe7');
