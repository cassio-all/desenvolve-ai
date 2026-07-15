-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7f8b5abba7
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2201', 'Ana Colaborador', 'pendente', 302.01, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7f8b5abba7', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5317', 'Bruno Colaborador', 'pendente', 333.17, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7f8b5abba7', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3590', 'Carla Colaborador', 'concluido', 165.9, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7f8b5abba7', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1872', 'Diego Colaborador', 'ativo', 358.72, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7f8b5abba7', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8524', 'Elena Colaborador', 'ativo', 45.24, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7f8b5abba7', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2543', 'Fábio Colaborador', 'cancelado', 285.43, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7f8b5abba7', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7921', 'Gisele Colaborador', 'pendente', 259.21, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7f8b5abba7', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6683', 'Hugo Colaborador', 'cancelado', 476.83, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7f8b5abba7', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5301', 'Ana Solicitacao', 'pendente', 13.01, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-7f8b5abba7', 'REF-50301', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3899', 'Bruno Solicitacao', 'cancelado', 428.99, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-7f8b5abba7', 'REF-41899', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6888', 'Carla Solicitacao', 'ativo', 318.88, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-7f8b5abba7', 'REF-30888', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8379', 'Diego Solicitacao', 'cancelado', 23.79, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-7f8b5abba7', 'REF-51379', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-5427', 'Elena Solicitacao', 'cancelado', 14.27, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-7f8b5abba7', 'REF-00427', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9534', 'Fábio Solicitacao', 'concluido', 165.34, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-7f8b5abba7', 'REF-15534', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6024', 'Gisele Solicitacao', 'ativo', 180.24, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-7f8b5abba7', 'REF-67024', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7885', 'Hugo Solicitacao', 'pendente', 268.85, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-7f8b5abba7', 'REF-75885', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3214', 'Ana Aprovacao', 'concluido', 232.14, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-7f8b5abba7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6816', 'Bruno Aprovacao', 'ativo', 68.16, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-7f8b5abba7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3158', 'Carla Aprovacao', 'concluido', 371.58, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-7f8b5abba7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9888', 'Diego Aprovacao', 'ativo', 178.88, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-7f8b5abba7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9563', 'Elena Aprovacao', 'cancelado', 205.63, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-7f8b5abba7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9815', 'Fábio Aprovacao', 'cancelado', 408.15, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-7f8b5abba7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4157', 'Gisele Aprovacao', 'pendente', 141.57, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-7f8b5abba7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9467', 'Hugo Aprovacao', 'cancelado', 444.67, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-7f8b5abba7');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1467', 'Ana Anexo', 'cancelado', 494.67, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-7f8b5abba7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1783', 'Bruno Anexo', 'cancelado', 237.83, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-7f8b5abba7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-3674', 'Carla Anexo', 'concluido', 286.74, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-7f8b5abba7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8669', 'Diego Anexo', 'pendente', 326.69, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-7f8b5abba7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5482', 'Elena Anexo', 'concluido', 334.82, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-7f8b5abba7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-9778', 'Fábio Anexo', 'concluido', 407.78, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-7f8b5abba7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6334', 'Gisele Anexo', 'concluido', 13.34, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-7f8b5abba7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7085', 'Hugo Anexo', 'pendente', 390.85, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-7f8b5abba7');
