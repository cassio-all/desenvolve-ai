-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d247407e13
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8204', 'Ana Colaborador', 'ativo', 272.04, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d247407e13', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8029', 'Bruno Colaborador', 'pendente', 300.29, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d247407e13', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7166', 'Carla Colaborador', 'concluido', 371.66, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d247407e13', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4971', 'Diego Colaborador', 'cancelado', 319.71, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d247407e13', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5967', 'Elena Colaborador', 'cancelado', 449.67, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d247407e13', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1298', 'Fábio Colaborador', 'concluido', 432.98, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d247407e13', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1298', 'Gisele Colaborador', 'concluido', 62.98, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d247407e13', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6039', 'Hugo Colaborador', 'cancelado', 240.39, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d247407e13', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4541', 'Ana Solicitacao', 'pendente', 255.41, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-d247407e13', 'REF-74541', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2241', 'Bruno Solicitacao', 'pendente', 32.41, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-d247407e13', 'REF-02241', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2124', 'Carla Solicitacao', 'ativo', 121.24, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-d247407e13', 'REF-11124', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7289', 'Diego Solicitacao', 'pendente', 382.89, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-d247407e13', 'REF-37289', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6673', 'Elena Solicitacao', 'pendente', 56.73, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-d247407e13', 'REF-04673', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1406', 'Fábio Solicitacao', 'concluido', 94.06, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-d247407e13', 'REF-08406', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3928', 'Gisele Solicitacao', 'ativo', 189.28, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-d247407e13', 'REF-17928', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8471', 'Hugo Solicitacao', 'cancelado', 434.71, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-d247407e13', 'REF-42471', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7408', 'Ana Aprovacao', 'ativo', 364.08, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-d247407e13');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2697', 'Bruno Aprovacao', 'pendente', 486.97, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-d247407e13');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7193', 'Carla Aprovacao', 'pendente', 351.93, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-d247407e13');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3730', 'Diego Aprovacao', 'concluido', 327.3, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-d247407e13');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8547', 'Elena Aprovacao', 'cancelado', 335.47, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-d247407e13');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6544', 'Fábio Aprovacao', 'ativo', 335.44, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-d247407e13');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4909', 'Gisele Aprovacao', 'pendente', 49.09, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-d247407e13');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-2786', 'Hugo Aprovacao', 'concluido', 287.86, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-d247407e13');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-8171', 'Ana Anexo', 'cancelado', 471.71, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-d247407e13');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2852', 'Bruno Anexo', 'ativo', 288.52, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-d247407e13');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4192', 'Carla Anexo', 'ativo', 61.92, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-d247407e13');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5342', 'Diego Anexo', 'concluido', 353.42, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-d247407e13');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9884', 'Elena Anexo', 'ativo', 228.84, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-d247407e13');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3893', 'Fábio Anexo', 'pendente', 468.93, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-d247407e13');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8192', 'Gisele Anexo', 'ativo', 251.92, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-d247407e13');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1343', 'Hugo Anexo', 'cancelado', 333.43, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-d247407e13');
