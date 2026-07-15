-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a2b00267b3
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4624', 'Ana Colaborador', 'ativo', 236.24, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a2b00267b3', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1622', 'Bruno Colaborador', 'concluido', 466.22, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a2b00267b3', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5670', 'Carla Colaborador', 'concluido', 286.7, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a2b00267b3', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2086', 'Diego Colaborador', 'concluido', 60.86, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a2b00267b3', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6337', 'Elena Colaborador', 'pendente', 263.37, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a2b00267b3', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2193', 'Fábio Colaborador', 'pendente', 51.93, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a2b00267b3', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6128', 'Gisele Colaborador', 'ativo', 211.28, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a2b00267b3', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8315', 'Hugo Colaborador', 'cancelado', 413.15, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a2b00267b3', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9654', 'Ana Solicitacao', 'concluido', 356.54, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-a2b00267b3', 'REF-84654', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2631', 'Bruno Solicitacao', 'cancelado', 306.31, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-a2b00267b3', 'REF-79631', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6183', 'Carla Solicitacao', 'cancelado', 381.83, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-a2b00267b3', 'REF-87183', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3142', 'Diego Solicitacao', 'concluido', 351.42, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-a2b00267b3', 'REF-84142', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1470', 'Elena Solicitacao', 'concluido', 264.7, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-a2b00267b3', 'REF-75470', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-8505', 'Fábio Solicitacao', 'pendente', 175.05, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-a2b00267b3', 'REF-16505', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7919', 'Gisele Solicitacao', 'cancelado', 89.19, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-a2b00267b3', 'REF-57919', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-6649', 'Hugo Solicitacao', 'pendente', 46.49, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-a2b00267b3', 'REF-53649', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3435', 'Ana Aprovacao', 'cancelado', 424.35, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-a2b00267b3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3813', 'Bruno Aprovacao', 'pendente', 388.13, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-a2b00267b3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-8789', 'Carla Aprovacao', 'pendente', 467.89, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-a2b00267b3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3181', 'Diego Aprovacao', 'pendente', 291.81, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-a2b00267b3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2269', 'Elena Aprovacao', 'pendente', 372.69, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-a2b00267b3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7682', 'Fábio Aprovacao', 'concluido', 276.82, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-a2b00267b3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6378', 'Gisele Aprovacao', 'concluido', 183.78, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-a2b00267b3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8528', 'Hugo Aprovacao', 'ativo', 445.28, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-a2b00267b3');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9977', 'Ana Anexo', 'pendente', 459.77, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-a2b00267b3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5064', 'Bruno Anexo', 'ativo', 30.64, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-a2b00267b3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1701', 'Carla Anexo', 'pendente', 347.01, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-a2b00267b3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-9018', 'Diego Anexo', 'concluido', 380.18, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-a2b00267b3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6179', 'Elena Anexo', 'cancelado', 491.79, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-a2b00267b3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1509', 'Fábio Anexo', 'pendente', 35.09, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-a2b00267b3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6285', 'Gisele Anexo', 'pendente', 182.85, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-a2b00267b3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8070', 'Hugo Anexo', 'concluido', 30.7, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-a2b00267b3');
