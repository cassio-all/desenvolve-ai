-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e4b0562935
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6820', 'Ana Colaborador', 'ativo', 488.2, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e4b0562935', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3567', 'Bruno Colaborador', 'cancelado', 85.67, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e4b0562935', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7423', 'Carla Colaborador', 'cancelado', 24.23, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e4b0562935', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8057', 'Diego Colaborador', 'pendente', 330.57, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e4b0562935', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9569', 'Elena Colaborador', 'pendente', 155.69, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e4b0562935', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8091', 'Fábio Colaborador', 'cancelado', 420.91, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e4b0562935', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4536', 'Gisele Colaborador', 'ativo', 85.36, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e4b0562935', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3278', 'Hugo Colaborador', 'concluido', 372.78, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e4b0562935', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4644', 'Ana Solicitacao', 'ativo', 56.44, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-e4b0562935', 'REF-04644', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5544', 'Bruno Solicitacao', 'ativo', 255.44, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-e4b0562935', 'REF-24544', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7464', 'Carla Solicitacao', 'ativo', 314.64, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-e4b0562935', 'REF-80464', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4908', 'Diego Solicitacao', 'ativo', 419.08, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-e4b0562935', 'REF-90908', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2250', 'Elena Solicitacao', 'concluido', 392.5, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-e4b0562935', 'REF-38250', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9128', 'Fábio Solicitacao', 'ativo', 221.28, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-e4b0562935', 'REF-71128', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1432', 'Gisele Solicitacao', 'ativo', 434.32, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-e4b0562935', 'REF-42432', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9777', 'Hugo Solicitacao', 'pendente', 57.77, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-e4b0562935', 'REF-04777', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9255', 'Ana Aprovacao', 'cancelado', 52.55, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-e4b0562935');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5679', 'Bruno Aprovacao', 'cancelado', 476.79, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-e4b0562935');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4614', 'Carla Aprovacao', 'concluido', 356.14, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-e4b0562935');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3624', 'Diego Aprovacao', 'ativo', 456.24, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-e4b0562935');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8263', 'Elena Aprovacao', 'cancelado', 462.63, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-e4b0562935');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3392', 'Fábio Aprovacao', 'ativo', 293.92, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-e4b0562935');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8688', 'Gisele Aprovacao', 'ativo', 186.88, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-e4b0562935');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8504', 'Hugo Aprovacao', 'ativo', 175.04, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-e4b0562935');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6876', 'Ana Anexo', 'ativo', 48.76, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-e4b0562935');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3192', 'Bruno Anexo', 'ativo', 161.92, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-e4b0562935');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4349', 'Carla Anexo', 'pendente', 63.49, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-e4b0562935');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5926', 'Diego Anexo', 'concluido', 429.26, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-e4b0562935');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8426', 'Elena Anexo', 'concluido', 444.26, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-e4b0562935');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1591', 'Fábio Anexo', 'cancelado', 45.91, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-e4b0562935');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1525', 'Gisele Anexo', 'pendente', 175.25, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-e4b0562935');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1353', 'Hugo Anexo', 'pendente', 203.53, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-e4b0562935');
