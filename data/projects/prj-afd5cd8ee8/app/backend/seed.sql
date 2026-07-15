-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-afd5cd8ee8
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9771', 'Ana Colaborador', 'cancelado', 117.71, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-afd5cd8ee8', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5377', 'Bruno Colaborador', 'pendente', 223.77, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-afd5cd8ee8', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8093', 'Carla Colaborador', 'pendente', 190.93, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-afd5cd8ee8', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2616', 'Diego Colaborador', 'ativo', 106.16, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-afd5cd8ee8', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8908', 'Elena Colaborador', 'ativo', 489.08, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-afd5cd8ee8', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2322', 'Fábio Colaborador', 'concluido', 313.22, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-afd5cd8ee8', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5493', 'Gisele Colaborador', 'pendente', 344.93, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-afd5cd8ee8', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9609', 'Hugo Colaborador', 'pendente', 106.09, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-afd5cd8ee8', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9684', 'Ana Solicitacao', 'ativo', 16.84, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-afd5cd8ee8', 'REF-50684', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7574', 'Bruno Solicitacao', 'concluido', 295.74, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-afd5cd8ee8', 'REF-28574', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3113', 'Carla Solicitacao', 'pendente', 291.13, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-afd5cd8ee8', 'REF-78113', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3104', 'Diego Solicitacao', 'ativo', 241.04, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-afd5cd8ee8', 'REF-73104', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6725', 'Elena Solicitacao', 'pendente', 117.25, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-afd5cd8ee8', 'REF-60725', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4008', 'Fábio Solicitacao', 'ativo', 100.08, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-afd5cd8ee8', 'REF-09008', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4601', 'Gisele Solicitacao', 'pendente', 336.01, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-afd5cd8ee8', 'REF-82601', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8870', 'Hugo Solicitacao', 'concluido', 448.7, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-afd5cd8ee8', 'REF-43870', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7058', 'Ana Aprovacao', 'concluido', 340.58, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-afd5cd8ee8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7446', 'Bruno Aprovacao', 'concluido', 134.46, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-afd5cd8ee8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1720', 'Carla Aprovacao', 'ativo', 77.2, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-afd5cd8ee8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-4446', 'Diego Aprovacao', 'concluido', 464.46, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-afd5cd8ee8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5419', 'Elena Aprovacao', 'cancelado', 484.19, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-afd5cd8ee8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3779', 'Fábio Aprovacao', 'cancelado', 277.79, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-afd5cd8ee8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5734', 'Gisele Aprovacao', 'concluido', 67.34, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-afd5cd8ee8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-2984', 'Hugo Aprovacao', 'ativo', 59.84, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-afd5cd8ee8');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5921', 'Ana Anexo', 'pendente', 59.21, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-afd5cd8ee8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3021', 'Bruno Anexo', 'pendente', 450.21, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-afd5cd8ee8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5078', 'Carla Anexo', 'concluido', 460.78, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-afd5cd8ee8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7863', 'Diego Anexo', 'cancelado', 68.63, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-afd5cd8ee8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9833', 'Elena Anexo', 'pendente', 468.33, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-afd5cd8ee8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6479', 'Fábio Anexo', 'cancelado', 124.79, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-afd5cd8ee8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8654', 'Gisele Anexo', 'concluido', 326.54, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-afd5cd8ee8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2860', 'Hugo Anexo', 'ativo', 298.6, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-afd5cd8ee8');
