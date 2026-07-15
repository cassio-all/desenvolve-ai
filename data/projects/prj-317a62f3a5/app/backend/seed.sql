-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-317a62f3a5
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6243', 'Ana Colaborador', 'cancelado', 172.43, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-317a62f3a5', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1738', 'Bruno Colaborador', 'concluido', 257.38, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-317a62f3a5', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4782', 'Carla Colaborador', 'concluido', 167.82, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-317a62f3a5', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5861', 'Diego Colaborador', 'pendente', 288.61, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-317a62f3a5', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5997', 'Elena Colaborador', 'pendente', 29.97, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-317a62f3a5', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5686', 'Fábio Colaborador', 'concluido', 146.86, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-317a62f3a5', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8408', 'Gisele Colaborador', 'ativo', 244.08, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-317a62f3a5', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8890', 'Hugo Colaborador', 'concluido', 198.9, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-317a62f3a5', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9273', 'Ana Solicitacao', 'pendente', 152.73, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-317a62f3a5', 'REF-64273', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4082', 'Bruno Solicitacao', 'concluido', 270.82, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-317a62f3a5', 'REF-76082', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2685', 'Carla Solicitacao', 'pendente', 86.85, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-317a62f3a5', 'REF-57685', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8304', 'Diego Solicitacao', 'ativo', 483.04, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-317a62f3a5', 'REF-47304', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3365', 'Elena Solicitacao', 'pendente', 33.65, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-317a62f3a5', 'REF-02365', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2967', 'Fábio Solicitacao', 'cancelado', 329.67, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-317a62f3a5', 'REF-81967', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1936', 'Gisele Solicitacao', 'ativo', 189.36, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-317a62f3a5', 'REF-67936', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9344', 'Hugo Solicitacao', 'ativo', 453.44, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-317a62f3a5', 'REF-94344', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7547', 'Ana Aprovacao', 'cancelado', 305.47, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-317a62f3a5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6719', 'Bruno Aprovacao', 'cancelado', 77.19, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-317a62f3a5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7965', 'Carla Aprovacao', 'pendente', 469.65, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-317a62f3a5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7453', 'Diego Aprovacao', 'pendente', 274.53, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-317a62f3a5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9603', 'Elena Aprovacao', 'cancelado', 316.03, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-317a62f3a5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7992', 'Fábio Aprovacao', 'ativo', 359.92, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-317a62f3a5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-2709', 'Gisele Aprovacao', 'pendente', 417.09, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-317a62f3a5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9399', 'Hugo Aprovacao', 'cancelado', 463.99, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-317a62f3a5');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5416', 'Ana Anexo', 'ativo', 174.16, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-317a62f3a5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4622', 'Bruno Anexo', 'concluido', 206.22, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-317a62f3a5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8042', 'Carla Anexo', 'concluido', 340.42, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-317a62f3a5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5753', 'Diego Anexo', 'pendente', 287.53, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-317a62f3a5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6948', 'Elena Anexo', 'ativo', 259.48, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-317a62f3a5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3096', 'Fábio Anexo', 'ativo', 390.96, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-317a62f3a5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6812', 'Gisele Anexo', 'ativo', 508.12, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-317a62f3a5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7445', 'Hugo Anexo', 'pendente', 464.45, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-317a62f3a5');
