-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c0e4afc2b2
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2064', 'Ana Colaborador', 'ativo', 410.64, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c0e4afc2b2', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3468', 'Bruno Colaborador', 'ativo', 174.68, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c0e4afc2b2', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1361', 'Carla Colaborador', 'pendente', 13.61, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c0e4afc2b2', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6689', 'Diego Colaborador', 'pendente', 236.89, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c0e4afc2b2', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2482', 'Elena Colaborador', 'concluido', 104.82, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c0e4afc2b2', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3072', 'Fábio Colaborador', 'ativo', 20.72, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c0e4afc2b2', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2327', 'Gisele Colaborador', 'cancelado', 103.27, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c0e4afc2b2', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6404', 'Hugo Colaborador', 'ativo', 124.04, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c0e4afc2b2', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1413', 'Ana Solicitacao', 'pendente', 54.13, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-c0e4afc2b2', 'REF-54413', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7253', 'Bruno Solicitacao', 'pendente', 372.53, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-c0e4afc2b2', 'REF-86253', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-9360', 'Carla Solicitacao', 'ativo', 53.6, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-c0e4afc2b2', 'REF-54360', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6807', 'Diego Solicitacao', 'cancelado', 288.07, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-c0e4afc2b2', 'REF-27807', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2055', 'Elena Solicitacao', 'cancelado', 160.55, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-c0e4afc2b2', 'REF-15055', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-8885', 'Fábio Solicitacao', 'pendente', 318.85, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-c0e4afc2b2', 'REF-80885', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1630', 'Gisele Solicitacao', 'concluido', 66.3, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-c0e4afc2b2', 'REF-55630', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5779', 'Hugo Solicitacao', 'cancelado', 357.79, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-c0e4afc2b2', 'REF-34779', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9273', 'Ana Aprovacao', 'pendente', 112.73, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-c0e4afc2b2');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1454', 'Bruno Aprovacao', 'concluido', 164.54, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-c0e4afc2b2');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1038', 'Carla Aprovacao', 'concluido', 460.38, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-c0e4afc2b2');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9226', 'Diego Aprovacao', 'concluido', 212.26, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-c0e4afc2b2');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-1790', 'Elena Aprovacao', 'concluido', 157.9, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-c0e4afc2b2');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6021', 'Fábio Aprovacao', 'pendente', 200.21, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-c0e4afc2b2');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6227', 'Gisele Aprovacao', 'cancelado', 252.27, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-c0e4afc2b2');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7188', 'Hugo Aprovacao', 'ativo', 301.88, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-c0e4afc2b2');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-8368', 'Ana Anexo', 'ativo', 213.68, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-c0e4afc2b2');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1546', 'Bruno Anexo', 'concluido', 385.46, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-c0e4afc2b2');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4193', 'Carla Anexo', 'pendente', 301.93, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-c0e4afc2b2');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7447', 'Diego Anexo', 'cancelado', 274.47, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-c0e4afc2b2');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1212', 'Elena Anexo', 'ativo', 152.12, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-c0e4afc2b2');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6320', 'Fábio Anexo', 'ativo', 203.2, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-c0e4afc2b2');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2846', 'Gisele Anexo', 'concluido', 328.46, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-c0e4afc2b2');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6342', 'Hugo Anexo', 'concluido', 173.42, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-c0e4afc2b2');
