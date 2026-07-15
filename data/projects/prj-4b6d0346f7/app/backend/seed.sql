-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4b6d0346f7
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6406', 'Ana Colaborador', 'concluido', 264.06, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4b6d0346f7', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3235', 'Bruno Colaborador', 'cancelado', 42.35, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4b6d0346f7', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8067', 'Carla Colaborador', 'cancelado', 30.67, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4b6d0346f7', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3587', 'Diego Colaborador', 'cancelado', 85.87, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4b6d0346f7', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9612', 'Elena Colaborador', 'ativo', 376.12, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4b6d0346f7', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2334', 'Fábio Colaborador', 'concluido', 343.34, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4b6d0346f7', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9161', 'Gisele Colaborador', 'pendente', 241.61, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4b6d0346f7', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5812', 'Hugo Colaborador', 'ativo', 378.12, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4b6d0346f7', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5176', 'Ana Solicitacao', 'ativo', 471.76, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-4b6d0346f7', 'REF-46176', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6942', 'Bruno Solicitacao', 'concluido', 189.42, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-4b6d0346f7', 'REF-67942', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6721', 'Carla Solicitacao', 'pendente', 217.21, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-4b6d0346f7', 'REF-70721', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9753', 'Diego Solicitacao', 'pendente', 97.53, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-4b6d0346f7', 'REF-08753', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2352', 'Elena Solicitacao', 'ativo', 63.52, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-4b6d0346f7', 'REF-05352', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-7819', 'Fábio Solicitacao', 'cancelado', 108.19, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-4b6d0346f7', 'REF-09819', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5646', 'Gisele Solicitacao', 'concluido', 266.46, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-4b6d0346f7', 'REF-25646', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-3770', 'Hugo Solicitacao', 'concluido', 267.7, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-4b6d0346f7', 'REF-75770', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5260', 'Ana Aprovacao', 'ativo', 502.6, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-4b6d0346f7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9163', 'Bruno Aprovacao', 'cancelado', 221.63, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-4b6d0346f7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1511', 'Carla Aprovacao', 'cancelado', 505.11, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-4b6d0346f7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3758', 'Diego Aprovacao', 'concluido', 67.58, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-4b6d0346f7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8785', 'Elena Aprovacao', 'pendente', 407.85, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-4b6d0346f7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6207', 'Fábio Aprovacao', 'cancelado', 332.07, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-4b6d0346f7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4527', 'Gisele Aprovacao', 'cancelado', 315.27, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-4b6d0346f7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7358', 'Hugo Aprovacao', 'concluido', 433.58, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-4b6d0346f7');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9494', 'Ana Anexo', 'concluido', 74.94, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-4b6d0346f7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6852', 'Bruno Anexo', 'ativo', 88.52, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-4b6d0346f7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8322', 'Carla Anexo', 'concluido', 393.22, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-4b6d0346f7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7890', 'Diego Anexo', 'concluido', 438.9, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-4b6d0346f7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5823', 'Elena Anexo', 'cancelado', 508.23, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-4b6d0346f7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3400', 'Fábio Anexo', 'ativo', 74.0, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-4b6d0346f7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6434', 'Gisele Anexo', 'concluido', 454.34, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-4b6d0346f7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3828', 'Hugo Anexo', 'ativo', 48.28, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-4b6d0346f7');
