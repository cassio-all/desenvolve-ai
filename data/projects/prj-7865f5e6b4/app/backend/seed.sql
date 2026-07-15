-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7865f5e6b4
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9366', 'Ana Colaborador', 'concluido', 53.66, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7865f5e6b4', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1854', 'Bruno Colaborador', 'concluido', 348.54, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7865f5e6b4', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3601', 'Carla Colaborador', 'pendente', 36.01, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7865f5e6b4', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4856', 'Diego Colaborador', 'ativo', 308.56, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7865f5e6b4', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6672', 'Elena Colaborador', 'ativo', 236.72, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7865f5e6b4', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6384', 'Fábio Colaborador', 'ativo', 283.84, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7865f5e6b4', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4035', 'Gisele Colaborador', 'cancelado', 460.35, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7865f5e6b4', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3679', 'Hugo Colaborador', 'cancelado', 176.79, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7865f5e6b4', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2922', 'Ana Solicitacao', 'concluido', 499.22, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-7865f5e6b4', 'REF-98922', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4853', 'Bruno Solicitacao', 'pendente', 388.53, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-7865f5e6b4', 'REF-87853', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7492', 'Carla Solicitacao', 'ativo', 214.92, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-7865f5e6b4', 'REF-20492', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2792', 'Diego Solicitacao', 'ativo', 327.92, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-7865f5e6b4', 'REF-81792', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1052', 'Elena Solicitacao', 'ativo', 270.52, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-7865f5e6b4', 'REF-26052', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6616', 'Fábio Solicitacao', 'ativo', 216.16, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-7865f5e6b4', 'REF-70616', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4041', 'Gisele Solicitacao', 'pendente', 180.41, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-7865f5e6b4', 'REF-67041', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2727', 'Hugo Solicitacao', 'cancelado', 267.27, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-7865f5e6b4', 'REF-75727', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9693', 'Ana Aprovacao', 'pendente', 396.93, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-7865f5e6b4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3417', 'Bruno Aprovacao', 'pendente', 94.17, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-7865f5e6b4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4576', 'Carla Aprovacao', 'ativo', 215.76, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-7865f5e6b4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2718', 'Diego Aprovacao', 'concluido', 357.18, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-7865f5e6b4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-1151', 'Elena Aprovacao', 'cancelado', 41.51, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-7865f5e6b4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9956', 'Fábio Aprovacao', 'ativo', 279.56, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-7865f5e6b4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6115', 'Gisele Aprovacao', 'cancelado', 331.15, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-7865f5e6b4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8913', 'Hugo Aprovacao', 'pendente', 109.13, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-7865f5e6b4');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2239', 'Ana Anexo', 'cancelado', 162.39, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-7865f5e6b4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6912', 'Bruno Anexo', 'ativo', 319.12, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-7865f5e6b4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4618', 'Carla Anexo', 'concluido', 476.18, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-7865f5e6b4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6042', 'Diego Anexo', 'concluido', 70.42, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-7865f5e6b4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5346', 'Elena Anexo', 'concluido', 283.46, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-7865f5e6b4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5327', 'Fábio Anexo', 'cancelado', 473.27, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-7865f5e6b4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7804', 'Gisele Anexo', 'ativo', 18.04, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-7865f5e6b4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5674', 'Hugo Anexo', 'concluido', 466.74, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-7865f5e6b4');
