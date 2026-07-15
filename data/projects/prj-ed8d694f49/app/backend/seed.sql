-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ed8d694f49
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4656', 'Ana Colaborador', 'ativo', 206.56, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ed8d694f49', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7371', 'Bruno Colaborador', 'cancelado', 293.71, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ed8d694f49', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1391', 'Carla Colaborador', 'cancelado', 193.91, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ed8d694f49', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2976', 'Diego Colaborador', 'ativo', 219.76, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ed8d694f49', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8964', 'Elena Colaborador', 'ativo', 109.64, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ed8d694f49', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5520', 'Fábio Colaborador', 'ativo', 125.2, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ed8d694f49', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5776', 'Gisele Colaborador', 'ativo', 207.76, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ed8d694f49', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2147', 'Hugo Colaborador', 'cancelado', 271.47, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ed8d694f49', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9854', 'Ana Solicitacao', 'concluido', 258.54, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-ed8d694f49', 'REF-24854', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4856', 'Bruno Solicitacao', 'ativo', 198.56, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-ed8d694f49', 'REF-18856', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6094', 'Carla Solicitacao', 'concluido', 470.94, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-ed8d694f49', 'REF-96094', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9967', 'Diego Solicitacao', 'cancelado', 239.67, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-ed8d694f49', 'REF-72967', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7991', 'Elena Solicitacao', 'cancelado', 269.91, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-ed8d694f49', 'REF-75991', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5776', 'Fábio Solicitacao', 'ativo', 317.76, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-ed8d694f49', 'REF-80776', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5481', 'Gisele Solicitacao', 'pendente', 194.81, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-ed8d694f49', 'REF-68481', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8879', 'Hugo Solicitacao', 'cancelado', 408.79, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-ed8d694f49', 'REF-39879', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-4107', 'Ana Aprovacao', 'cancelado', 281.07, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-ed8d694f49');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1896', 'Bruno Aprovacao', 'ativo', 408.96, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-ed8d694f49');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5149', 'Carla Aprovacao', 'pendente', 391.49, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-ed8d694f49');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5506', 'Diego Aprovacao', 'concluido', 495.06, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-ed8d694f49');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4146', 'Elena Aprovacao', 'concluido', 141.46, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-ed8d694f49');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-5162', 'Fábio Aprovacao', 'concluido', 461.62, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-ed8d694f49');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9788', 'Gisele Aprovacao', 'ativo', 27.88, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-ed8d694f49');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7116', 'Hugo Aprovacao', 'ativo', 391.16, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-ed8d694f49');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4071', 'Ana Anexo', 'cancelado', 290.71, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-ed8d694f49');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5653', 'Bruno Anexo', 'pendente', 346.53, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-ed8d694f49');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7417', 'Carla Anexo', 'pendente', 144.17, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-ed8d694f49');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5892', 'Diego Anexo', 'ativo', 328.92, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-ed8d694f49');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5740', 'Elena Anexo', 'ativo', 27.4, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-ed8d694f49');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-8786', 'Fábio Anexo', 'concluido', 97.86, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-ed8d694f49');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5229', 'Gisele Anexo', 'pendente', 322.29, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-ed8d694f49');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4780', 'Hugo Anexo', 'ativo', 297.8, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-ed8d694f49');
