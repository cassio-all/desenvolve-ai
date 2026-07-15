-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-62ff476ef6
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6423', 'Ana Colaborador', 'cancelado', 294.23, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-62ff476ef6', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2414', 'Bruno Colaborador', 'concluido', 214.14, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-62ff476ef6', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8412', 'Carla Colaborador', 'ativo', 124.12, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-62ff476ef6', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2672', 'Diego Colaborador', 'ativo', 376.72, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-62ff476ef6', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4128', 'Elena Colaborador', 'ativo', 371.28, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-62ff476ef6', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5675', 'Fábio Colaborador', 'cancelado', 136.75, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-62ff476ef6', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6063', 'Gisele Colaborador', 'cancelado', 90.63, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-62ff476ef6', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2045', 'Hugo Colaborador', 'pendente', 490.45, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-62ff476ef6', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4868', 'Ana Solicitacao', 'ativo', 438.68, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-62ff476ef6', 'REF-92868', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5641', 'Bruno Solicitacao', 'pendente', 496.41, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-62ff476ef6', 'REF-48641', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5108', 'Carla Solicitacao', 'ativo', 51.08, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-62ff476ef6', 'REF-54108', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2632', 'Diego Solicitacao', 'ativo', 456.32, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-62ff476ef6', 'REF-44632', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4734', 'Elena Solicitacao', 'concluido', 27.34, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-62ff476ef6', 'REF-51734', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-8094', 'Fábio Solicitacao', 'concluido', 60.94, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-62ff476ef6', 'REF-55094', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9032', 'Gisele Solicitacao', 'ativo', 80.32, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-62ff476ef6', 'REF-07032', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8549', 'Hugo Solicitacao', 'pendente', 155.49, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-62ff476ef6', 'REF-64549', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-6640', 'Ana Aprovacao', 'ativo', 26.4, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-62ff476ef6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8200', 'Bruno Aprovacao', 'ativo', 292.0, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-62ff476ef6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7132', 'Carla Aprovacao', 'ativo', 111.32, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-62ff476ef6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3342', 'Diego Aprovacao', 'concluido', 123.42, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-62ff476ef6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6148', 'Elena Aprovacao', 'ativo', 11.48, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-62ff476ef6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2336', 'Fábio Aprovacao', 'ativo', 463.36, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-62ff476ef6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7252', 'Gisele Aprovacao', 'ativo', 32.52, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-62ff476ef6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5177', 'Hugo Aprovacao', 'pendente', 361.77, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-62ff476ef6');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4504', 'Ana Anexo', 'ativo', 145.04, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-62ff476ef6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8718', 'Bruno Anexo', 'concluido', 357.18, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-62ff476ef6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5901', 'Carla Anexo', 'pendente', 509.01, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-62ff476ef6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8425', 'Diego Anexo', 'pendente', 194.25, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-62ff476ef6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5649', 'Elena Anexo', 'pendente', 366.49, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-62ff476ef6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1900', 'Fábio Anexo', 'ativo', 49.0, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-62ff476ef6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8232', 'Gisele Anexo', 'ativo', 192.32, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-62ff476ef6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4335', 'Hugo Anexo', 'cancelado', 93.35, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-62ff476ef6');
