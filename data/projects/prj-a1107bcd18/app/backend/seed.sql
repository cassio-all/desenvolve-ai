-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a1107bcd18
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7126', 'Ana Colaborador', 'concluido', 391.26, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a1107bcd18', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9780', 'Bruno Colaborador', 'ativo', 237.8, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a1107bcd18', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8476', 'Carla Colaborador', 'ativo', 484.76, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a1107bcd18', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2289', 'Diego Colaborador', 'pendente', 492.89, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a1107bcd18', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2710', 'Elena Colaborador', 'concluido', 267.1, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a1107bcd18', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4318', 'Fábio Colaborador', 'concluido', 413.18, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a1107bcd18', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5644', 'Gisele Colaborador', 'ativo', 366.44, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a1107bcd18', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7202', 'Hugo Colaborador', 'concluido', 192.02, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a1107bcd18', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6840', 'Ana Solicitacao', 'ativo', 328.4, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-a1107bcd18', 'REF-81840', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8774', 'Bruno Solicitacao', 'concluido', 367.74, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-a1107bcd18', 'REF-35774', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8663', 'Carla Solicitacao', 'cancelado', 16.63, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-a1107bcd18', 'REF-00663', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6789', 'Diego Solicitacao', 'pendente', 287.89, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-a1107bcd18', 'REF-77789', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2213', 'Elena Solicitacao', 'pendente', 412.13, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-a1107bcd18', 'REF-90213', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-8898', 'Fábio Solicitacao', 'concluido', 358.98, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-a1107bcd18', 'REF-84898', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8507', 'Gisele Solicitacao', 'cancelado', 435.07, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-a1107bcd18', 'REF-92507', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5863', 'Hugo Solicitacao', 'cancelado', 118.63, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-a1107bcd18', 'REF-60863', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1053', 'Ana Aprovacao', 'pendente', 20.53, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-a1107bcd18');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9713', 'Bruno Aprovacao', 'pendente', 287.13, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-a1107bcd18');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2425', 'Carla Aprovacao', 'pendente', 274.25, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-a1107bcd18');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8323', 'Diego Aprovacao', 'cancelado', 463.23, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-a1107bcd18');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-7376', 'Elena Aprovacao', 'ativo', 223.76, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-a1107bcd18');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9108', 'Fábio Aprovacao', 'ativo', 61.08, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-a1107bcd18');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5242', 'Gisele Aprovacao', 'concluido', 472.42, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-a1107bcd18');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1604', 'Hugo Aprovacao', 'ativo', 216.04, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-a1107bcd18');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-7574', 'Ana Anexo', 'concluido', 355.74, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-a1107bcd18');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4321', 'Bruno Anexo', 'pendente', 233.21, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-a1107bcd18');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-2049', 'Carla Anexo', 'pendente', 480.49, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-a1107bcd18');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2676', 'Diego Anexo', 'ativo', 326.76, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-a1107bcd18');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2879', 'Elena Anexo', 'cancelado', 48.79, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-a1107bcd18');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7870', 'Fábio Anexo', 'concluido', 248.7, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-a1107bcd18');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6096', 'Gisele Anexo', 'ativo', 90.96, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-a1107bcd18');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8970', 'Hugo Anexo', 'concluido', 379.7, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-a1107bcd18');
