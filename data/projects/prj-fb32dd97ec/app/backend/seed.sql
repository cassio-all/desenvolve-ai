-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-fb32dd97ec
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9470', 'Ana Colaborador', 'concluido', 374.7, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-fb32dd97ec', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7311', 'Bruno Colaborador', 'cancelado', 453.11, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-fb32dd97ec', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1515', 'Carla Colaborador', 'cancelado', 415.15, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-fb32dd97ec', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5442', 'Diego Colaborador', 'concluido', 144.42, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-fb32dd97ec', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9227', 'Elena Colaborador', 'cancelado', 22.27, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-fb32dd97ec', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7109', 'Fábio Colaborador', 'pendente', 421.09, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-fb32dd97ec', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7213', 'Gisele Colaborador', 'pendente', 222.13, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-fb32dd97ec', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5498', 'Hugo Colaborador', 'concluido', 284.98, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-fb32dd97ec', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6359', 'Ana Solicitacao', 'cancelado', 373.59, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-fb32dd97ec', 'REF-36359', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1300', 'Bruno Solicitacao', 'ativo', 393.0, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-fb32dd97ec', 'REF-88300', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2167', 'Carla Solicitacao', 'cancelado', 431.67, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-fb32dd97ec', 'REF-92167', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3505', 'Diego Solicitacao', 'pendente', 155.05, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-fb32dd97ec', 'REF-64505', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6574', 'Elena Solicitacao', 'concluido', 125.74, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-fb32dd97ec', 'REF-61574', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-7541', 'Fábio Solicitacao', 'pendente', 295.41, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-fb32dd97ec', 'REF-78541', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4318', 'Gisele Solicitacao', 'concluido', 503.18, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-fb32dd97ec', 'REF-49318', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1515', 'Hugo Solicitacao', 'cancelado', 355.15, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-fb32dd97ec', 'REF-84515', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7443', 'Ana Aprovacao', 'cancelado', 124.43, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-fb32dd97ec');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6710', 'Bruno Aprovacao', 'concluido', 467.1, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-fb32dd97ec');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7093', 'Carla Aprovacao', 'pendente', 180.93, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-fb32dd97ec');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7658', 'Diego Aprovacao', 'concluido', 206.58, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-fb32dd97ec');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-7903', 'Elena Aprovacao', 'cancelado', 469.03, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-fb32dd97ec');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3111', 'Fábio Aprovacao', 'cancelado', 501.11, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-fb32dd97ec');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3570', 'Gisele Aprovacao', 'concluido', 165.7, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-fb32dd97ec');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5978', 'Hugo Aprovacao', 'concluido', 349.78, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-fb32dd97ec');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5989', 'Ana Anexo', 'pendente', 49.89, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-fb32dd97ec');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-9522', 'Bruno Anexo', 'concluido', 325.22, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-fb32dd97ec');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8820', 'Carla Anexo', 'ativo', 98.2, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-fb32dd97ec');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3300', 'Diego Anexo', 'ativo', 343.0, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-fb32dd97ec');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6073', 'Elena Anexo', 'pendente', 80.73, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-fb32dd97ec');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3473', 'Fábio Anexo', 'pendente', 84.73, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-fb32dd97ec');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5632', 'Gisele Anexo', 'ativo', 146.32, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-fb32dd97ec');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7380', 'Hugo Anexo', 'ativo', 333.8, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-fb32dd97ec');
