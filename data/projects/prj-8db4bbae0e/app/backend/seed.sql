-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-8db4bbae0e
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8519', 'Ana Colaborador', 'cancelado', 235.19, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-8db4bbae0e', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7835', 'Bruno Colaborador', 'cancelado', 158.35, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-8db4bbae0e', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8572', 'Carla Colaborador', 'ativo', 375.72, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-8db4bbae0e', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2145', 'Diego Colaborador', 'pendente', 161.45, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-8db4bbae0e', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5458', 'Elena Colaborador', 'concluido', 34.58, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-8db4bbae0e', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7501', 'Fábio Colaborador', 'pendente', 415.01, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-8db4bbae0e', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7335', 'Gisele Colaborador', 'cancelado', 203.35, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-8db4bbae0e', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2158', 'Hugo Colaborador', 'concluido', 221.58, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-8db4bbae0e', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9278', 'Ana Solicitacao', 'concluido', 352.78, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-8db4bbae0e', 'REF-34278', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-9835', 'Bruno Solicitacao', 'cancelado', 18.35, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-8db4bbae0e', 'REF-50835', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1076', 'Carla Solicitacao', 'ativo', 80.76, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-8db4bbae0e', 'REF-57076', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6399', 'Diego Solicitacao', 'cancelado', 213.99, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-8db4bbae0e', 'REF-20399', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7560', 'Elena Solicitacao', 'ativo', 15.6, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-8db4bbae0e', 'REF-50560', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4373', 'Fábio Solicitacao', 'pendente', 153.73, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-8db4bbae0e', 'REF-14373', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8343', 'Gisele Solicitacao', 'cancelado', 433.43, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-8db4bbae0e', 'REF-92343', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2484', 'Hugo Solicitacao', 'ativo', 104.84, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-8db4bbae0e', 'REF-59484', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7528', 'Ana Aprovacao', 'ativo', 115.28, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-8db4bbae0e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9495', 'Bruno Aprovacao', 'cancelado', 244.95, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-8db4bbae0e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5099', 'Carla Aprovacao', 'cancelado', 160.99, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-8db4bbae0e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-4815', 'Diego Aprovacao', 'cancelado', 148.15, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-8db4bbae0e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6485', 'Elena Aprovacao', 'pendente', 294.85, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-8db4bbae0e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7222', 'Fábio Aprovacao', 'concluido', 262.22, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-8db4bbae0e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9259', 'Gisele Aprovacao', 'cancelado', 462.59, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-8db4bbae0e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-6513', 'Hugo Aprovacao', 'pendente', 65.13, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-8db4bbae0e');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9514', 'Ana Anexo', 'concluido', 255.14, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-8db4bbae0e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6664', 'Bruno Anexo', 'ativo', 306.64, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-8db4bbae0e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-3823', 'Carla Anexo', 'cancelado', 308.23, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-8db4bbae0e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6306', 'Diego Anexo', 'concluido', 43.06, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-8db4bbae0e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8678', 'Elena Anexo', 'concluido', 116.78, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-8db4bbae0e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-8568', 'Fábio Anexo', 'ativo', 325.68, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-8db4bbae0e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3925', 'Gisele Anexo', 'pendente', 389.25, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-8db4bbae0e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7050', 'Hugo Anexo', 'concluido', 160.5, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-8db4bbae0e');
