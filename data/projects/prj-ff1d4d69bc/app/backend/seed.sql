-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ff1d4d69bc
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6252', 'Ana Colaborador', 'ativo', 352.52, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ff1d4d69bc', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2399', 'Bruno Colaborador', 'cancelado', 63.99, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ff1d4d69bc', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5586', 'Carla Colaborador', 'concluido', 215.86, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ff1d4d69bc', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6604', 'Diego Colaborador', 'ativo', 476.04, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ff1d4d69bc', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7702', 'Elena Colaborador', 'concluido', 177.02, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ff1d4d69bc', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3153', 'Fábio Colaborador', 'pendente', 351.53, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ff1d4d69bc', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9589', 'Gisele Colaborador', 'pendente', 195.89, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ff1d4d69bc', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4234', 'Hugo Colaborador', 'concluido', 372.34, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ff1d4d69bc', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3234', 'Ana Solicitacao', 'concluido', 222.34, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-ff1d4d69bc', 'REF-71234', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1302', 'Bruno Solicitacao', 'concluido', 363.02, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-ff1d4d69bc', 'REF-35302', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7086', 'Carla Solicitacao', 'concluido', 470.86, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-ff1d4d69bc', 'REF-46086', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8632', 'Diego Solicitacao', 'ativo', 276.32, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-ff1d4d69bc', 'REF-76632', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1415', 'Elena Solicitacao', 'cancelado', 364.15, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-ff1d4d69bc', 'REF-85415', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2740', 'Fábio Solicitacao', 'ativo', 337.4, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-ff1d4d69bc', 'REF-82740', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7899', 'Gisele Solicitacao', 'cancelado', 268.99, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-ff1d4d69bc', 'REF-75899', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1809', 'Hugo Solicitacao', 'pendente', 428.09, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-ff1d4d69bc', 'REF-41809', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5809', 'Ana Aprovacao', 'pendente', 188.09, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-ff1d4d69bc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3185', 'Bruno Aprovacao', 'pendente', 491.85, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-ff1d4d69bc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3716', 'Carla Aprovacao', 'ativo', 367.16, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-ff1d4d69bc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6027', 'Diego Aprovacao', 'cancelado', 110.27, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-ff1d4d69bc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4713', 'Elena Aprovacao', 'pendente', 97.13, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-ff1d4d69bc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-5780', 'Fábio Aprovacao', 'ativo', 37.8, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-ff1d4d69bc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3113', 'Gisele Aprovacao', 'pendente', 151.13, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-ff1d4d69bc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1143', 'Hugo Aprovacao', 'cancelado', 311.43, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-ff1d4d69bc');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5818', 'Ana Anexo', 'concluido', 428.18, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-ff1d4d69bc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8440', 'Bruno Anexo', 'ativo', 324.4, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-ff1d4d69bc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4010', 'Carla Anexo', 'concluido', 360.1, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-ff1d4d69bc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2653', 'Diego Anexo', 'pendente', 296.53, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-ff1d4d69bc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6880', 'Elena Anexo', 'ativo', 248.8, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-ff1d4d69bc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1505', 'Fábio Anexo', 'pendente', 265.05, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-ff1d4d69bc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1222', 'Gisele Anexo', 'concluido', 502.22, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-ff1d4d69bc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8961', 'Hugo Anexo', 'pendente', 289.61, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-ff1d4d69bc');
