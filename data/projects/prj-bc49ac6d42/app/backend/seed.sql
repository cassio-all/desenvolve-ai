-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-bc49ac6d42
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6471', 'Ana Colaborador', 'cancelado', 434.71, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-bc49ac6d42', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1262', 'Bruno Colaborador', 'concluido', 202.62, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-bc49ac6d42', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3834', 'Carla Colaborador', 'concluido', 428.34, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-bc49ac6d42', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7845', 'Diego Colaborador', 'pendente', 308.45, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-bc49ac6d42', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2186', 'Elena Colaborador', 'concluido', 91.86, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-bc49ac6d42', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3885', 'Fábio Colaborador', 'pendente', 438.85, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-bc49ac6d42', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4320', 'Gisele Colaborador', 'ativo', 63.2, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-bc49ac6d42', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9753', 'Hugo Colaborador', 'pendente', 377.53, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-bc49ac6d42', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7199', 'Ana Solicitacao', 'cancelado', 411.99, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-bc49ac6d42', 'REF-40199', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1859', 'Bruno Solicitacao', 'cancelado', 228.59, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-bc49ac6d42', 'REF-71859', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6526', 'Carla Solicitacao', 'concluido', 375.26, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-bc49ac6d42', 'REF-86526', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2804', 'Diego Solicitacao', 'ativo', 508.04, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-bc49ac6d42', 'REF-99804', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2631', 'Elena Solicitacao', 'cancelado', 306.31, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-bc49ac6d42', 'REF-29631', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-7198', 'Fábio Solicitacao', 'concluido', 81.98, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-bc49ac6d42', 'REF-07198', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9416', 'Gisele Solicitacao', 'ativo', 84.16, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-bc49ac6d42', 'REF-57416', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9942', 'Hugo Solicitacao', 'concluido', 479.42, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-bc49ac6d42', 'REF-46942', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-4154', 'Ana Aprovacao', 'concluido', 371.54, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-bc49ac6d42');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5469', 'Bruno Aprovacao', 'pendente', 174.69, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-bc49ac6d42');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5222', 'Carla Aprovacao', 'concluido', 502.22, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-bc49ac6d42');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7617', 'Diego Aprovacao', 'pendente', 336.17, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-bc49ac6d42');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3919', 'Elena Aprovacao', 'cancelado', 179.19, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-bc49ac6d42');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3984', 'Fábio Aprovacao', 'ativo', 349.84, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-bc49ac6d42');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4576', 'Gisele Aprovacao', 'ativo', 45.76, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-bc49ac6d42');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3297', 'Hugo Aprovacao', 'pendente', 132.97, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-bc49ac6d42');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9551', 'Ana Anexo', 'cancelado', 325.51, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-bc49ac6d42');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1896', 'Bruno Anexo', 'ativo', 108.96, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-bc49ac6d42');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8762', 'Carla Anexo', 'concluido', 397.62, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-bc49ac6d42');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3848', 'Diego Anexo', 'ativo', 138.48, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-bc49ac6d42');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9370', 'Elena Anexo', 'concluido', 433.7, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-bc49ac6d42');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2041', 'Fábio Anexo', 'pendente', 120.41, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-bc49ac6d42');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-9454', 'Gisele Anexo', 'concluido', 254.54, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-bc49ac6d42');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2349', 'Hugo Anexo', 'pendente', 83.49, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-bc49ac6d42');
