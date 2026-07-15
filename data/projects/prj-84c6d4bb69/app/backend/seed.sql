-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-84c6d4bb69
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9473', 'Ana Colaborador', 'pendente', 464.73, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-84c6d4bb69', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3426', 'Bruno Colaborador', 'concluido', 144.26, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-84c6d4bb69', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8606', 'Carla Colaborador', 'concluido', 206.06, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-84c6d4bb69', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8460', 'Diego Colaborador', 'ativo', 174.6, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-84c6d4bb69', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6323', 'Elena Colaborador', 'cancelado', 293.23, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-84c6d4bb69', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7739', 'Fábio Colaborador', 'cancelado', 217.39, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-84c6d4bb69', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1706', 'Gisele Colaborador', 'concluido', 227.06, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-84c6d4bb69', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6046', 'Hugo Colaborador', 'concluido', 50.46, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-84c6d4bb69', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5920', 'Ana Solicitacao', 'ativo', 239.2, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-84c6d4bb69', 'REF-22920', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5551', 'Bruno Solicitacao', 'cancelado', 425.51, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-84c6d4bb69', 'REF-91551', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2049', 'Carla Solicitacao', 'pendente', 110.49, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-84c6d4bb69', 'REF-60049', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1853', 'Diego Solicitacao', 'pendente', 188.53, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-84c6d4bb69', 'REF-17853', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-5211', 'Elena Solicitacao', 'cancelado', 462.11, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-84c6d4bb69', 'REF-45211', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-3678', 'Fábio Solicitacao', 'concluido', 276.78, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-84c6d4bb69', 'REF-76678', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9016', 'Gisele Solicitacao', 'ativo', 170.16, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-84c6d4bb69', 'REF-16016', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4702', 'Hugo Solicitacao', 'concluido', 207.02, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-84c6d4bb69', 'REF-69702', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3937', 'Ana Aprovacao', 'pendente', 469.37, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-84c6d4bb69');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2297', 'Bruno Aprovacao', 'pendente', 492.97, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-84c6d4bb69');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2125', 'Carla Aprovacao', 'pendente', 71.25, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-84c6d4bb69');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1136', 'Diego Aprovacao', 'ativo', 461.36, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-84c6d4bb69');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8438', 'Elena Aprovacao', 'concluido', 84.38, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-84c6d4bb69');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2609', 'Fábio Aprovacao', 'pendente', 376.09, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-84c6d4bb69');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8439', 'Gisele Aprovacao', 'cancelado', 374.39, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-84c6d4bb69');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4480', 'Hugo Aprovacao', 'ativo', 74.8, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-84c6d4bb69');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6012', 'Ana Anexo', 'ativo', 40.12, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-84c6d4bb69');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-9483', 'Bruno Anexo', 'cancelado', 44.83, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-84c6d4bb69');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-2033', 'Carla Anexo', 'pendente', 260.33, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-84c6d4bb69');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6900', 'Diego Anexo', 'ativo', 129.0, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-84c6d4bb69');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9322', 'Elena Anexo', 'concluido', 243.22, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-84c6d4bb69');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5669', 'Fábio Anexo', 'pendente', 326.69, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-84c6d4bb69');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-9764', 'Gisele Anexo', 'ativo', 137.64, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-84c6d4bb69');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8132', 'Hugo Anexo', 'ativo', 241.32, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-84c6d4bb69');
