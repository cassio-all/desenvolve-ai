-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-910c22336f
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7431', 'Ana Colaborador', 'cancelado', 484.31, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-910c22336f', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2268', 'Bruno Colaborador', 'ativo', 252.68, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-910c22336f', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7038', 'Carla Colaborador', 'concluido', 410.38, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-910c22336f', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1286', 'Diego Colaborador', 'concluido', 242.86, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-910c22336f', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3852', 'Elena Colaborador', 'ativo', 318.52, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-910c22336f', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7587', 'Fábio Colaborador', 'cancelado', 465.87, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-910c22336f', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9355', 'Gisele Colaborador', 'cancelado', 503.55, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-910c22336f', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3709', 'Hugo Colaborador', 'pendente', 487.09, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-910c22336f', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1192', 'Ana Solicitacao', 'ativo', 481.92, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-910c22336f', 'REF-47192', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6237', 'Bruno Solicitacao', 'pendente', 342.37, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-910c22336f', 'REF-83237', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3132', 'Carla Solicitacao', 'ativo', 41.32, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-910c22336f', 'REF-03132', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7184', 'Diego Solicitacao', 'ativo', 51.84, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-910c22336f', 'REF-54184', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-8767', 'Elena Solicitacao', 'cancelado', 337.67, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-910c22336f', 'REF-82767', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1802', 'Fábio Solicitacao', 'concluido', 88.02, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-910c22336f', 'REF-57802', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9193', 'Gisele Solicitacao', 'pendente', 41.93, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-910c22336f', 'REF-53193', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7539', 'Hugo Solicitacao', 'cancelado', 495.39, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-910c22336f', 'REF-48539', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2420', 'Ana Aprovacao', 'ativo', 474.2, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-910c22336f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7075', 'Bruno Aprovacao', 'cancelado', 500.75, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-910c22336f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9524', 'Carla Aprovacao', 'ativo', 235.24, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-910c22336f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6737', 'Diego Aprovacao', 'pendente', 367.37, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-910c22336f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3633', 'Elena Aprovacao', 'pendente', 476.33, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-910c22336f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7596', 'Fábio Aprovacao', 'ativo', 475.96, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-910c22336f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5933', 'Gisele Aprovacao', 'pendente', 249.33, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-910c22336f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-2758', 'Hugo Aprovacao', 'concluido', 97.58, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-910c22336f');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-7656', 'Ana Anexo', 'ativo', 386.56, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-910c22336f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8892', 'Bruno Anexo', 'ativo', 468.92, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-910c22336f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8136', 'Carla Anexo', 'ativo', 71.36, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-910c22336f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-9788', 'Diego Anexo', 'ativo', 507.88, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-910c22336f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5589', 'Elena Anexo', 'pendente', 405.89, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-910c22336f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3452', 'Fábio Anexo', 'ativo', 464.52, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-910c22336f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3450', 'Gisele Anexo', 'concluido', 214.5, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-910c22336f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1082', 'Hugo Anexo', 'concluido', 280.82, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-910c22336f');
