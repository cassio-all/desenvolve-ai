-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-42197e8cc5
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6994', 'Ana Colaborador', 'concluido', 369.94, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-42197e8cc5', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8488', 'Bruno Colaborador', 'ativo', 494.88, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-42197e8cc5', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9162', 'Carla Colaborador', 'concluido', 311.62, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-42197e8cc5', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5230', 'Diego Colaborador', 'concluido', 402.3, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-42197e8cc5', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7618', 'Elena Colaborador', 'concluido', 436.18, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-42197e8cc5', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3882', 'Fábio Colaborador', 'concluido', 78.82, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-42197e8cc5', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1311', 'Gisele Colaborador', 'cancelado', 473.11, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-42197e8cc5', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1527', 'Hugo Colaborador', 'cancelado', 445.27, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-42197e8cc5', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-8308', 'Ana Solicitacao', 'ativo', 63.08, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-42197e8cc5', 'REF-05308', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4531', 'Bruno Solicitacao', 'cancelado', 305.31, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-42197e8cc5', 'REF-79531', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-9173', 'Carla Solicitacao', 'pendente', 31.73, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-42197e8cc5', 'REF-52173', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4079', 'Diego Solicitacao', 'cancelado', 410.79, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-42197e8cc5', 'REF-40079', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6982', 'Elena Solicitacao', 'concluido', 329.82, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-42197e8cc5', 'REF-81982', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-7015', 'Fábio Solicitacao', 'cancelado', 480.15, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-42197e8cc5', 'REF-97015', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4785', 'Gisele Solicitacao', 'pendente', 27.85, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-42197e8cc5', 'REF-51785', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9884', 'Hugo Solicitacao', 'ativo', 248.84, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-42197e8cc5', 'REF-23884', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3362', 'Ana Aprovacao', 'concluido', 323.62, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-42197e8cc5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1314', 'Bruno Aprovacao', 'concluido', 473.14, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-42197e8cc5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7408', 'Carla Aprovacao', 'ativo', 124.08, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-42197e8cc5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1837', 'Diego Aprovacao', 'pendente', 308.37, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-42197e8cc5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3392', 'Elena Aprovacao', 'ativo', 283.92, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-42197e8cc5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6027', 'Fábio Aprovacao', 'cancelado', 170.27, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-42197e8cc5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7594', 'Gisele Aprovacao', 'concluido', 265.94, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-42197e8cc5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3920', 'Hugo Aprovacao', 'ativo', 259.2, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-42197e8cc5');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4065', 'Ana Anexo', 'pendente', 20.65, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-42197e8cc5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6759', 'Bruno Anexo', 'cancelado', 277.59, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-42197e8cc5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6075', 'Carla Anexo', 'cancelado', 200.75, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-42197e8cc5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1499', 'Diego Anexo', 'cancelado', 14.99, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-42197e8cc5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-7550', 'Elena Anexo', 'concluido', 155.5, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-42197e8cc5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4389', 'Fábio Anexo', 'pendente', 323.89, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-42197e8cc5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5470', 'Gisele Anexo', 'concluido', 214.7, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-42197e8cc5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6888', 'Hugo Anexo', 'ativo', 248.88, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-42197e8cc5');
