-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e56cc14a99
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2848', 'Ana Colaborador', 'ativo', 248.48, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e56cc14a99', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5342', 'Bruno Colaborador', 'concluido', 133.42, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e56cc14a99', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4356', 'Carla Colaborador', 'ativo', 223.56, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e56cc14a99', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5309', 'Diego Colaborador', 'pendente', 373.09, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e56cc14a99', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1366', 'Elena Colaborador', 'concluido', 203.66, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e56cc14a99', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1233', 'Fábio Colaborador', 'pendente', 152.33, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e56cc14a99', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5976', 'Gisele Colaborador', 'ativo', 359.76, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e56cc14a99', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5017', 'Hugo Colaborador', 'pendente', 20.17, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e56cc14a99', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3527', 'Ana Solicitacao', 'cancelado', 25.27, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-e56cc14a99', 'REF-01527', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-9838', 'Bruno Solicitacao', 'concluido', 148.38, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-e56cc14a99', 'REF-63838', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-9573', 'Carla Solicitacao', 'pendente', 275.73, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-e56cc14a99', 'REF-76573', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3858', 'Diego Solicitacao', 'concluido', 148.58, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-e56cc14a99', 'REF-63858', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3523', 'Elena Solicitacao', 'cancelado', 245.23, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-e56cc14a99', 'REF-73523', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-3401', 'Fábio Solicitacao', 'pendente', 84.01, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-e56cc14a99', 'REF-07401', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9168', 'Gisele Solicitacao', 'ativo', 181.68, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-e56cc14a99', 'REF-67168', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2446', 'Hugo Solicitacao', 'concluido', 164.46, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-e56cc14a99', 'REF-15446', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8657', 'Ana Aprovacao', 'pendente', 166.57, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-e56cc14a99');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8848', 'Bruno Aprovacao', 'ativo', 328.48, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-e56cc14a99');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5038', 'Carla Aprovacao', 'concluido', 100.38, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-e56cc14a99');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8625', 'Diego Aprovacao', 'pendente', 226.25, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-e56cc14a99');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9594', 'Elena Aprovacao', 'concluido', 65.94, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-e56cc14a99');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3595', 'Fábio Aprovacao', 'cancelado', 505.95, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-e56cc14a99');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3969', 'Gisele Aprovacao', 'pendente', 129.69, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-e56cc14a99');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3638', 'Hugo Aprovacao', 'concluido', 226.38, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-e56cc14a99');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6608', 'Ana Anexo', 'ativo', 486.08, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-e56cc14a99');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2568', 'Bruno Anexo', 'ativo', 345.68, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-e56cc14a99');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4943', 'Carla Anexo', 'cancelado', 79.43, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-e56cc14a99');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-9869', 'Diego Anexo', 'pendente', 98.69, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-e56cc14a99');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8531', 'Elena Anexo', 'cancelado', 265.31, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-e56cc14a99');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1261', 'Fábio Anexo', 'pendente', 282.61, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-e56cc14a99');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6933', 'Gisele Anexo', 'pendente', 449.33, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-e56cc14a99');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2640', 'Hugo Anexo', 'ativo', 426.4, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-e56cc14a99');
