-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-608e9ed4a6
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1743', 'Ana Colaborador', 'cancelado', 387.43, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-608e9ed4a6', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5169', 'Bruno Colaborador', 'pendente', 391.69, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-608e9ed4a6', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8364', 'Carla Colaborador', 'ativo', 103.64, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-608e9ed4a6', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3542', 'Diego Colaborador', 'concluido', 205.42, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-608e9ed4a6', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3149', 'Elena Colaborador', 'pendente', 141.49, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-608e9ed4a6', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4761', 'Fábio Colaborador', 'pendente', 197.61, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-608e9ed4a6', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2484', 'Gisele Colaborador', 'ativo', 24.84, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-608e9ed4a6', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8582', 'Hugo Colaborador', 'concluido', 485.82, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-608e9ed4a6', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2100', 'Ana Solicitacao', 'ativo', 31.0, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-608e9ed4a6', 'REF-02100', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1501', 'Bruno Solicitacao', 'pendente', 235.01, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-608e9ed4a6', 'REF-22501', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3998', 'Carla Solicitacao', 'concluido', 359.98, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-608e9ed4a6', 'REF-84998', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1962', 'Diego Solicitacao', 'concluido', 499.62, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-608e9ed4a6', 'REF-48962', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2547', 'Elena Solicitacao', 'cancelado', 415.47, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-608e9ed4a6', 'REF-40547', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2924', 'Fábio Solicitacao', 'ativo', 149.24, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-608e9ed4a6', 'REF-63924', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4495', 'Gisele Solicitacao', 'cancelado', 434.95, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-608e9ed4a6', 'REF-92495', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1651', 'Hugo Solicitacao', 'cancelado', 296.51, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-608e9ed4a6', 'REF-78651', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-6353', 'Ana Aprovacao', 'pendente', 283.53, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-608e9ed4a6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6460', 'Bruno Aprovacao', 'ativo', 454.6, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-608e9ed4a6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4793', 'Carla Aprovacao', 'pendente', 477.93, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-608e9ed4a6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-4480', 'Diego Aprovacao', 'ativo', 74.8, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-608e9ed4a6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-7678', 'Elena Aprovacao', 'concluido', 486.78, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-608e9ed4a6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-5366', 'Fábio Aprovacao', 'concluido', 33.66, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-608e9ed4a6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3977', 'Gisele Aprovacao', 'pendente', 199.77, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-608e9ed4a6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5318', 'Hugo Aprovacao', 'concluido', 393.18, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-608e9ed4a6');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2855', 'Ana Anexo', 'cancelado', 278.55, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-608e9ed4a6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3456', 'Bruno Anexo', 'ativo', 294.56, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-608e9ed4a6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4899', 'Carla Anexo', 'cancelado', 118.99, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-608e9ed4a6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4679', 'Diego Anexo', 'cancelado', 276.79, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-608e9ed4a6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-4305', 'Elena Anexo', 'pendente', 63.05, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-608e9ed4a6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2090', 'Fábio Anexo', 'concluido', 320.9, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-608e9ed4a6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-9747', 'Gisele Anexo', 'cancelado', 37.47, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-608e9ed4a6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6364', 'Hugo Anexo', 'ativo', 403.64, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-608e9ed4a6');
