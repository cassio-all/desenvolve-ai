-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-92bc593afa
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2232', 'Ana Colaborador', 'ativo', 262.32, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-92bc593afa', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3627', 'Bruno Colaborador', 'cancelado', 26.27, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-92bc593afa', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8801', 'Carla Colaborador', 'pendente', 218.01, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-92bc593afa', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4547', 'Diego Colaborador', 'cancelado', 105.47, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-92bc593afa', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7632', 'Elena Colaborador', 'ativo', 486.32, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-92bc593afa', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8684', 'Fábio Colaborador', 'ativo', 56.84, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-92bc593afa', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7211', 'Gisele Colaborador', 'cancelado', 382.11, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-92bc593afa', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5326', 'Hugo Colaborador', 'concluido', 353.26, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-92bc593afa', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3545', 'Ana Solicitacao', 'pendente', 345.45, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-92bc593afa', 'REF-33545', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1899', 'Bruno Solicitacao', 'cancelado', 118.99, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-92bc593afa', 'REF-10899', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3594', 'Carla Solicitacao', 'concluido', 485.94, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-92bc593afa', 'REF-47594', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9975', 'Diego Solicitacao', 'cancelado', 309.75, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-92bc593afa', 'REF-79975', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2811', 'Elena Solicitacao', 'cancelado', 418.11, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-92bc593afa', 'REF-90811', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9348', 'Fábio Solicitacao', 'ativo', 393.48, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-92bc593afa', 'REF-88348', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6529', 'Gisele Solicitacao', 'pendente', 225.29, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-92bc593afa', 'REF-71529', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7808', 'Hugo Solicitacao', 'ativo', 258.08, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-92bc593afa', 'REF-24808', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1759', 'Ana Aprovacao', 'cancelado', 177.59, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-92bc593afa');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8697', 'Bruno Aprovacao', 'pendente', 366.97, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-92bc593afa');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2491', 'Carla Aprovacao', 'cancelado', 194.91, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-92bc593afa');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7028', 'Diego Aprovacao', 'ativo', 210.28, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-92bc593afa');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6277', 'Elena Aprovacao', 'pendente', 272.77, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-92bc593afa');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7060', 'Fábio Aprovacao', 'ativo', 180.6, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-92bc593afa');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7363', 'Gisele Aprovacao', 'cancelado', 73.63, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-92bc593afa');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4136', 'Hugo Aprovacao', 'ativo', 31.36, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-92bc593afa');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6065', 'Ana Anexo', 'pendente', 230.65, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-92bc593afa');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2841', 'Bruno Anexo', 'pendente', 258.41, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-92bc593afa');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-3776', 'Carla Anexo', 'ativo', 277.76, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-92bc593afa');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2892', 'Diego Anexo', 'ativo', 448.92, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-92bc593afa');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2481', 'Elena Anexo', 'pendente', 354.81, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-92bc593afa');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2471', 'Fábio Anexo', 'cancelado', 144.71, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-92bc593afa');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6916', 'Gisele Anexo', 'ativo', 89.16, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-92bc593afa');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8742', 'Hugo Anexo', 'concluido', 317.42, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-92bc593afa');
