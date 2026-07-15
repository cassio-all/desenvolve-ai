-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9a94014470
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6868', 'Ana Colaborador', 'ativo', 448.68, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9a94014470', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1959', 'Bruno Colaborador', 'cancelado', 189.59, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9a94014470', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7345', 'Carla Colaborador', 'pendente', 373.45, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9a94014470', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2040', 'Diego Colaborador', 'ativo', 190.4, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9a94014470', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4977', 'Elena Colaborador', 'pendente', 409.77, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9a94014470', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3868', 'Fábio Colaborador', 'ativo', 198.68, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9a94014470', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7240', 'Gisele Colaborador', 'ativo', 122.4, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9a94014470', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6167', 'Hugo Colaborador', 'cancelado', 261.67, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9a94014470', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-8167', 'Ana Solicitacao', 'cancelado', 441.67, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-9a94014470', 'REF-43167', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3779', 'Bruno Solicitacao', 'cancelado', 357.79, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-9a94014470', 'REF-84779', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3021', 'Carla Solicitacao', 'pendente', 410.21, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-9a94014470', 'REF-40021', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7565', 'Diego Solicitacao', 'pendente', 395.65, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-9a94014470', 'REF-38565', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6662', 'Elena Solicitacao', 'concluido', 276.62, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-9a94014470', 'REF-76662', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6179', 'Fábio Solicitacao', 'cancelado', 81.79, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-9a94014470', 'REF-57179', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3175', 'Gisele Solicitacao', 'cancelado', 41.75, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-9a94014470', 'REF-53175', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1028', 'Hugo Solicitacao', 'ativo', 320.28, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-9a94014470', 'REF-31028', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-6146', 'Ana Aprovacao', 'concluido', 11.46, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-9a94014470');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6594', 'Bruno Aprovacao', 'concluido', 45.94, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-9a94014470');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2263', 'Carla Aprovacao', 'cancelado', 442.63, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-9a94014470');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2524', 'Diego Aprovacao', 'ativo', 245.24, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-9a94014470');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8823', 'Elena Aprovacao', 'cancelado', 218.23, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-9a94014470');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-5457', 'Fábio Aprovacao', 'pendente', 104.57, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-9a94014470');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9994', 'Gisele Aprovacao', 'concluido', 189.94, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-9a94014470');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1775', 'Hugo Aprovacao', 'cancelado', 107.75, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-9a94014470');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3820', 'Ana Anexo', 'ativo', 268.2, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-9a94014470');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4496', 'Bruno Anexo', 'ativo', 324.96, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-9a94014470');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5631', 'Carla Anexo', 'cancelado', 86.31, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-9a94014470');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3415', 'Diego Anexo', 'cancelado', 134.15, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-9a94014470');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2244', 'Elena Anexo', 'ativo', 442.44, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-9a94014470');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4604', 'Fábio Anexo', 'ativo', 356.04, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-9a94014470');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7758', 'Gisele Anexo', 'concluido', 237.58, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-9a94014470');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2993', 'Hugo Anexo', 'pendente', 89.93, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-9a94014470');
