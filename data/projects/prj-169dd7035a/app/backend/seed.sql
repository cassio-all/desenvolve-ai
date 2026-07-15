-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-169dd7035a
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1957', 'Ana Colaborador', 'pendente', 309.57, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-169dd7035a', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5291', 'Bruno Colaborador', 'cancelado', 312.91, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-169dd7035a', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9642', 'Carla Colaborador', 'concluido', 26.42, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-169dd7035a', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1657', 'Diego Colaborador', 'pendente', 266.57, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-169dd7035a', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9409', 'Elena Colaborador', 'pendente', 244.09, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-169dd7035a', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6291', 'Fábio Colaborador', 'cancelado', 142.91, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-169dd7035a', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5110', 'Gisele Colaborador', 'concluido', 61.1, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-169dd7035a', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7534', 'Hugo Colaborador', 'concluido', 225.34, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-169dd7035a', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4808', 'Ana Solicitacao', 'ativo', 348.08, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-169dd7035a', 'REF-83808', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7365', 'Bruno Solicitacao', 'pendente', 223.65, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-169dd7035a', 'REF-21365', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8397', 'Carla Solicitacao', 'pendente', 303.97, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-169dd7035a', 'REF-29397', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4900', 'Diego Solicitacao', 'ativo', 349.0, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-169dd7035a', 'REF-83900', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-5293', 'Elena Solicitacao', 'pendente', 322.93, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-169dd7035a', 'REF-81293', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5043', 'Fábio Solicitacao', 'cancelado', 420.43, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-169dd7035a', 'REF-91043', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9934', 'Gisele Solicitacao', 'concluido', 459.34, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-169dd7035a', 'REF-94934', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4348', 'Hugo Solicitacao', 'ativo', 353.48, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-169dd7035a', 'REF-84348', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-4030', 'Ana Aprovacao', 'concluido', 20.3, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-169dd7035a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2671', 'Bruno Aprovacao', 'cancelado', 446.71, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-169dd7035a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2515', 'Carla Aprovacao', 'cancelado', 45.15, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-169dd7035a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2381', 'Diego Aprovacao', 'pendente', 263.81, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-169dd7035a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2387', 'Elena Aprovacao', 'cancelado', 163.87, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-169dd7035a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-4903', 'Fábio Aprovacao', 'cancelado', 249.03, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-169dd7035a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8754', 'Gisele Aprovacao', 'concluido', 157.54, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-169dd7035a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8814', 'Hugo Aprovacao', 'concluido', 238.14, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-169dd7035a');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4438', 'Ana Anexo', 'concluido', 384.38, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-169dd7035a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1640', 'Bruno Anexo', 'ativo', 96.4, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-169dd7035a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-3709', 'Carla Anexo', 'pendente', 227.09, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-169dd7035a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2512', 'Diego Anexo', 'ativo', 85.12, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-169dd7035a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-7972', 'Elena Anexo', 'ativo', 29.72, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-169dd7035a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1787', 'Fábio Anexo', 'cancelado', 167.87, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-169dd7035a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5649', 'Gisele Anexo', 'pendente', 446.49, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-169dd7035a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8281', 'Hugo Anexo', 'pendente', 472.81, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-169dd7035a');
