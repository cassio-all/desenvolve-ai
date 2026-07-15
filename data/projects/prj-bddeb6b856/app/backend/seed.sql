-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-bddeb6b856
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9376', 'Ana Colaborador', 'ativo', 223.76, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-bddeb6b856', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5645', 'Bruno Colaborador', 'pendente', 206.45, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-bddeb6b856', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1960', 'Carla Colaborador', 'ativo', 79.6, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-bddeb6b856', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3373', 'Diego Colaborador', 'pendente', 473.73, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-bddeb6b856', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1965', 'Elena Colaborador', 'pendente', 89.65, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-bddeb6b856', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4333', 'Fábio Colaborador', 'pendente', 263.33, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-bddeb6b856', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3677', 'Gisele Colaborador', 'pendente', 486.77, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-bddeb6b856', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8467', 'Hugo Colaborador', 'cancelado', 154.67, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-bddeb6b856', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9374', 'Ana Solicitacao', 'concluido', 93.74, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-bddeb6b856', 'REF-58374', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6579', 'Bruno Solicitacao', 'cancelado', 65.79, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-bddeb6b856', 'REF-05579', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5320', 'Carla Solicitacao', 'ativo', 413.2, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-bddeb6b856', 'REF-90320', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3288', 'Diego Solicitacao', 'ativo', 272.88, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-bddeb6b856', 'REF-26288', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-8007', 'Elena Solicitacao', 'cancelado', 160.07, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-bddeb6b856', 'REF-65007', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2873', 'Fábio Solicitacao', 'pendente', 298.73, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-bddeb6b856', 'REF-78873', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2786', 'Gisele Solicitacao', 'concluido', 217.86, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-bddeb6b856', 'REF-20786', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7908', 'Hugo Solicitacao', 'ativo', 479.08, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-bddeb6b856', 'REF-96908', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1823', 'Ana Aprovacao', 'cancelado', 168.23, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-bddeb6b856');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7993', 'Bruno Aprovacao', 'pendente', 29.93, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-bddeb6b856');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6533', 'Carla Aprovacao', 'pendente', 405.33, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-bddeb6b856');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5919', 'Diego Aprovacao', 'cancelado', 189.19, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-bddeb6b856');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8087', 'Elena Aprovacao', 'cancelado', 160.87, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-bddeb6b856');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8447', 'Fábio Aprovacao', 'cancelado', 184.47, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-bddeb6b856');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6738', 'Gisele Aprovacao', 'concluido', 27.38, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-bddeb6b856');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8820', 'Hugo Aprovacao', 'ativo', 258.2, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-bddeb6b856');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5120', 'Ana Anexo', 'ativo', 381.2, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-bddeb6b856');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5957', 'Bruno Anexo', 'pendente', 199.57, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-bddeb6b856');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1926', 'Carla Anexo', 'concluido', 289.26, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-bddeb6b856');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7534', 'Diego Anexo', 'concluido', 395.34, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-bddeb6b856');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9217', 'Elena Anexo', 'pendente', 292.17, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-bddeb6b856');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-8653', 'Fábio Anexo', 'pendente', 296.53, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-bddeb6b856');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3424', 'Gisele Anexo', 'ativo', 144.24, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-bddeb6b856');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6826', 'Hugo Anexo', 'concluido', 428.26, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-bddeb6b856');
