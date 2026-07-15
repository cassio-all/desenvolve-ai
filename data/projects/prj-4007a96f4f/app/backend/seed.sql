-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4007a96f4f
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8973', 'Ana Colaborador', 'pendente', 209.73, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4007a96f4f', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2621', 'Bruno Colaborador', 'pendente', 376.21, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4007a96f4f', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7096', 'Carla Colaborador', 'ativo', 460.96, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4007a96f4f', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9829', 'Diego Colaborador', 'pendente', 478.29, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4007a96f4f', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8216', 'Elena Colaborador', 'ativo', 472.16, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4007a96f4f', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3104', 'Fábio Colaborador', 'ativo', 31.04, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4007a96f4f', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1767', 'Gisele Colaborador', 'cancelado', 97.67, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4007a96f4f', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7196', 'Hugo Colaborador', 'ativo', 261.96, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4007a96f4f', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4241', 'Ana Solicitacao', 'pendente', 262.41, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-4007a96f4f', 'REF-75241', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2084', 'Bruno Solicitacao', 'ativo', 370.84, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-4007a96f4f', 'REF-36084', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2352', 'Carla Solicitacao', 'ativo', 413.52, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-4007a96f4f', 'REF-40352', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1600', 'Diego Solicitacao', 'ativo', 166.0, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-4007a96f4f', 'REF-15600', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2086', 'Elena Solicitacao', 'concluido', 480.86, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-4007a96f4f', 'REF-47086', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-7699', 'Fábio Solicitacao', 'cancelado', 216.99, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-4007a96f4f', 'REF-20699', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6637', 'Gisele Solicitacao', 'pendente', 186.37, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-4007a96f4f', 'REF-17637', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2206', 'Hugo Solicitacao', 'concluido', 502.06, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-4007a96f4f', 'REF-99206', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2069', 'Ana Aprovacao', 'pendente', 40.69, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-4007a96f4f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1741', 'Bruno Aprovacao', 'pendente', 177.41, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-4007a96f4f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7336', 'Carla Aprovacao', 'ativo', 253.36, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-4007a96f4f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8663', 'Diego Aprovacao', 'cancelado', 86.63, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-4007a96f4f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6131', 'Elena Aprovacao', 'cancelado', 51.31, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-4007a96f4f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-5161', 'Fábio Aprovacao', 'pendente', 21.61, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-4007a96f4f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7248', 'Gisele Aprovacao', 'ativo', 432.48, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-4007a96f4f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4571', 'Hugo Aprovacao', 'cancelado', 205.71, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-4007a96f4f');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5675', 'Ana Anexo', 'cancelado', 56.75, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-4007a96f4f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1607', 'Bruno Anexo', 'cancelado', 446.07, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-4007a96f4f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-9865', 'Carla Anexo', 'pendente', 158.65, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-4007a96f4f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8269', 'Diego Anexo', 'pendente', 52.69, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-4007a96f4f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2193', 'Elena Anexo', 'pendente', 201.93, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-4007a96f4f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4968', 'Fábio Anexo', 'ativo', 499.68, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-4007a96f4f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7930', 'Gisele Anexo', 'concluido', 219.3, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-4007a96f4f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1345', 'Hugo Anexo', 'pendente', 43.45, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-4007a96f4f');
