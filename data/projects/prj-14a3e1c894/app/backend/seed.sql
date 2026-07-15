-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-14a3e1c894
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4723', 'Ana Colaborador', 'cancelado', 507.23, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-14a3e1c894', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2291', 'Bruno Colaborador', 'cancelado', 352.91, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-14a3e1c894', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4759', 'Carla Colaborador', 'cancelado', 457.59, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-14a3e1c894', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7120', 'Diego Colaborador', 'ativo', 391.2, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-14a3e1c894', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2411', 'Elena Colaborador', 'cancelado', 284.11, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-14a3e1c894', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2274', 'Fábio Colaborador', 'concluido', 152.74, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-14a3e1c894', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7160', 'Gisele Colaborador', 'ativo', 241.6, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-14a3e1c894', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1669', 'Hugo Colaborador', 'pendente', 486.69, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-14a3e1c894', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4562', 'Ana Solicitacao', 'concluido', 85.62, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-14a3e1c894', 'REF-57562', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5355', 'Bruno Solicitacao', 'cancelado', 183.55, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-14a3e1c894', 'REF-17355', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-9596', 'Carla Solicitacao', 'ativo', 195.96, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-14a3e1c894', 'REF-18596', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7814', 'Diego Solicitacao', 'concluido', 398.14, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-14a3e1c894', 'REF-88814', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9198', 'Elena Solicitacao', 'concluido', 491.98, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-14a3e1c894', 'REF-98198', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6387', 'Fábio Solicitacao', 'cancelado', 323.87, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-14a3e1c894', 'REF-31387', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1541', 'Gisele Solicitacao', 'pendente', 65.41, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-14a3e1c894', 'REF-55541', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2534', 'Hugo Solicitacao', 'concluido', 425.34, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-14a3e1c894', 'REF-91534', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1016', 'Ana Aprovacao', 'ativo', 100.16, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-14a3e1c894');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7211', 'Bruno Aprovacao', 'cancelado', 322.11, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-14a3e1c894');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4726', 'Carla Aprovacao', 'concluido', 307.26, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-14a3e1c894');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-4848', 'Diego Aprovacao', 'ativo', 408.48, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-14a3e1c894');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-1366', 'Elena Aprovacao', 'concluido', 83.66, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-14a3e1c894');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7665', 'Fábio Aprovacao', 'pendente', 426.65, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-14a3e1c894');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3006', 'Gisele Aprovacao', 'concluido', 370.06, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-14a3e1c894');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5840', 'Hugo Aprovacao', 'ativo', 28.4, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-14a3e1c894');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1888', 'Ana Anexo', 'ativo', 228.88, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-14a3e1c894');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3209', 'Bruno Anexo', 'pendente', 52.09, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-14a3e1c894');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4700', 'Carla Anexo', 'ativo', 377.0, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-14a3e1c894');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2484', 'Diego Anexo', 'ativo', 384.84, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-14a3e1c894');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-7910', 'Elena Anexo', 'concluido', 129.1, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-14a3e1c894');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7520', 'Fábio Anexo', 'ativo', 35.2, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-14a3e1c894');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5216', 'Gisele Anexo', 'ativo', 112.16, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-14a3e1c894');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2339', 'Hugo Anexo', 'cancelado', 103.39, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-14a3e1c894');
