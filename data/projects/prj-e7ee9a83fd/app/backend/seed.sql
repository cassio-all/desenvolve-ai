-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e7ee9a83fd
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5093', 'Ana Colaborador', 'pendente', 190.93, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e7ee9a83fd', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3735', 'Bruno Colaborador', 'cancelado', 137.35, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e7ee9a83fd', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2200', 'Carla Colaborador', 'ativo', 312.0, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e7ee9a83fd', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8233', 'Diego Colaborador', 'pendente', 222.33, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e7ee9a83fd', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7976', 'Elena Colaborador', 'ativo', 249.76, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e7ee9a83fd', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4414', 'Fábio Colaborador', 'concluido', 134.14, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e7ee9a83fd', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6261', 'Gisele Colaborador', 'pendente', 82.61, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e7ee9a83fd', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2891', 'Hugo Colaborador', 'cancelado', 68.91, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e7ee9a83fd', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5428', 'Ana Solicitacao', 'ativo', 404.28, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-e7ee9a83fd', 'REF-89428', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3962', 'Bruno Solicitacao', 'concluido', 279.62, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-e7ee9a83fd', 'REF-76962', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-4143', 'Carla Solicitacao', 'cancelado', 201.43, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-e7ee9a83fd', 'REF-69143', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2716', 'Diego Solicitacao', 'ativo', 267.16, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-e7ee9a83fd', 'REF-75716', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6268', 'Elena Solicitacao', 'ativo', 122.68, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-e7ee9a83fd', 'REF-11268', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5054', 'Fábio Solicitacao', 'concluido', 450.54, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-e7ee9a83fd', 'REF-94054', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4607', 'Gisele Solicitacao', 'cancelado', 16.07, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-e7ee9a83fd', 'REF-50607', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8789', 'Hugo Solicitacao', 'pendente', 497.89, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-e7ee9a83fd', 'REF-48789', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-4211', 'Ana Aprovacao', 'cancelado', 402.11, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-e7ee9a83fd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1513', 'Bruno Aprovacao', 'pendente', 145.13, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-e7ee9a83fd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1107', 'Carla Aprovacao', 'cancelado', 391.07, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-e7ee9a83fd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-4435', 'Diego Aprovacao', 'cancelado', 174.35, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-e7ee9a83fd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5018', 'Elena Aprovacao', 'concluido', 300.18, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-e7ee9a83fd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9213', 'Fábio Aprovacao', 'pendente', 202.13, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-e7ee9a83fd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-2085', 'Gisele Aprovacao', 'pendente', 290.85, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-e7ee9a83fd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5221', 'Hugo Aprovacao', 'pendente', 22.21, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-e7ee9a83fd');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-7616', 'Ana Anexo', 'ativo', 226.16, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-e7ee9a83fd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6640', 'Bruno Anexo', 'ativo', 206.4, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-e7ee9a83fd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5106', 'Carla Anexo', 'concluido', 311.06, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-e7ee9a83fd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7366', 'Diego Anexo', 'concluido', 263.66, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-e7ee9a83fd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2339', 'Elena Anexo', 'cancelado', 413.39, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-e7ee9a83fd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4672', 'Fábio Anexo', 'ativo', 16.72, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-e7ee9a83fd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8268', 'Gisele Anexo', 'ativo', 92.68, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-e7ee9a83fd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-9687', 'Hugo Anexo', 'cancelado', 476.87, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-e7ee9a83fd');
