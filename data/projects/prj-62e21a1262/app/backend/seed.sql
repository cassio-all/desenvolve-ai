-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-62e21a1262
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9227', 'Ana Colaborador', 'cancelado', 172.27, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-62e21a1262', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7358', 'Bruno Colaborador', 'concluido', 193.58, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-62e21a1262', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3582', 'Carla Colaborador', 'concluido', 15.82, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-62e21a1262', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4412', 'Diego Colaborador', 'ativo', 344.12, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-62e21a1262', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5729', 'Elena Colaborador', 'pendente', 407.29, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-62e21a1262', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3441', 'Fábio Colaborador', 'pendente', 304.41, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-62e21a1262', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3372', 'Gisele Colaborador', 'ativo', 443.72, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-62e21a1262', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5603', 'Hugo Colaborador', 'cancelado', 306.03, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-62e21a1262', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-8462', 'Ana Solicitacao', 'concluido', 314.62, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-62e21a1262', 'REF-30462', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1532', 'Bruno Solicitacao', 'ativo', 165.32, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-62e21a1262', 'REF-15532', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3742', 'Carla Solicitacao', 'concluido', 147.42, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-62e21a1262', 'REF-63742', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9508', 'Diego Solicitacao', 'ativo', 195.08, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-62e21a1262', 'REF-18508', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-8415', 'Elena Solicitacao', 'cancelado', 374.15, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-62e21a1262', 'REF-36415', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5961', 'Fábio Solicitacao', 'pendente', 19.61, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-62e21a1262', 'REF-00961', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8698', 'Gisele Solicitacao', 'concluido', 406.98, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-62e21a1262', 'REF-39698', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9003', 'Hugo Solicitacao', 'cancelado', 460.03, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-62e21a1262', 'REF-95003', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2312', 'Ana Aprovacao', 'ativo', 463.12, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-62e21a1262');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3736', 'Bruno Aprovacao', 'ativo', 117.36, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-62e21a1262');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1006', 'Carla Aprovacao', 'concluido', 500.06, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-62e21a1262');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2954', 'Diego Aprovacao', 'concluido', 299.54, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-62e21a1262');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-1661', 'Elena Aprovacao', 'pendente', 336.61, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-62e21a1262');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3538', 'Fábio Aprovacao', 'concluido', 255.38, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-62e21a1262');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5180', 'Gisele Aprovacao', 'ativo', 361.8, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-62e21a1262');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8823', 'Hugo Aprovacao', 'cancelado', 318.23, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-62e21a1262');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-8807', 'Ana Anexo', 'cancelado', 38.07, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-62e21a1262');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5368', 'Bruno Anexo', 'ativo', 173.68, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-62e21a1262');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1791', 'Carla Anexo', 'cancelado', 237.91, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-62e21a1262');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4298', 'Diego Anexo', 'concluido', 292.98, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-62e21a1262');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6637', 'Elena Anexo', 'pendente', 276.37, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-62e21a1262');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-8228', 'Fábio Anexo', 'ativo', 52.28, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-62e21a1262');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4371', 'Gisele Anexo', 'cancelado', 333.71, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-62e21a1262');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-9552', 'Hugo Anexo', 'ativo', 385.52, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-62e21a1262');
