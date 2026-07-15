-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9865d24d6c
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6345', 'Ana Colaborador', 'pendente', 213.45, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9865d24d6c', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8731', 'Bruno Colaborador', 'cancelado', 127.31, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9865d24d6c', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1524', 'Carla Colaborador', 'ativo', 465.24, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9865d24d6c', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8969', 'Diego Colaborador', 'pendente', 239.69, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9865d24d6c', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3132', 'Elena Colaborador', 'ativo', 451.32, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9865d24d6c', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9916', 'Fábio Colaborador', 'ativo', 199.16, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9865d24d6c', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4638', 'Gisele Colaborador', 'concluido', 86.38, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9865d24d6c', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1602', 'Hugo Colaborador', 'concluido', 96.02, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9865d24d6c', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9782', 'Ana Solicitacao', 'concluido', 17.82, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-9865d24d6c', 'REF-00782', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-9538', 'Bruno Solicitacao', 'concluido', 265.38, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-9865d24d6c', 'REF-25538', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7362', 'Carla Solicitacao', 'concluido', 383.62, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-9865d24d6c', 'REF-37362', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8314', 'Diego Solicitacao', 'concluido', 483.14, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-9865d24d6c', 'REF-47314', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7901', 'Elena Solicitacao', 'pendente', 259.01, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-9865d24d6c', 'REF-74901', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4023', 'Fábio Solicitacao', 'cancelado', 140.23, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-9865d24d6c', 'REF-63023', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1671', 'Gisele Solicitacao', 'cancelado', 466.71, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-9865d24d6c', 'REF-95671', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7973', 'Hugo Solicitacao', 'pendente', 489.73, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-9865d24d6c', 'REF-97973', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8978', 'Ana Aprovacao', 'concluido', 19.78, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-9865d24d6c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9471', 'Bruno Aprovacao', 'cancelado', 304.71, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-9865d24d6c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9991', 'Carla Aprovacao', 'cancelado', 469.91, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-9865d24d6c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1379', 'Diego Aprovacao', 'cancelado', 423.79, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-9865d24d6c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3464', 'Elena Aprovacao', 'ativo', 434.64, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-9865d24d6c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3748', 'Fábio Aprovacao', 'ativo', 277.48, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-9865d24d6c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3953', 'Gisele Aprovacao', 'pendente', 29.53, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-9865d24d6c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9715', 'Hugo Aprovacao', 'cancelado', 437.15, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-9865d24d6c');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4407', 'Ana Anexo', 'cancelado', 134.07, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-9865d24d6c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3877', 'Bruno Anexo', 'pendente', 338.77, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-9865d24d6c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8349', 'Carla Anexo', 'pendente', 473.49, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-9865d24d6c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4665', 'Diego Anexo', 'pendente', 306.65, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-9865d24d6c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5271', 'Elena Anexo', 'cancelado', 52.71, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-9865d24d6c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6954', 'Fábio Anexo', 'concluido', 109.54, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-9865d24d6c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2413', 'Gisele Anexo', 'pendente', 334.13, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-9865d24d6c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4966', 'Hugo Anexo', 'concluido', 69.66, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-9865d24d6c');
