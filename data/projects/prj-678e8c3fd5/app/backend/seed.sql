-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-678e8c3fd5
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3641', 'Ana Colaborador', 'pendente', 496.41, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-678e8c3fd5', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7501', 'Bruno Colaborador', 'pendente', 345.01, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-678e8c3fd5', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4847', 'Carla Colaborador', 'cancelado', 118.47, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-678e8c3fd5', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6965', 'Diego Colaborador', 'pendente', 259.65, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-678e8c3fd5', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5183', 'Elena Colaborador', 'cancelado', 221.83, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-678e8c3fd5', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1248', 'Fábio Colaborador', 'ativo', 452.48, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-678e8c3fd5', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5104', 'Gisele Colaborador', 'ativo', 421.04, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-678e8c3fd5', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7219', 'Hugo Colaborador', 'cancelado', 442.19, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-678e8c3fd5', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2767', 'Ana Solicitacao', 'cancelado', 27.67, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-678e8c3fd5', 'REF-01767', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6090', 'Bruno Solicitacao', 'concluido', 40.9, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-678e8c3fd5', 'REF-53090', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5188', 'Carla Solicitacao', 'ativo', 161.88, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-678e8c3fd5', 'REF-65188', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9652', 'Diego Solicitacao', 'ativo', 396.52, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-678e8c3fd5', 'REF-38652', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9244', 'Elena Solicitacao', 'ativo', 82.44, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-678e8c3fd5', 'REF-57244', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2824', 'Fábio Solicitacao', 'ativo', 478.24, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-678e8c3fd5', 'REF-46824', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2225', 'Gisele Solicitacao', 'pendente', 302.25, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-678e8c3fd5', 'REF-79225', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2913', 'Hugo Solicitacao', 'pendente', 489.13, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-678e8c3fd5', 'REF-97913', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1589', 'Ana Aprovacao', 'pendente', 485.89, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-678e8c3fd5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2252', 'Bruno Aprovacao', 'ativo', 492.52, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-678e8c3fd5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7456', 'Carla Aprovacao', 'ativo', 134.56, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-678e8c3fd5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5751', 'Diego Aprovacao', 'cancelado', 307.51, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-678e8c3fd5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-1319', 'Elena Aprovacao', 'cancelado', 483.19, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-678e8c3fd5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-4761', 'Fábio Aprovacao', 'pendente', 157.61, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-678e8c3fd5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4821', 'Gisele Aprovacao', 'pendente', 238.21, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-678e8c3fd5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3264', 'Hugo Aprovacao', 'ativo', 232.64, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-678e8c3fd5');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1708', 'Ana Anexo', 'ativo', 507.08, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-678e8c3fd5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1775', 'Bruno Anexo', 'cancelado', 407.75, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-678e8c3fd5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5370', 'Carla Anexo', 'concluido', 63.7, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-678e8c3fd5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8156', 'Diego Anexo', 'ativo', 61.56, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-678e8c3fd5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8060', 'Elena Anexo', 'ativo', 150.6, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-678e8c3fd5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2320', 'Fábio Anexo', 'ativo', 353.2, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-678e8c3fd5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8116', 'Gisele Anexo', 'ativo', 161.16, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-678e8c3fd5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1599', 'Hugo Anexo', 'cancelado', 345.99, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-678e8c3fd5');
