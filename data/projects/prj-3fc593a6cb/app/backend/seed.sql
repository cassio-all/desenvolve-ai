-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3fc593a6cb
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7404', 'Ana Colaborador', 'ativo', 394.04, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3fc593a6cb', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5781', 'Bruno Colaborador', 'pendente', 167.81, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3fc593a6cb', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1039', 'Carla Colaborador', 'cancelado', 280.39, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3fc593a6cb', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4679', 'Diego Colaborador', 'cancelado', 236.79, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3fc593a6cb', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2451', 'Elena Colaborador', 'cancelado', 424.51, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3fc593a6cb', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1860', 'Fábio Colaborador', 'ativo', 98.6, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3fc593a6cb', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2774', 'Gisele Colaborador', 'concluido', 247.74, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3fc593a6cb', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3500', 'Hugo Colaborador', 'ativo', 275.0, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3fc593a6cb', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7509', 'Ana Solicitacao', 'pendente', 415.09, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-3fc593a6cb', 'REF-90509', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2628', 'Bruno Solicitacao', 'ativo', 96.28, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-3fc593a6cb', 'REF-08628', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7180', 'Carla Solicitacao', 'ativo', 371.8, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-3fc593a6cb', 'REF-86180', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3216', 'Diego Solicitacao', 'ativo', 252.16, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-3fc593a6cb', 'REF-24216', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-8166', 'Elena Solicitacao', 'concluido', 41.66, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-3fc593a6cb', 'REF-03166', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-8472', 'Fábio Solicitacao', 'ativo', 184.72, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-3fc593a6cb', 'REF-17472', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2974', 'Gisele Solicitacao', 'concluido', 259.74, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-3fc593a6cb', 'REF-74974', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-6928', 'Hugo Solicitacao', 'ativo', 69.28, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-3fc593a6cb', 'REF-05928', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1325', 'Ana Aprovacao', 'pendente', 183.25, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-3fc593a6cb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9124', 'Bruno Aprovacao', 'ativo', 321.24, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-3fc593a6cb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9282', 'Carla Aprovacao', 'concluido', 72.82, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-3fc593a6cb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3584', 'Diego Aprovacao', 'ativo', 95.84, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-3fc593a6cb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9644', 'Elena Aprovacao', 'ativo', 76.44, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-3fc593a6cb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2840', 'Fábio Aprovacao', 'ativo', 168.4, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-3fc593a6cb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3455', 'Gisele Aprovacao', 'cancelado', 44.55, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-3fc593a6cb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8955', 'Hugo Aprovacao', 'cancelado', 439.55, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-3fc593a6cb');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2471', 'Ana Anexo', 'cancelado', 284.71, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-3fc593a6cb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3887', 'Bruno Anexo', 'cancelado', 198.87, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-3fc593a6cb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4755', 'Carla Anexo', 'cancelado', 277.55, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-3fc593a6cb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4015', 'Diego Anexo', 'cancelado', 260.15, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-3fc593a6cb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9955', 'Elena Anexo', 'cancelado', 199.55, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-3fc593a6cb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3032', 'Fábio Anexo', 'ativo', 130.32, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-3fc593a6cb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6393', 'Gisele Anexo', 'pendente', 143.93, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-3fc593a6cb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5941', 'Hugo Anexo', 'pendente', 279.41, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-3fc593a6cb');
