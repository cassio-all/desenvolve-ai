-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-04279b1463
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8209', 'Ana Colaborador', 'pendente', 292.09, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-04279b1463', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8273', 'Bruno Colaborador', 'pendente', 462.73, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-04279b1463', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6377', 'Carla Colaborador', 'pendente', 373.77, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-04279b1463', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3357', 'Diego Colaborador', 'pendente', 233.57, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-04279b1463', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4876', 'Elena Colaborador', 'ativo', 478.76, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-04279b1463', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4762', 'Fábio Colaborador', 'concluido', 27.62, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-04279b1463', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4391', 'Gisele Colaborador', 'cancelado', 83.91, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-04279b1463', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9308', 'Hugo Colaborador', 'ativo', 123.08, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-04279b1463', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7579', 'Ana Solicitacao', 'cancelado', 75.79, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-04279b1463', 'REF-56579', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2388', 'Bruno Solicitacao', 'ativo', 433.88, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-04279b1463', 'REF-42388', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-4719', 'Carla Solicitacao', 'cancelado', 187.19, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-04279b1463', 'REF-67719', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4119', 'Diego Solicitacao', 'cancelado', 421.19, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-04279b1463', 'REF-91119', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4695', 'Elena Solicitacao', 'cancelado', 506.95, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-04279b1463', 'REF-99695', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-3289', 'Fábio Solicitacao', 'pendente', 292.89, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-04279b1463', 'REF-78289', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2015', 'Gisele Solicitacao', 'cancelado', 170.15, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-04279b1463', 'REF-16015', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7377', 'Hugo Solicitacao', 'pendente', 183.77, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-04279b1463', 'REF-17377', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8328', 'Ana Aprovacao', 'ativo', 33.28, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-04279b1463');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3968', 'Bruno Aprovacao', 'ativo', 179.68, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-04279b1463');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1433', 'Carla Aprovacao', 'pendente', 394.33, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-04279b1463');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3650', 'Diego Aprovacao', 'concluido', 26.5, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-04279b1463');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4529', 'Elena Aprovacao', 'pendente', 425.29, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-04279b1463');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1939', 'Fábio Aprovacao', 'cancelado', 409.39, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-04279b1463');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7979', 'Gisele Aprovacao', 'cancelado', 99.79, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-04279b1463');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3900', 'Hugo Aprovacao', 'ativo', 459.0, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-04279b1463');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6432', 'Ana Anexo', 'ativo', 14.32, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-04279b1463');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4487', 'Bruno Anexo', 'cancelado', 454.87, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-04279b1463');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-9633', 'Carla Anexo', 'pendente', 466.33, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-04279b1463');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6222', 'Diego Anexo', 'concluido', 462.22, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-04279b1463');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1619', 'Elena Anexo', 'cancelado', 46.19, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-04279b1463');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-9275', 'Fábio Anexo', 'cancelado', 142.75, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-04279b1463');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3734', 'Gisele Anexo', 'concluido', 287.34, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-04279b1463');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1865', 'Hugo Anexo', 'pendente', 18.65, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-04279b1463');
