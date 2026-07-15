-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e6b929117b
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6985', 'Ana Colaborador', 'pendente', 129.85, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e6b929117b', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1886', 'Bruno Colaborador', 'concluido', 28.86, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e6b929117b', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3521', 'Carla Colaborador', 'pendente', 85.21, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e6b929117b', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4077', 'Diego Colaborador', 'pendente', 50.77, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e6b929117b', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5820', 'Elena Colaborador', 'ativo', 418.2, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e6b929117b', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8188', 'Fábio Colaborador', 'ativo', 231.88, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e6b929117b', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2560', 'Gisele Colaborador', 'ativo', 265.6, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e6b929117b', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7831', 'Hugo Colaborador', 'cancelado', 78.31, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e6b929117b', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9918', 'Ana Solicitacao', 'concluido', 179.18, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-e6b929117b', 'REF-66918', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7644', 'Bruno Solicitacao', 'ativo', 436.44, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-e6b929117b', 'REF-92644', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5703', 'Carla Solicitacao', 'cancelado', 37.03, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-e6b929117b', 'REF-52703', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7297', 'Diego Solicitacao', 'pendente', 132.97, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-e6b929117b', 'REF-12297', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2076', 'Elena Solicitacao', 'ativo', 100.76, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-e6b929117b', 'REF-09076', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-3365', 'Fábio Solicitacao', 'pendente', 83.65, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-e6b929117b', 'REF-57365', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3512', 'Gisele Solicitacao', 'ativo', 185.12, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-e6b929117b', 'REF-17512', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7850', 'Hugo Solicitacao', 'concluido', 488.5, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-e6b929117b', 'REF-47850', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8534', 'Ana Aprovacao', 'concluido', 175.34, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-e6b929117b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9557', 'Bruno Aprovacao', 'pendente', 15.57, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-e6b929117b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7690', 'Carla Aprovacao', 'concluido', 506.9, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-e6b929117b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1341', 'Diego Aprovacao', 'pendente', 453.41, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-e6b929117b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-7631', 'Elena Aprovacao', 'cancelado', 386.31, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-e6b929117b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3482', 'Fábio Aprovacao', 'concluido', 14.82, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-e6b929117b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3941', 'Gisele Aprovacao', 'pendente', 169.41, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-e6b929117b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1695', 'Hugo Aprovacao', 'cancelado', 306.95, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-e6b929117b');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4419', 'Ana Anexo', 'cancelado', 474.19, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-e6b929117b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-9301', 'Bruno Anexo', 'pendente', 383.01, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-e6b929117b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1656', 'Carla Anexo', 'ativo', 336.56, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-e6b929117b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5304', 'Diego Anexo', 'ativo', 133.04, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-e6b929117b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6403', 'Elena Anexo', 'cancelado', 164.03, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-e6b929117b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6641', 'Fábio Anexo', 'pendente', 156.41, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-e6b929117b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4189', 'Gisele Anexo', 'pendente', 451.89, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-e6b929117b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5111', 'Hugo Anexo', 'cancelado', 201.11, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-e6b929117b');
