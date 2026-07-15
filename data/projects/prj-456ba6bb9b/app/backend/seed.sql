-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-456ba6bb9b
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6073', 'Ana Colaborador', 'pendente', 460.73, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-456ba6bb9b', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6997', 'Bruno Colaborador', 'pendente', 399.97, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-456ba6bb9b', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1661', 'Carla Colaborador', 'pendente', 266.61, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-456ba6bb9b', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2283', 'Diego Colaborador', 'cancelado', 492.83, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-456ba6bb9b', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8807', 'Elena Colaborador', 'cancelado', 458.07, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-456ba6bb9b', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6303', 'Fábio Colaborador', 'cancelado', 263.03, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-456ba6bb9b', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4125', 'Gisele Colaborador', 'pendente', 141.25, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-456ba6bb9b', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9195', 'Hugo Colaborador', 'cancelado', 431.95, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-456ba6bb9b', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1712', 'Ana Solicitacao', 'ativo', 337.12, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-456ba6bb9b', 'REF-32712', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8285', 'Bruno Solicitacao', 'pendente', 282.85, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-456ba6bb9b', 'REF-77285', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8147', 'Carla Solicitacao', 'cancelado', 491.47, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-456ba6bb9b', 'REF-48147', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7618', 'Diego Solicitacao', 'concluido', 276.18, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-456ba6bb9b', 'REF-76618', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1251', 'Elena Solicitacao', 'cancelado', 242.51, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-456ba6bb9b', 'REF-23251', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6797', 'Fábio Solicitacao', 'pendente', 367.97, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-456ba6bb9b', 'REF-85797', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3085', 'Gisele Solicitacao', 'pendente', 390.85, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-456ba6bb9b', 'REF-38085', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5358', 'Hugo Solicitacao', 'concluido', 73.58, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-456ba6bb9b', 'REF-56358', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5581', 'Ana Aprovacao', 'pendente', 215.81, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-456ba6bb9b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6799', 'Bruno Aprovacao', 'cancelado', 487.99, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-456ba6bb9b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-8592', 'Carla Aprovacao', 'ativo', 85.92, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-456ba6bb9b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3421', 'Diego Aprovacao', 'pendente', 414.21, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-456ba6bb9b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6723', 'Elena Aprovacao', 'cancelado', 37.23, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-456ba6bb9b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3442', 'Fábio Aprovacao', 'concluido', 164.42, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-456ba6bb9b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3931', 'Gisele Aprovacao', 'cancelado', 49.31, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-456ba6bb9b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4866', 'Hugo Aprovacao', 'concluido', 268.66, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-456ba6bb9b');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9631', 'Ana Anexo', 'cancelado', 436.31, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-456ba6bb9b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8216', 'Bruno Anexo', 'ativo', 442.16, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-456ba6bb9b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8364', 'Carla Anexo', 'ativo', 243.64, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-456ba6bb9b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8138', 'Diego Anexo', 'concluido', 301.38, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-456ba6bb9b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2632', 'Elena Anexo', 'ativo', 126.32, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-456ba6bb9b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-8755', 'Fábio Anexo', 'cancelado', 117.55, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-456ba6bb9b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3100', 'Gisele Anexo', 'ativo', 461.0, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-456ba6bb9b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-9810', 'Hugo Anexo', 'concluido', 78.1, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-456ba6bb9b');
