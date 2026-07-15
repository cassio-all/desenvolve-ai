-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2afc4d4a0d
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8214', 'Ana Colaborador', 'concluido', 202.14, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-2afc4d4a0d', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4295', 'Bruno Colaborador', 'cancelado', 422.95, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-2afc4d4a0d', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4258', 'Carla Colaborador', 'concluido', 342.58, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-2afc4d4a0d', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7602', 'Diego Colaborador', 'concluido', 306.02, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-2afc4d4a0d', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9797', 'Elena Colaborador', 'pendente', 307.97, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-2afc4d4a0d', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2344', 'Fábio Colaborador', 'ativo', 393.44, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-2afc4d4a0d', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9721', 'Gisele Colaborador', 'pendente', 97.21, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-2afc4d4a0d', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3717', 'Hugo Colaborador', 'pendente', 197.17, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-2afc4d4a0d', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4505', 'Ana Solicitacao', 'pendente', 15.05, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-2afc4d4a0d', 'REF-50505', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7983', 'Bruno Solicitacao', 'cancelado', 339.83, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-2afc4d4a0d', 'REF-82983', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8283', 'Carla Solicitacao', 'cancelado', 352.83, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-2afc4d4a0d', 'REF-84283', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8392', 'Diego Solicitacao', 'ativo', 263.92, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-2afc4d4a0d', 'REF-75392', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6530', 'Elena Solicitacao', 'concluido', 175.3, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-2afc4d4a0d', 'REF-66530', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-7663', 'Fábio Solicitacao', 'cancelado', 316.63, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-2afc4d4a0d', 'REF-80663', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4138', 'Gisele Solicitacao', 'concluido', 51.38, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-2afc4d4a0d', 'REF-04138', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8791', 'Hugo Solicitacao', 'cancelado', 17.91, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-2afc4d4a0d', 'REF-50791', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5019', 'Ana Aprovacao', 'cancelado', 470.19, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-2afc4d4a0d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1340', 'Bruno Aprovacao', 'ativo', 143.4, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-2afc4d4a0d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5749', 'Carla Aprovacao', 'pendente', 307.49, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-2afc4d4a0d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1182', 'Diego Aprovacao', 'concluido', 11.82, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-2afc4d4a0d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3819', 'Elena Aprovacao', 'cancelado', 208.19, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-2afc4d4a0d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9105', 'Fábio Aprovacao', 'pendente', 201.05, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-2afc4d4a0d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-1372', 'Gisele Aprovacao', 'ativo', 173.72, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-2afc4d4a0d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9386', 'Hugo Aprovacao', 'concluido', 323.86, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-2afc4d4a0d');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3566', 'Ana Anexo', 'concluido', 165.66, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-2afc4d4a0d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-9196', 'Bruno Anexo', 'ativo', 81.96, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-2afc4d4a0d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8224', 'Carla Anexo', 'ativo', 382.24, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-2afc4d4a0d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8916', 'Diego Anexo', 'ativo', 509.16, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-2afc4d4a0d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6540', 'Elena Anexo', 'ativo', 465.4, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-2afc4d4a0d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5420', 'Fábio Anexo', 'ativo', 414.2, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-2afc4d4a0d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3299', 'Gisele Anexo', 'cancelado', 222.99, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-2afc4d4a0d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-9139', 'Hugo Anexo', 'cancelado', 151.39, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-2afc4d4a0d');
