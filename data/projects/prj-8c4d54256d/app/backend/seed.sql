-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-8c4d54256d
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1937', 'Ana Colaborador', 'pendente', 489.37, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-8c4d54256d', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7228', 'Bruno Colaborador', 'ativo', 302.28, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-8c4d54256d', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4846', 'Carla Colaborador', 'concluido', 508.46, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-8c4d54256d', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5088', 'Diego Colaborador', 'ativo', 480.88, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-8c4d54256d', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1603', 'Elena Colaborador', 'cancelado', 26.03, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-8c4d54256d', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4256', 'Fábio Colaborador', 'ativo', 22.56, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-8c4d54256d', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1701', 'Gisele Colaborador', 'pendente', 297.01, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-8c4d54256d', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9317', 'Hugo Colaborador', 'pendente', 373.17, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-8c4d54256d', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9109', 'Ana Solicitacao', 'pendente', 131.09, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-8c4d54256d', 'REF-62109', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7738', 'Bruno Solicitacao', 'concluido', 317.38, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-8c4d54256d', 'REF-80738', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-4194', 'Carla Solicitacao', 'concluido', 31.94, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-8c4d54256d', 'REF-52194', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-5145', 'Diego Solicitacao', 'pendente', 421.45, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-8c4d54256d', 'REF-41145', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9187', 'Elena Solicitacao', 'cancelado', 481.87, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-8c4d54256d', 'REF-47187', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5983', 'Fábio Solicitacao', 'cancelado', 429.83, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-8c4d54256d', 'REF-41983', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5090', 'Gisele Solicitacao', 'concluido', 80.9, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-8c4d54256d', 'REF-07090', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7770', 'Hugo Solicitacao', 'concluido', 387.7, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-8c4d54256d', 'REF-37770', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8519', 'Ana Aprovacao', 'cancelado', 75.19, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-8c4d54256d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8870', 'Bruno Aprovacao', 'concluido', 168.7, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-8c4d54256d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7017', 'Carla Aprovacao', 'pendente', 360.17, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-8c4d54256d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2184', 'Diego Aprovacao', 'ativo', 221.84, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-8c4d54256d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-1131', 'Elena Aprovacao', 'cancelado', 341.31, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-8c4d54256d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8209', 'Fábio Aprovacao', 'pendente', 412.09, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-8c4d54256d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-2477', 'Gisele Aprovacao', 'pendente', 374.77, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-8c4d54256d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8030', 'Hugo Aprovacao', 'concluido', 200.3, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-8c4d54256d');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9788', 'Ana Anexo', 'ativo', 337.88, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-8c4d54256d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2825', 'Bruno Anexo', 'pendente', 58.25, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-8c4d54256d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1616', 'Carla Anexo', 'ativo', 166.16, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-8c4d54256d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3513', 'Diego Anexo', 'pendente', 495.13, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-8c4d54256d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-7741', 'Elena Anexo', 'pendente', 477.41, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-8c4d54256d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3876', 'Fábio Anexo', 'ativo', 258.76, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-8c4d54256d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-9058', 'Gisele Anexo', 'concluido', 30.58, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-8c4d54256d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3423', 'Hugo Anexo', 'cancelado', 374.23, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-8c4d54256d');
