-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d69535a0eb
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2114', 'Ana Colaborador', 'concluido', 351.14, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d69535a0eb', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2606', 'Bruno Colaborador', 'concluido', 496.06, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d69535a0eb', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9627', 'Carla Colaborador', 'cancelado', 386.27, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d69535a0eb', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1422', 'Diego Colaborador', 'concluido', 234.22, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d69535a0eb', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7106', 'Elena Colaborador', 'concluido', 101.06, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d69535a0eb', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3415', 'Fábio Colaborador', 'cancelado', 354.15, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d69535a0eb', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4956', 'Gisele Colaborador', 'ativo', 139.56, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d69535a0eb', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4820', 'Hugo Colaborador', 'ativo', 478.2, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d69535a0eb', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7749', 'Ana Solicitacao', 'pendente', 257.49, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-d69535a0eb', 'REF-74749', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2223', 'Bruno Solicitacao', 'cancelado', 482.23, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-d69535a0eb', 'REF-97223', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7371', 'Carla Solicitacao', 'cancelado', 293.71, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-d69535a0eb', 'REF-78371', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8206', 'Diego Solicitacao', 'concluido', 212.06, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-d69535a0eb', 'REF-70206', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3523', 'Elena Solicitacao', 'cancelado', 25.23, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-d69535a0eb', 'REF-01523', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2805', 'Fábio Solicitacao', 'pendente', 428.05, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-d69535a0eb', 'REF-41805', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8584', 'Gisele Solicitacao', 'ativo', 325.84, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-d69535a0eb', 'REF-31584', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1883', 'Hugo Solicitacao', 'cancelado', 348.83, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-d69535a0eb', 'REF-33883', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-4254', 'Ana Aprovacao', 'concluido', 62.54, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-d69535a0eb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6406', 'Bruno Aprovacao', 'concluido', 374.06, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-d69535a0eb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4300', 'Carla Aprovacao', 'ativo', 273.0, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-d69535a0eb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6079', 'Diego Aprovacao', 'cancelado', 400.79, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-d69535a0eb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5329', 'Elena Aprovacao', 'pendente', 123.29, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-d69535a0eb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3865', 'Fábio Aprovacao', 'pendente', 448.65, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-d69535a0eb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5504', 'Gisele Aprovacao', 'ativo', 425.04, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-d69535a0eb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-6623', 'Hugo Aprovacao', 'cancelado', 406.23, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-d69535a0eb');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-8785', 'Ana Anexo', 'pendente', 97.85, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-d69535a0eb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3165', 'Bruno Anexo', 'pendente', 251.65, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-d69535a0eb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-3597', 'Carla Anexo', 'pendente', 475.97, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-d69535a0eb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1658', 'Diego Anexo', 'concluido', 56.58, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-d69535a0eb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1127', 'Elena Anexo', 'cancelado', 321.27, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-d69535a0eb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-9018', 'Fábio Anexo', 'concluido', 500.18, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-d69535a0eb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3231', 'Gisele Anexo', 'cancelado', 312.31, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-d69535a0eb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1989', 'Hugo Anexo', 'pendente', 199.89, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-d69535a0eb');
