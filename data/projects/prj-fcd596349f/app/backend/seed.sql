-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-fcd596349f
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3206', 'Ana Colaborador', 'concluido', 12.06, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-fcd596349f', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2283', 'Bruno Colaborador', 'cancelado', 192.83, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-fcd596349f', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4165', 'Carla Colaborador', 'pendente', 491.65, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-fcd596349f', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2412', 'Diego Colaborador', 'ativo', 254.12, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-fcd596349f', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5907', 'Elena Colaborador', 'cancelado', 109.07, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-fcd596349f', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4447', 'Fábio Colaborador', 'cancelado', 414.47, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-fcd596349f', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4060', 'Gisele Colaborador', 'ativo', 210.6, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-fcd596349f', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2325', 'Hugo Colaborador', 'pendente', 393.25, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-fcd596349f', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1859', 'Ana Solicitacao', 'cancelado', 28.59, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-fcd596349f', 'REF-51859', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1133', 'Bruno Solicitacao', 'pendente', 391.33, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-fcd596349f', 'REF-88133', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8007', 'Carla Solicitacao', 'cancelado', 290.07, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-fcd596349f', 'REF-78007', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1364', 'Diego Solicitacao', 'ativo', 163.64, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-fcd596349f', 'REF-15364', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7640', 'Elena Solicitacao', 'ativo', 156.4, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-fcd596349f', 'REF-64640', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5464', 'Fábio Solicitacao', 'ativo', 274.64, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-fcd596349f', 'REF-76464', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4724', 'Gisele Solicitacao', 'ativo', 337.24, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-fcd596349f', 'REF-32724', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8334', 'Hugo Solicitacao', 'concluido', 453.34, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-fcd596349f', 'REF-44334', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8694', 'Ana Aprovacao', 'concluido', 16.94, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-fcd596349f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7292', 'Bruno Aprovacao', 'ativo', 132.92, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-fcd596349f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-8108', 'Carla Aprovacao', 'ativo', 241.08, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-fcd596349f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1051', 'Diego Aprovacao', 'cancelado', 300.51, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-fcd596349f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6188', 'Elena Aprovacao', 'ativo', 491.88, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-fcd596349f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7610', 'Fábio Aprovacao', 'concluido', 166.1, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-fcd596349f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8704', 'Gisele Aprovacao', 'ativo', 387.04, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-fcd596349f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7671', 'Hugo Aprovacao', 'cancelado', 46.71, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-fcd596349f');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-8146', 'Ana Anexo', 'concluido', 261.46, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-fcd596349f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8038', 'Bruno Anexo', 'concluido', 70.38, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-fcd596349f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6792', 'Carla Anexo', 'ativo', 247.92, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-fcd596349f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4438', 'Diego Anexo', 'concluido', 344.38, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-fcd596349f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3863', 'Elena Anexo', 'cancelado', 48.63, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-fcd596349f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5605', 'Fábio Anexo', 'pendente', 166.05, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-fcd596349f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-9309', 'Gisele Anexo', 'pendente', 423.09, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-fcd596349f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5572', 'Hugo Anexo', 'ativo', 445.72, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-fcd596349f');
