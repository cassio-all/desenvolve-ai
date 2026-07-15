-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e27718c286
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2885', 'Ana Colaborador', 'pendente', 338.85, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e27718c286', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1222', 'Bruno Colaborador', 'concluido', 112.22, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e27718c286', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9390', 'Carla Colaborador', 'concluido', 203.9, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e27718c286', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6453', 'Diego Colaborador', 'pendente', 284.53, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e27718c286', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2646', 'Elena Colaborador', 'concluido', 26.46, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e27718c286', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8373', 'Fábio Colaborador', 'pendente', 213.73, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e27718c286', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2488', 'Gisele Colaborador', 'ativo', 164.88, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e27718c286', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7028', 'Hugo Colaborador', 'ativo', 110.28, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e27718c286', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2344', 'Ana Solicitacao', 'ativo', 83.44, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-e27718c286', 'REF-07344', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5775', 'Bruno Solicitacao', 'cancelado', 257.75, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-e27718c286', 'REF-74775', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-9951', 'Carla Solicitacao', 'cancelado', 79.51, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-e27718c286', 'REF-06951', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6079', 'Diego Solicitacao', 'cancelado', 380.79, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-e27718c286', 'REF-37079', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7976', 'Elena Solicitacao', 'ativo', 89.76, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-e27718c286', 'REF-57976', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6704', 'Fábio Solicitacao', 'ativo', 17.04, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-e27718c286', 'REF-50704', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7563', 'Gisele Solicitacao', 'cancelado', 185.63, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-e27718c286', 'REF-17563', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9223', 'Hugo Solicitacao', 'cancelado', 222.23, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-e27718c286', 'REF-21223', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2584', 'Ana Aprovacao', 'ativo', 475.84, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-e27718c286');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9658', 'Bruno Aprovacao', 'concluido', 216.58, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-e27718c286');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7473', 'Carla Aprovacao', 'pendente', 454.73, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-e27718c286');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6042', 'Diego Aprovacao', 'concluido', 50.42, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-e27718c286');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2939', 'Elena Aprovacao', 'cancelado', 369.39, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-e27718c286');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2643', 'Fábio Aprovacao', 'cancelado', 286.43, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-e27718c286');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-2164', 'Gisele Aprovacao', 'ativo', 191.64, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-e27718c286');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1157', 'Hugo Aprovacao', 'pendente', 401.57, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-e27718c286');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-8326', 'Ana Anexo', 'concluido', 53.26, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-e27718c286');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5978', 'Bruno Anexo', 'concluido', 409.78, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-e27718c286');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7605', 'Carla Anexo', 'pendente', 196.05, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-e27718c286');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7173', 'Diego Anexo', 'pendente', 111.73, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-e27718c286');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-4394', 'Elena Anexo', 'concluido', 293.94, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-e27718c286');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-8546', 'Fábio Anexo', 'concluido', 185.46, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-e27718c286');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5658', 'Gisele Anexo', 'concluido', 136.58, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-e27718c286');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5560', 'Hugo Anexo', 'ativo', 215.6, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-e27718c286');
