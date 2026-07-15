-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7fe1ef7c58
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8582', 'Ana Colaborador', 'concluido', 455.82, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7fe1ef7c58', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6860', 'Bruno Colaborador', 'ativo', 98.6, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7fe1ef7c58', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6873', 'Carla Colaborador', 'pendente', 468.73, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7fe1ef7c58', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5879', 'Diego Colaborador', 'cancelado', 408.79, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7fe1ef7c58', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4208', 'Elena Colaborador', 'ativo', 72.08, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7fe1ef7c58', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2036', 'Fábio Colaborador', 'ativo', 50.36, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7fe1ef7c58', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8663', 'Gisele Colaborador', 'cancelado', 216.63, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7fe1ef7c58', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3081', 'Hugo Colaborador', 'pendente', 440.81, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7fe1ef7c58', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2991', 'Ana Solicitacao', 'cancelado', 469.91, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-7fe1ef7c58', 'REF-45991', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-9114', 'Bruno Solicitacao', 'concluido', 281.14, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-7fe1ef7c58', 'REF-27114', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1266', 'Carla Solicitacao', 'concluido', 342.66, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-7fe1ef7c58', 'REF-33266', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-5098', 'Diego Solicitacao', 'concluido', 150.98, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-7fe1ef7c58', 'REF-64098', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7757', 'Elena Solicitacao', 'pendente', 487.57, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-7fe1ef7c58', 'REF-47757', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2937', 'Fábio Solicitacao', 'pendente', 259.37, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-7fe1ef7c58', 'REF-24937', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6557', 'Gisele Solicitacao', 'pendente', 355.57, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-7fe1ef7c58', 'REF-84557', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-3474', 'Hugo Solicitacao', 'concluido', 74.74, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-7fe1ef7c58', 'REF-06474', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3885', 'Ana Aprovacao', 'pendente', 308.85, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-7fe1ef7c58');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8086', 'Bruno Aprovacao', 'concluido', 20.86, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-7fe1ef7c58');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9530', 'Carla Aprovacao', 'concluido', 95.3, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-7fe1ef7c58');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5177', 'Diego Aprovacao', 'pendente', 181.77, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-7fe1ef7c58');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6637', 'Elena Aprovacao', 'pendente', 326.37, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-7fe1ef7c58');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7692', 'Fábio Aprovacao', 'ativo', 326.92, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-7fe1ef7c58');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-1863', 'Gisele Aprovacao', 'cancelado', 198.63, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-7fe1ef7c58');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3971', 'Hugo Aprovacao', 'cancelado', 419.71, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-7fe1ef7c58');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6320', 'Ana Anexo', 'ativo', 423.2, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-7fe1ef7c58');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6736', 'Bruno Anexo', 'ativo', 407.36, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-7fe1ef7c58');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1742', 'Carla Anexo', 'concluido', 207.42, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-7fe1ef7c58');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-9711', 'Diego Anexo', 'cancelado', 197.11, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-7fe1ef7c58');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9408', 'Elena Anexo', 'ativo', 384.08, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-7fe1ef7c58');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6292', 'Fábio Anexo', 'ativo', 12.92, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-7fe1ef7c58');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8371', 'Gisele Anexo', 'cancelado', 193.71, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-7fe1ef7c58');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2834', 'Hugo Anexo', 'concluido', 268.34, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-7fe1ef7c58');
