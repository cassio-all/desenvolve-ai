-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-257a4523bf
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4437', 'Ana Colaborador', 'pendente', 444.37, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-257a4523bf', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7542', 'Bruno Colaborador', 'concluido', 245.42, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-257a4523bf', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9082', 'Carla Colaborador', 'concluido', 350.82, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-257a4523bf', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3433', 'Diego Colaborador', 'pendente', 24.33, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-257a4523bf', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6485', 'Elena Colaborador', 'pendente', 484.85, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-257a4523bf', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2070', 'Fábio Colaborador', 'concluido', 350.7, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-257a4523bf', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6043', 'Gisele Colaborador', 'cancelado', 60.43, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-257a4523bf', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3565', 'Hugo Colaborador', 'pendente', 155.65, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-257a4523bf', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-8686', 'Ana Solicitacao', 'concluido', 56.86, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-257a4523bf', 'REF-54686', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5458', 'Bruno Solicitacao', 'concluido', 324.58, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-257a4523bf', 'REF-81458', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2412', 'Carla Solicitacao', 'ativo', 234.12, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-257a4523bf', 'REF-72412', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4551', 'Diego Solicitacao', 'cancelado', 75.51, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-257a4523bf', 'REF-56551', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2884', 'Elena Solicitacao', 'ativo', 58.84, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-257a4523bf', 'REF-54884', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9610', 'Fábio Solicitacao', 'concluido', 46.1, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-257a4523bf', 'REF-53610', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6919', 'Gisele Solicitacao', 'cancelado', 169.19, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-257a4523bf', 'REF-65919', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4553', 'Hugo Solicitacao', 'pendente', 135.53, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-257a4523bf', 'REF-12553', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-4048', 'Ana Aprovacao', 'ativo', 350.48, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-257a4523bf');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8537', 'Bruno Aprovacao', 'pendente', 355.37, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-257a4523bf');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2033', 'Carla Aprovacao', 'pendente', 230.33, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-257a4523bf');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9947', 'Diego Aprovacao', 'cancelado', 49.47, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-257a4523bf');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6492', 'Elena Aprovacao', 'ativo', 404.92, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-257a4523bf');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3769', 'Fábio Aprovacao', 'pendente', 247.69, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-257a4523bf');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8988', 'Gisele Aprovacao', 'ativo', 449.88, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-257a4523bf');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3722', 'Hugo Aprovacao', 'concluido', 337.22, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-257a4523bf');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9049', 'Ana Anexo', 'pendente', 80.49, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-257a4523bf');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8000', 'Bruno Anexo', 'ativo', 20.0, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-257a4523bf');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5256', 'Carla Anexo', 'ativo', 342.56, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-257a4523bf');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-9600', 'Diego Anexo', 'ativo', 336.0, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-257a4523bf');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9896', 'Elena Anexo', 'ativo', 288.96, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-257a4523bf');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6180', 'Fábio Anexo', 'ativo', 481.8, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-257a4523bf');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2198', 'Gisele Anexo', 'concluido', 421.98, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-257a4523bf');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5553', 'Hugo Anexo', 'pendente', 195.53, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-257a4523bf');
