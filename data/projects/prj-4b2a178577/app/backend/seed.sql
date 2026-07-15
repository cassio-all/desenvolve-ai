-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4b2a178577
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4739', 'Ana Colaborador', 'cancelado', 447.39, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4b2a178577', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3540', 'Bruno Colaborador', 'ativo', 75.4, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4b2a178577', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6144', 'Carla Colaborador', 'ativo', 221.44, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4b2a178577', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2060', 'Diego Colaborador', 'ativo', 200.6, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4b2a178577', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3434', 'Elena Colaborador', 'concluido', 374.34, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4b2a178577', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8189', 'Fábio Colaborador', 'pendente', 331.89, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4b2a178577', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8257', 'Gisele Colaborador', 'pendente', 412.57, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4b2a178577', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4897', 'Hugo Colaborador', 'pendente', 388.97, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4b2a178577', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-8419', 'Ana Solicitacao', 'cancelado', 344.19, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-4b2a178577', 'REF-83419', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4037', 'Bruno Solicitacao', 'pendente', 10.37, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-4b2a178577', 'REF-50037', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-4130', 'Carla Solicitacao', 'concluido', 431.3, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-4b2a178577', 'REF-42130', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2665', 'Diego Solicitacao', 'pendente', 156.65, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-4b2a178577', 'REF-14665', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3312', 'Elena Solicitacao', 'ativo', 313.12, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-4b2a178577', 'REF-80312', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9985', 'Fábio Solicitacao', 'pendente', 289.85, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-4b2a178577', 'REF-77985', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6657', 'Gisele Solicitacao', 'pendente', 486.57, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-4b2a178577', 'REF-47657', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4316', 'Hugo Solicitacao', 'ativo', 53.16, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-4b2a178577', 'REF-54316', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9088', 'Ana Aprovacao', 'ativo', 410.88, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-4b2a178577');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2545', 'Bruno Aprovacao', 'pendente', 165.45, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-4b2a178577');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9576', 'Carla Aprovacao', 'ativo', 365.76, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-4b2a178577');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7249', 'Diego Aprovacao', 'pendente', 312.49, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-4b2a178577');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5471', 'Elena Aprovacao', 'cancelado', 444.71, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-4b2a178577');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3336', 'Fábio Aprovacao', 'ativo', 303.36, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-4b2a178577');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-2514', 'Gisele Aprovacao', 'concluido', 345.14, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-4b2a178577');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8077', 'Hugo Aprovacao', 'pendente', 110.77, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-4b2a178577');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4277', 'Ana Anexo', 'pendente', 302.77, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-4b2a178577');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7931', 'Bruno Anexo', 'cancelado', 289.31, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-4b2a178577');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-3400', 'Carla Anexo', 'ativo', 224.0, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-4b2a178577');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-9409', 'Diego Anexo', 'pendente', 84.09, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-4b2a178577');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3431', 'Elena Anexo', 'cancelado', 54.31, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-4b2a178577');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-9119', 'Fábio Anexo', 'cancelado', 101.19, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-4b2a178577');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6686', 'Gisele Anexo', 'concluido', 56.86, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-4b2a178577');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6456', 'Hugo Anexo', 'ativo', 344.56, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-4b2a178577');
