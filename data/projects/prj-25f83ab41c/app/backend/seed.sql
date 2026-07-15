-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-25f83ab41c
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4264', 'Ana Colaborador', 'ativo', 272.64, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-25f83ab41c', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8310', 'Bruno Colaborador', 'concluido', 163.1, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-25f83ab41c', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2285', 'Carla Colaborador', 'pendente', 212.85, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-25f83ab41c', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2145', 'Diego Colaborador', 'pendente', 171.45, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-25f83ab41c', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7012', 'Elena Colaborador', 'ativo', 40.12, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-25f83ab41c', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9492', 'Fábio Colaborador', 'ativo', 394.92, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-25f83ab41c', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6036', 'Gisele Colaborador', 'ativo', 10.36, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-25f83ab41c', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3422', 'Hugo Colaborador', 'concluido', 304.22, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-25f83ab41c', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2335', 'Ana Solicitacao', 'cancelado', 53.35, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-25f83ab41c', 'REF-04335', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6554', 'Bruno Solicitacao', 'concluido', 505.54, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-25f83ab41c', 'REF-49554', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1570', 'Carla Solicitacao', 'concluido', 385.7, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-25f83ab41c', 'REF-87570', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2258', 'Diego Solicitacao', 'concluido', 32.58, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-25f83ab41c', 'REF-02258', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6569', 'Elena Solicitacao', 'pendente', 385.69, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-25f83ab41c', 'REF-87569', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-3287', 'Fábio Solicitacao', 'cancelado', 12.87, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-25f83ab41c', 'REF-00287', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9038', 'Gisele Solicitacao', 'concluido', 310.38, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-25f83ab41c', 'REF-80038', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9662', 'Hugo Solicitacao', 'concluido', 386.62, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-25f83ab41c', 'REF-37662', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1553', 'Ana Aprovacao', 'pendente', 125.53, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-25f83ab41c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7071', 'Bruno Aprovacao', 'cancelado', 110.71, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-25f83ab41c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6517', 'Carla Aprovacao', 'pendente', 505.17, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-25f83ab41c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6093', 'Diego Aprovacao', 'pendente', 350.93, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-25f83ab41c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9548', 'Elena Aprovacao', 'ativo', 15.48, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-25f83ab41c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2948', 'Fábio Aprovacao', 'ativo', 319.48, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-25f83ab41c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5266', 'Gisele Aprovacao', 'concluido', 322.66, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-25f83ab41c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-2733', 'Hugo Aprovacao', 'pendente', 117.33, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-25f83ab41c');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-7668', 'Ana Anexo', 'ativo', 26.68, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-25f83ab41c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7995', 'Bruno Anexo', 'cancelado', 59.95, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-25f83ab41c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5703', 'Carla Anexo', 'cancelado', 217.03, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-25f83ab41c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3251', 'Diego Anexo', 'cancelado', 262.51, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-25f83ab41c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1162', 'Elena Anexo', 'concluido', 321.62, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-25f83ab41c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4579', 'Fábio Anexo', 'cancelado', 165.79, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-25f83ab41c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5377', 'Gisele Anexo', 'pendente', 313.77, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-25f83ab41c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6916', 'Hugo Anexo', 'ativo', 279.16, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-25f83ab41c');
