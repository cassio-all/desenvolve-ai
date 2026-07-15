-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-719c4c114d
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6005', 'Ana Colaborador', 'pendente', 140.05, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-719c4c114d', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7470', 'Bruno Colaborador', 'concluido', 364.7, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-719c4c114d', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3766', 'Carla Colaborador', 'concluido', 307.66, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-719c4c114d', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6784', 'Diego Colaborador', 'ativo', 117.84, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-719c4c114d', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2061', 'Elena Colaborador', 'pendente', 170.61, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-719c4c114d', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6705', 'Fábio Colaborador', 'pendente', 457.05, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-719c4c114d', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6218', 'Gisele Colaborador', 'concluido', 282.18, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-719c4c114d', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9703', 'Hugo Colaborador', 'cancelado', 77.03, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-719c4c114d', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3390', 'Ana Solicitacao', 'concluido', 343.9, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-719c4c114d', 'REF-33390', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1541', 'Bruno Solicitacao', 'pendente', 125.41, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-719c4c114d', 'REF-11541', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3461', 'Carla Solicitacao', 'pendente', 464.61, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-719c4c114d', 'REF-95461', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9697', 'Diego Solicitacao', 'pendente', 286.97, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-719c4c114d', 'REF-27697', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-8303', 'Elena Solicitacao', 'cancelado', 253.03, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-719c4c114d', 'REF-74303', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5690', 'Fábio Solicitacao', 'concluido', 456.9, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-719c4c114d', 'REF-94690', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2241', 'Gisele Solicitacao', 'pendente', 332.41, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-719c4c114d', 'REF-32241', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-3236', 'Hugo Solicitacao', 'ativo', 242.36, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-719c4c114d', 'REF-73236', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8759', 'Ana Aprovacao', 'cancelado', 437.59, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-719c4c114d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1281', 'Bruno Aprovacao', 'pendente', 92.81, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-719c4c114d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-8191', 'Carla Aprovacao', 'cancelado', 351.91, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-719c4c114d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3270', 'Diego Aprovacao', 'concluido', 162.7, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-719c4c114d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5479', 'Elena Aprovacao', 'cancelado', 44.79, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-719c4c114d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9210', 'Fábio Aprovacao', 'concluido', 42.1, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-719c4c114d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7308', 'Gisele Aprovacao', 'ativo', 353.08, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-719c4c114d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1251', 'Hugo Aprovacao', 'cancelado', 242.51, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-719c4c114d');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5794', 'Ana Anexo', 'concluido', 217.94, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-719c4c114d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4821', 'Bruno Anexo', 'pendente', 478.21, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-719c4c114d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1455', 'Carla Anexo', 'cancelado', 254.55, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-719c4c114d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8395', 'Diego Anexo', 'cancelado', 403.95, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-719c4c114d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-7608', 'Elena Anexo', 'ativo', 106.08, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-719c4c114d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1993', 'Fábio Anexo', 'pendente', 469.93, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-719c4c114d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1058', 'Gisele Anexo', 'concluido', 110.58, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-719c4c114d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2395', 'Hugo Anexo', 'cancelado', 383.95, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-719c4c114d');
