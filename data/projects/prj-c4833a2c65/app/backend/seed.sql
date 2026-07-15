-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c4833a2c65
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2444', 'Ana Colaborador', 'ativo', 94.44, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c4833a2c65', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1636', 'Bruno Colaborador', 'ativo', 86.36, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c4833a2c65', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2374', 'Carla Colaborador', 'concluido', 443.74, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c4833a2c65', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2792', 'Diego Colaborador', 'ativo', 217.92, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c4833a2c65', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6825', 'Elena Colaborador', 'pendente', 468.25, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c4833a2c65', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5203', 'Fábio Colaborador', 'cancelado', 362.03, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c4833a2c65', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4885', 'Gisele Colaborador', 'pendente', 428.85, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c4833a2c65', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2013', 'Hugo Colaborador', 'pendente', 170.13, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c4833a2c65', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6026', 'Ana Solicitacao', 'concluido', 450.26, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-c4833a2c65', 'REF-44026', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8829', 'Bruno Solicitacao', 'pendente', 148.29, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-c4833a2c65', 'REF-63829', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5232', 'Carla Solicitacao', 'ativo', 312.32, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-c4833a2c65', 'REF-30232', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7564', 'Diego Solicitacao', 'ativo', 285.64, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-c4833a2c65', 'REF-27564', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7401', 'Elena Solicitacao', 'pendente', 164.01, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-c4833a2c65', 'REF-15401', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5520', 'Fábio Solicitacao', 'ativo', 255.2, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-c4833a2c65', 'REF-74520', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7049', 'Gisele Solicitacao', 'pendente', 170.49, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-c4833a2c65', 'REF-16049', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9353', 'Hugo Solicitacao', 'pendente', 263.53, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-c4833a2c65', 'REF-25353', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2111', 'Ana Aprovacao', 'cancelado', 61.11, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-c4833a2c65');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8264', 'Bruno Aprovacao', 'ativo', 52.64, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-c4833a2c65');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7141', 'Carla Aprovacao', 'pendente', 181.41, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-c4833a2c65');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7935', 'Diego Aprovacao', 'cancelado', 39.35, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-c4833a2c65');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9946', 'Elena Aprovacao', 'concluido', 299.46, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-c4833a2c65');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-4785', 'Fábio Aprovacao', 'pendente', 77.85, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-c4833a2c65');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8542', 'Gisele Aprovacao', 'concluido', 225.42, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-c4833a2c65');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3312', 'Hugo Aprovacao', 'ativo', 283.12, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-c4833a2c65');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-8536', 'Ana Anexo', 'ativo', 175.36, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-c4833a2c65');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3815', 'Bruno Anexo', 'cancelado', 198.15, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-c4833a2c65');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6788', 'Carla Anexo', 'ativo', 357.88, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-c4833a2c65');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8638', 'Diego Anexo', 'concluido', 16.38, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-c4833a2c65');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6056', 'Elena Anexo', 'ativo', 410.56, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-c4833a2c65');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-8971', 'Fábio Anexo', 'cancelado', 149.71, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-c4833a2c65');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8665', 'Gisele Anexo', 'pendente', 256.65, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-c4833a2c65');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8030', 'Hugo Anexo', 'concluido', 470.3, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-c4833a2c65');
