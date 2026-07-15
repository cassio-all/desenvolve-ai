-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-caeb8a3b3d
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2523', 'Ana Colaborador', 'cancelado', 315.23, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-caeb8a3b3d', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7925', 'Bruno Colaborador', 'pendente', 509.25, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-caeb8a3b3d', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8334', 'Carla Colaborador', 'concluido', 483.34, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-caeb8a3b3d', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5848', 'Diego Colaborador', 'ativo', 128.48, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-caeb8a3b3d', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5285', 'Elena Colaborador', 'pendente', 82.85, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-caeb8a3b3d', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1788', 'Fábio Colaborador', 'ativo', 137.88, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-caeb8a3b3d', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7672', 'Gisele Colaborador', 'ativo', 136.72, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-caeb8a3b3d', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1155', 'Hugo Colaborador', 'cancelado', 361.55, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-caeb8a3b3d', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2840', 'Ana Solicitacao', 'ativo', 388.4, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-caeb8a3b3d', 'REF-37840', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6596', 'Bruno Solicitacao', 'ativo', 45.96, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-caeb8a3b3d', 'REF-53596', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7489', 'Carla Solicitacao', 'pendente', 334.89, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-caeb8a3b3d', 'REF-82489', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1270', 'Diego Solicitacao', 'concluido', 402.7, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-caeb8a3b3d', 'REF-39270', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-8754', 'Elena Solicitacao', 'concluido', 67.54, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-caeb8a3b3d', 'REF-55754', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9414', 'Fábio Solicitacao', 'concluido', 424.14, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-caeb8a3b3d', 'REF-91414', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1867', 'Gisele Solicitacao', 'cancelado', 418.67, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-caeb8a3b3d', 'REF-40867', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5838', 'Hugo Solicitacao', 'concluido', 488.38, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-caeb8a3b3d', 'REF-47838', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7029', 'Ana Aprovacao', 'pendente', 50.29, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-caeb8a3b3d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2648', 'Bruno Aprovacao', 'ativo', 16.48, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-caeb8a3b3d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9275', 'Carla Aprovacao', 'cancelado', 122.75, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-caeb8a3b3d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7209', 'Diego Aprovacao', 'pendente', 72.09, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-caeb8a3b3d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5879', 'Elena Aprovacao', 'cancelado', 278.79, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-caeb8a3b3d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1567', 'Fábio Aprovacao', 'cancelado', 505.67, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-caeb8a3b3d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-2554', 'Gisele Aprovacao', 'concluido', 325.54, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-caeb8a3b3d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1338', 'Hugo Aprovacao', 'concluido', 283.38, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-caeb8a3b3d');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3737', 'Ana Anexo', 'pendente', 377.37, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-caeb8a3b3d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3729', 'Bruno Anexo', 'pendente', 207.29, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-caeb8a3b3d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7090', 'Carla Anexo', 'concluido', 20.9, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-caeb8a3b3d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7104', 'Diego Anexo', 'ativo', 371.04, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-caeb8a3b3d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6097', 'Elena Anexo', 'pendente', 80.97, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-caeb8a3b3d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3721', 'Fábio Anexo', 'pendente', 377.21, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-caeb8a3b3d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2179', 'Gisele Anexo', 'cancelado', 91.79, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-caeb8a3b3d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6154', 'Hugo Anexo', 'concluido', 101.54, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-caeb8a3b3d');
