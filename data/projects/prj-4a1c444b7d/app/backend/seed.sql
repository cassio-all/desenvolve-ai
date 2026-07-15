-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4a1c444b7d
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4383', 'Ana Colaborador', 'cancelado', 73.83, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4a1c444b7d', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8207', 'Bruno Colaborador', 'cancelado', 112.07, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4a1c444b7d', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9204', 'Carla Colaborador', 'ativo', 232.04, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4a1c444b7d', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6894', 'Diego Colaborador', 'concluido', 208.94, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4a1c444b7d', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3123', 'Elena Colaborador', 'cancelado', 71.23, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4a1c444b7d', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5397', 'Fábio Colaborador', 'pendente', 103.97, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4a1c444b7d', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3163', 'Gisele Colaborador', 'cancelado', 231.63, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4a1c444b7d', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4588', 'Hugo Colaborador', 'ativo', 185.88, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4a1c444b7d', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2339', 'Ana Solicitacao', 'cancelado', 393.39, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-4a1c444b7d', 'REF-88339', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3302', 'Bruno Solicitacao', 'concluido', 263.02, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-4a1c444b7d', 'REF-75302', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1892', 'Carla Solicitacao', 'ativo', 458.92, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-4a1c444b7d', 'REF-94892', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3616', 'Diego Solicitacao', 'ativo', 356.16, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-4a1c444b7d', 'REF-84616', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7852', 'Elena Solicitacao', 'ativo', 398.52, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-4a1c444b7d', 'REF-38852', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5916', 'Fábio Solicitacao', 'ativo', 359.16, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-4a1c444b7d', 'REF-84916', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9527', 'Gisele Solicitacao', 'cancelado', 335.27, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-4a1c444b7d', 'REF-82527', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-3138', 'Hugo Solicitacao', 'concluido', 31.38, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-4a1c444b7d', 'REF-52138', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2698', 'Ana Aprovacao', 'concluido', 246.98, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-4a1c444b7d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1348', 'Bruno Aprovacao', 'ativo', 163.48, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-4a1c444b7d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6125', 'Carla Aprovacao', 'pendente', 61.25, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-4a1c444b7d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8935', 'Diego Aprovacao', 'cancelado', 109.35, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-4a1c444b7d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8267', 'Elena Aprovacao', 'cancelado', 452.67, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-4a1c444b7d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6564', 'Fábio Aprovacao', 'ativo', 165.64, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-4a1c444b7d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6677', 'Gisele Aprovacao', 'pendente', 196.77, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-4a1c444b7d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4685', 'Hugo Aprovacao', 'pendente', 26.85, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-4a1c444b7d');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9859', 'Ana Anexo', 'cancelado', 488.59, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-4a1c444b7d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-9860', 'Bruno Anexo', 'ativo', 88.6, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-4a1c444b7d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7522', 'Carla Anexo', 'concluido', 15.22, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-4a1c444b7d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7206', 'Diego Anexo', 'concluido', 342.06, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-4a1c444b7d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3011', 'Elena Anexo', 'cancelado', 470.11, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-4a1c444b7d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1558', 'Fábio Anexo', 'concluido', 465.58, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-4a1c444b7d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8859', 'Gisele Anexo', 'cancelado', 488.59, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-4a1c444b7d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3109', 'Hugo Anexo', 'pendente', 401.09, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-4a1c444b7d');
