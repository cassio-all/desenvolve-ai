-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-30465a1f9a
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5050', 'Ana Colaborador', 'concluido', 300.5, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-30465a1f9a', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3583', 'Bruno Colaborador', 'cancelado', 155.83, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-30465a1f9a', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3696', 'Carla Colaborador', 'ativo', 396.96, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-30465a1f9a', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7035', 'Diego Colaborador', 'cancelado', 20.35, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-30465a1f9a', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6653', 'Elena Colaborador', 'pendente', 296.53, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-30465a1f9a', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2536', 'Fábio Colaborador', 'ativo', 315.36, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-30465a1f9a', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8996', 'Gisele Colaborador', 'ativo', 339.96, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-30465a1f9a', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7228', 'Hugo Colaborador', 'ativo', 332.28, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-30465a1f9a', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4533', 'Ana Solicitacao', 'pendente', 165.33, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-30465a1f9a', 'REF-65533', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7269', 'Bruno Solicitacao', 'pendente', 402.69, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-30465a1f9a', 'REF-89269', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-9433', 'Carla Solicitacao', 'pendente', 174.33, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-30465a1f9a', 'REF-16433', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-5697', 'Diego Solicitacao', 'pendente', 346.97, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-30465a1f9a', 'REF-33697', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2143', 'Elena Solicitacao', 'cancelado', 181.43, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-30465a1f9a', 'REF-17143', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6884', 'Fábio Solicitacao', 'ativo', 148.84, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-30465a1f9a', 'REF-13884', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4336', 'Gisele Solicitacao', 'ativo', 443.36, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-30465a1f9a', 'REF-43336', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4025', 'Hugo Solicitacao', 'pendente', 140.25, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-30465a1f9a', 'REF-13025', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2412', 'Ana Aprovacao', 'ativo', 204.12, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-30465a1f9a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2621', 'Bruno Aprovacao', 'pendente', 436.21, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-30465a1f9a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3879', 'Carla Aprovacao', 'cancelado', 118.79, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-30465a1f9a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1637', 'Diego Aprovacao', 'pendente', 236.37, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-30465a1f9a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2408', 'Elena Aprovacao', 'ativo', 124.08, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-30465a1f9a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2093', 'Fábio Aprovacao', 'pendente', 270.93, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-30465a1f9a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3704', 'Gisele Aprovacao', 'ativo', 237.04, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-30465a1f9a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9223', 'Hugo Aprovacao', 'cancelado', 152.23, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-30465a1f9a');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2517', 'Ana Anexo', 'pendente', 315.17, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-30465a1f9a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6130', 'Bruno Anexo', 'concluido', 301.3, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-30465a1f9a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7600', 'Carla Anexo', 'ativo', 306.0, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-30465a1f9a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4393', 'Diego Anexo', 'pendente', 483.93, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-30465a1f9a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9226', 'Elena Anexo', 'concluido', 452.26, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-30465a1f9a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5244', 'Fábio Anexo', 'ativo', 312.44, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-30465a1f9a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2046', 'Gisele Anexo', 'concluido', 300.46, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-30465a1f9a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8175', 'Hugo Anexo', 'cancelado', 61.75, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-30465a1f9a');
