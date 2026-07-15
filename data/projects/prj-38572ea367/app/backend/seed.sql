-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-38572ea367
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3669', 'Ana Colaborador', 'pendente', 346.69, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-38572ea367', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1290', 'Bruno Colaborador', 'concluido', 32.9, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-38572ea367', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2362', 'Carla Colaborador', 'concluido', 373.62, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-38572ea367', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6819', 'Diego Colaborador', 'cancelado', 98.19, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-38572ea367', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2792', 'Elena Colaborador', 'ativo', 257.92, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-38572ea367', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3763', 'Fábio Colaborador', 'cancelado', 347.63, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-38572ea367', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6067', 'Gisele Colaborador', 'cancelado', 50.67, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-38572ea367', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1896', 'Hugo Colaborador', 'ativo', 358.96, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-38572ea367', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6923', 'Ana Solicitacao', 'cancelado', 139.23, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-38572ea367', 'REF-62923', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8503', 'Bruno Solicitacao', 'cancelado', 15.03, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-38572ea367', 'REF-00503', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2448', 'Carla Solicitacao', 'ativo', 254.48, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-38572ea367', 'REF-24448', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1853', 'Diego Solicitacao', 'pendente', 358.53, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-38572ea367', 'REF-34853', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3357', 'Elena Solicitacao', 'pendente', 193.57, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-38572ea367', 'REF-68357', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6834', 'Fábio Solicitacao', 'concluido', 448.34, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-38572ea367', 'REF-93834', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6569', 'Gisele Solicitacao', 'pendente', 475.69, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-38572ea367', 'REF-96569', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8295', 'Hugo Solicitacao', 'cancelado', 182.95, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-38572ea367', 'REF-67295', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8849', 'Ana Aprovacao', 'pendente', 148.49, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-38572ea367');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1874', 'Bruno Aprovacao', 'concluido', 348.74, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-38572ea367');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4958', 'Carla Aprovacao', 'concluido', 39.58, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-38572ea367');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2146', 'Diego Aprovacao', 'concluido', 161.46, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-38572ea367');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4023', 'Elena Aprovacao', 'cancelado', 10.23, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-38572ea367');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7809', 'Fábio Aprovacao', 'pendente', 488.09, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-38572ea367');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8927', 'Gisele Aprovacao', 'cancelado', 259.27, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-38572ea367');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3391', 'Hugo Aprovacao', 'cancelado', 23.91, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-38572ea367');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4905', 'Ana Anexo', 'pendente', 49.05, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-38572ea367');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4276', 'Bruno Anexo', 'ativo', 132.76, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-38572ea367');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-9240', 'Carla Anexo', 'ativo', 242.4, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-38572ea367');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1623', 'Diego Anexo', 'cancelado', 496.23, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-38572ea367');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9281', 'Elena Anexo', 'pendente', 452.81, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-38572ea367');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2697', 'Fábio Anexo', 'pendente', 286.97, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-38572ea367');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3888', 'Gisele Anexo', 'ativo', 418.88, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-38572ea367');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3015', 'Hugo Anexo', 'cancelado', 70.15, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-38572ea367');
