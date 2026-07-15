-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d0f99ff710
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6738', 'Ana Colaborador', 'concluido', 417.38, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d0f99ff710', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3792', 'Bruno Colaborador', 'ativo', 117.92, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d0f99ff710', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7836', 'Carla Colaborador', 'ativo', 428.36, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d0f99ff710', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9975', 'Diego Colaborador', 'cancelado', 389.75, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d0f99ff710', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3673', 'Elena Colaborador', 'pendente', 156.73, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d0f99ff710', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2401', 'Fábio Colaborador', 'pendente', 414.01, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d0f99ff710', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2369', 'Gisele Colaborador', 'pendente', 53.69, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d0f99ff710', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2374', 'Hugo Colaborador', 'concluido', 333.74, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d0f99ff710', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3451', 'Ana Solicitacao', 'cancelado', 384.51, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-d0f99ff710', 'REF-37451', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6652', 'Bruno Solicitacao', 'ativo', 66.52, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-d0f99ff710', 'REF-05652', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8707', 'Carla Solicitacao', 'cancelado', 417.07, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-d0f99ff710', 'REF-90707', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6471', 'Diego Solicitacao', 'cancelado', 444.71, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-d0f99ff710', 'REF-93471', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1282', 'Elena Solicitacao', 'concluido', 62.82, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-d0f99ff710', 'REF-05282', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9385', 'Fábio Solicitacao', 'pendente', 413.85, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-d0f99ff710', 'REF-90385', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1720', 'Gisele Solicitacao', 'ativo', 77.2, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-d0f99ff710', 'REF-06720', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4579', 'Hugo Solicitacao', 'cancelado', 395.79, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-d0f99ff710', 'REF-88579', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8526', 'Ana Aprovacao', 'concluido', 55.26, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-d0f99ff710');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5773', 'Bruno Aprovacao', 'pendente', 57.73, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-d0f99ff710');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4399', 'Carla Aprovacao', 'cancelado', 253.99, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-d0f99ff710');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5422', 'Diego Aprovacao', 'concluido', 224.22, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-d0f99ff710');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4208', 'Elena Aprovacao', 'ativo', 372.08, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-d0f99ff710');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6977', 'Fábio Aprovacao', 'pendente', 159.77, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-d0f99ff710');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4615', 'Gisele Aprovacao', 'cancelado', 346.15, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-d0f99ff710');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7623', 'Hugo Aprovacao', 'cancelado', 16.23, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-d0f99ff710');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9751', 'Ana Anexo', 'cancelado', 117.51, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-d0f99ff710');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1901', 'Bruno Anexo', 'pendente', 69.01, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-d0f99ff710');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5482', 'Carla Anexo', 'concluido', 254.82, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-d0f99ff710');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7616', 'Diego Anexo', 'ativo', 266.16, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-d0f99ff710');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3684', 'Elena Anexo', 'ativo', 406.84, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-d0f99ff710');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5517', 'Fábio Anexo', 'pendente', 505.17, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-d0f99ff710');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1796', 'Gisele Anexo', 'ativo', 167.96, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-d0f99ff710');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7310', 'Hugo Anexo', 'concluido', 483.1, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-d0f99ff710');
