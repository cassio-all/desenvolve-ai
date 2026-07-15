-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-512d37f1d7
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1626', 'Ana Colaborador', 'concluido', 46.26, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-512d37f1d7', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3821', 'Bruno Colaborador', 'pendente', 178.21, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-512d37f1d7', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9037', 'Carla Colaborador', 'pendente', 100.37, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-512d37f1d7', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6160', 'Diego Colaborador', 'ativo', 411.6, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-512d37f1d7', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5179', 'Elena Colaborador', 'cancelado', 281.79, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-512d37f1d7', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3790', 'Fábio Colaborador', 'concluido', 327.9, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-512d37f1d7', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1404', 'Gisele Colaborador', 'ativo', 294.04, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-512d37f1d7', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9435', 'Hugo Colaborador', 'cancelado', 374.35, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-512d37f1d7', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4589', 'Ana Solicitacao', 'pendente', 155.89, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-512d37f1d7', 'REF-14589', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2543', 'Bruno Solicitacao', 'cancelado', 55.43, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-512d37f1d7', 'REF-54543', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8246', 'Carla Solicitacao', 'concluido', 392.46, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-512d37f1d7', 'REF-88246', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-5097', 'Diego Solicitacao', 'pendente', 330.97, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-512d37f1d7', 'REF-82097', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3961', 'Elena Solicitacao', 'pendente', 99.61, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-512d37f1d7', 'REF-08961', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-7735', 'Fábio Solicitacao', 'cancelado', 327.35, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-512d37f1d7', 'REF-31735', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5743', 'Gisele Solicitacao', 'cancelado', 127.43, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-512d37f1d7', 'REF-11743', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-3404', 'Hugo Solicitacao', 'ativo', 124.04, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-512d37f1d7', 'REF-11404', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7513', 'Ana Aprovacao', 'pendente', 465.13, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-512d37f1d7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-4092', 'Bruno Aprovacao', 'ativo', 150.92, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-512d37f1d7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3837', 'Carla Aprovacao', 'pendente', 358.37, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-512d37f1d7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-4277', 'Diego Aprovacao', 'pendente', 112.77, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-512d37f1d7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8896', 'Elena Aprovacao', 'ativo', 68.96, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-512d37f1d7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2600', 'Fábio Aprovacao', 'ativo', 96.0, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-512d37f1d7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3079', 'Gisele Aprovacao', 'cancelado', 430.79, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-512d37f1d7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-2009', 'Hugo Aprovacao', 'pendente', 140.09, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-512d37f1d7');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9896', 'Ana Anexo', 'ativo', 68.96, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-512d37f1d7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3729', 'Bruno Anexo', 'pendente', 397.29, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-512d37f1d7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5442', 'Carla Anexo', 'concluido', 254.42, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-512d37f1d7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7878', 'Diego Anexo', 'concluido', 78.78, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-512d37f1d7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5179', 'Elena Anexo', 'cancelado', 51.79, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-512d37f1d7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4343', 'Fábio Anexo', 'cancelado', 133.43, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-512d37f1d7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7260', 'Gisele Anexo', 'ativo', 62.6, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-512d37f1d7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1166', 'Hugo Anexo', 'concluido', 441.66, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-512d37f1d7');
