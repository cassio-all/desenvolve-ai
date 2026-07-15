-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b960db9053
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1115', 'Ana Colaborador', 'cancelado', 241.15, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b960db9053', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4439', 'Bruno Colaborador', 'cancelado', 374.39, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b960db9053', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7491', 'Carla Colaborador', 'cancelado', 324.91, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b960db9053', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2817', 'Diego Colaborador', 'pendente', 38.17, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b960db9053', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5335', 'Elena Colaborador', 'cancelado', 123.35, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b960db9053', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8991', 'Fábio Colaborador', 'cancelado', 289.91, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b960db9053', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4700', 'Gisele Colaborador', 'ativo', 327.0, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b960db9053', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7556', 'Hugo Colaborador', 'ativo', 225.56, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b960db9053', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6907', 'Ana Solicitacao', 'cancelado', 229.07, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-b960db9053', 'REF-71907', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1074', 'Bruno Solicitacao', 'concluido', 450.74, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-b960db9053', 'REF-44074', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7054', 'Carla Solicitacao', 'concluido', 230.54, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-b960db9053', 'REF-72054', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4265', 'Diego Solicitacao', 'pendente', 362.65, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-b960db9053', 'REF-35265', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7178', 'Elena Solicitacao', 'concluido', 491.78, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-b960db9053', 'REF-48178', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4381', 'Fábio Solicitacao', 'pendente', 253.81, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-b960db9053', 'REF-74381', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5836', 'Gisele Solicitacao', 'ativo', 298.36, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-b960db9053', 'REF-78836', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5761', 'Hugo Solicitacao', 'pendente', 347.61, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-b960db9053', 'REF-83761', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1166', 'Ana Aprovacao', 'concluido', 71.66, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-b960db9053');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8727', 'Bruno Aprovacao', 'cancelado', 487.27, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-b960db9053');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2529', 'Carla Aprovacao', 'pendente', 455.29, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-b960db9053');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2896', 'Diego Aprovacao', 'ativo', 448.96, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-b960db9053');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-7188', 'Elena Aprovacao', 'ativo', 111.88, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-b960db9053');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2728', 'Fábio Aprovacao', 'ativo', 397.28, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-b960db9053');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-2433', 'Gisele Aprovacao', 'pendente', 294.33, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-b960db9053');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3491', 'Hugo Aprovacao', 'cancelado', 14.91, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-b960db9053');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-7314', 'Ana Anexo', 'concluido', 53.14, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-b960db9053');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1472', 'Bruno Anexo', 'ativo', 314.72, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-b960db9053');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8533', 'Carla Anexo', 'pendente', 55.33, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-b960db9053');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4123', 'Diego Anexo', 'cancelado', 171.23, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-b960db9053');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8758', 'Elena Anexo', 'concluido', 247.58, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-b960db9053');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6050', 'Fábio Anexo', 'concluido', 120.5, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-b960db9053');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1181', 'Gisele Anexo', 'pendente', 381.81, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-b960db9053');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4996', 'Hugo Anexo', 'ativo', 209.96, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-b960db9053');
