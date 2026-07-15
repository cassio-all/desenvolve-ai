-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7756bf8806
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6519', 'Ana Colaborador', 'cancelado', 405.19, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7756bf8806', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9860', 'Bruno Colaborador', 'ativo', 478.6, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7756bf8806', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5716', 'Carla Colaborador', 'ativo', 247.16, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7756bf8806', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1670', 'Diego Colaborador', 'concluido', 346.7, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7756bf8806', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8747', 'Elena Colaborador', 'cancelado', 467.47, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7756bf8806', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5901', 'Fábio Colaborador', 'pendente', 429.01, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7756bf8806', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3029', 'Gisele Colaborador', 'pendente', 410.29, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7756bf8806', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9038', 'Hugo Colaborador', 'concluido', 130.38, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7756bf8806', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3244', 'Ana Solicitacao', 'ativo', 262.44, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-7756bf8806', 'REF-75244', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6458', 'Bruno Solicitacao', 'concluido', 144.58, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-7756bf8806', 'REF-13458', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8584', 'Carla Solicitacao', 'ativo', 265.84, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-7756bf8806', 'REF-75584', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1944', 'Diego Solicitacao', 'ativo', 399.44, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-7756bf8806', 'REF-88944', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7434', 'Elena Solicitacao', 'concluido', 284.34, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-7756bf8806', 'REF-77434', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5898', 'Fábio Solicitacao', 'concluido', 408.98, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-7756bf8806', 'REF-89898', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8288', 'Gisele Solicitacao', 'ativo', 92.88, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-7756bf8806', 'REF-08288', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7008', 'Hugo Solicitacao', 'ativo', 330.08, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-7756bf8806', 'REF-32008', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-6660', 'Ana Aprovacao', 'ativo', 396.6, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-7756bf8806');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6753', 'Bruno Aprovacao', 'pendente', 127.53, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-7756bf8806');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-8710', 'Carla Aprovacao', 'concluido', 277.1, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-7756bf8806');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2401', 'Diego Aprovacao', 'pendente', 364.01, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-7756bf8806');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6900', 'Elena Aprovacao', 'ativo', 509.0, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-7756bf8806');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-4132', 'Fábio Aprovacao', 'ativo', 121.32, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-7756bf8806');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7282', 'Gisele Aprovacao', 'concluido', 462.82, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-7756bf8806');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7016', 'Hugo Aprovacao', 'ativo', 340.16, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-7756bf8806');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6137', 'Ana Anexo', 'pendente', 61.37, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-7756bf8806');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1088', 'Bruno Anexo', 'ativo', 480.88, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-7756bf8806');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-9184', 'Carla Anexo', 'ativo', 51.84, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-7756bf8806');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7686', 'Diego Anexo', 'concluido', 286.86, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-7756bf8806');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3664', 'Elena Anexo', 'ativo', 226.64, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-7756bf8806');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4541', 'Fábio Anexo', 'pendente', 385.41, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-7756bf8806');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8862', 'Gisele Anexo', 'concluido', 178.62, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-7756bf8806');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4667', 'Hugo Anexo', 'cancelado', 266.67, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-7756bf8806');
