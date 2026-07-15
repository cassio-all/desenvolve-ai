-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b5d224e911
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9649', 'Ana Colaborador', 'pendente', 316.49, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b5d224e911', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5034', 'Bruno Colaborador', 'concluido', 420.34, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b5d224e911', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2135', 'Carla Colaborador', 'cancelado', 151.35, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b5d224e911', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9697', 'Diego Colaborador', 'pendente', 316.97, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b5d224e911', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4178', 'Elena Colaborador', 'concluido', 261.78, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b5d224e911', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6427', 'Fábio Colaborador', 'cancelado', 24.27, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b5d224e911', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1428', 'Gisele Colaborador', 'ativo', 34.28, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b5d224e911', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4945', 'Hugo Colaborador', 'pendente', 179.45, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b5d224e911', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2633', 'Ana Solicitacao', 'pendente', 286.33, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-b5d224e911', 'REF-27633', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8281', 'Bruno Solicitacao', 'pendente', 282.81, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-b5d224e911', 'REF-77281', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2153', 'Carla Solicitacao', 'pendente', 471.53, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-b5d224e911', 'REF-46153', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6414', 'Diego Solicitacao', 'concluido', 194.14, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-b5d224e911', 'REF-18414', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-8416', 'Elena Solicitacao', 'ativo', 334.16, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-b5d224e911', 'REF-82416', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4208', 'Fábio Solicitacao', 'ativo', 442.08, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-b5d224e911', 'REF-93208', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4894', 'Gisele Solicitacao', 'concluido', 98.94, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-b5d224e911', 'REF-08894', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7756', 'Hugo Solicitacao', 'ativo', 117.56, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-b5d224e911', 'REF-10756', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1295', 'Ana Aprovacao', 'cancelado', 32.95, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-b5d224e911');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7655', 'Bruno Aprovacao', 'cancelado', 286.55, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-b5d224e911');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2968', 'Carla Aprovacao', 'ativo', 439.68, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-b5d224e911');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3570', 'Diego Aprovacao', 'concluido', 35.7, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-b5d224e911');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6747', 'Elena Aprovacao', 'cancelado', 167.47, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-b5d224e911');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2388', 'Fábio Aprovacao', 'ativo', 193.88, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-b5d224e911');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5234', 'Gisele Aprovacao', 'concluido', 372.34, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-b5d224e911');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7327', 'Hugo Aprovacao', 'cancelado', 383.27, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-b5d224e911');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6243', 'Ana Anexo', 'cancelado', 352.43, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-b5d224e911');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8990', 'Bruno Anexo', 'concluido', 309.9, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-b5d224e911');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8075', 'Carla Anexo', 'cancelado', 20.75, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-b5d224e911');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8100', 'Diego Anexo', 'ativo', 141.0, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-b5d224e911');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1066', 'Elena Anexo', 'concluido', 220.66, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-b5d224e911');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4163', 'Fábio Anexo', 'cancelado', 401.63, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-b5d224e911');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3069', 'Gisele Anexo', 'pendente', 40.69, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-b5d224e911');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7945', 'Hugo Anexo', 'pendente', 509.45, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-b5d224e911');
