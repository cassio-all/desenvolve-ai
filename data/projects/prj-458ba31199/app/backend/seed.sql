-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-458ba31199
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7160', 'Ana Colaborador', 'ativo', 491.6, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-458ba31199', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3257', 'Bruno Colaborador', 'pendente', 42.57, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-458ba31199', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4405', 'Carla Colaborador', 'pendente', 264.05, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-458ba31199', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6227', 'Diego Colaborador', 'cancelado', 182.27, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-458ba31199', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5238', 'Elena Colaborador', 'concluido', 212.38, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-458ba31199', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7417', 'Fábio Colaborador', 'pendente', 224.17, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-458ba31199', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5996', 'Gisele Colaborador', 'ativo', 39.96, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-458ba31199', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3619', 'Hugo Colaborador', 'cancelado', 146.19, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-458ba31199', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1866', 'Ana Solicitacao', 'concluido', 148.66, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-458ba31199', 'REF-13866', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2346', 'Bruno Solicitacao', 'concluido', 173.46, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-458ba31199', 'REF-66346', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-4220', 'Carla Solicitacao', 'ativo', 292.2, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-458ba31199', 'REF-28220', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4811', 'Diego Solicitacao', 'cancelado', 478.11, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-458ba31199', 'REF-96811', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9853', 'Elena Solicitacao', 'pendente', 248.53, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-458ba31199', 'REF-23853', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4067', 'Fábio Solicitacao', 'cancelado', 230.67, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-458ba31199', 'REF-22067', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2370', 'Gisele Solicitacao', 'concluido', 73.7, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-458ba31199', 'REF-56370', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7361', 'Hugo Solicitacao', 'pendente', 503.61, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-458ba31199', 'REF-99361', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3220', 'Ana Aprovacao', 'ativo', 132.2, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-458ba31199');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-4084', 'Bruno Aprovacao', 'ativo', 440.84, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-458ba31199');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7089', 'Carla Aprovacao', 'pendente', 320.89, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-458ba31199');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2269', 'Diego Aprovacao', 'pendente', 212.69, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-458ba31199');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4390', 'Elena Aprovacao', 'concluido', 453.9, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-458ba31199');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8112', 'Fábio Aprovacao', 'ativo', 471.12, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-458ba31199');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6277', 'Gisele Aprovacao', 'pendente', 202.77, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-458ba31199');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-2883', 'Hugo Aprovacao', 'cancelado', 398.83, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-458ba31199');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4403', 'Ana Anexo', 'cancelado', 454.03, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-458ba31199');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7542', 'Bruno Anexo', 'concluido', 375.42, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-458ba31199');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8690', 'Carla Anexo', 'concluido', 396.9, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-458ba31199');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1777', 'Diego Anexo', 'pendente', 177.77, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-458ba31199');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8878', 'Elena Anexo', 'concluido', 98.78, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-458ba31199');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-8880', 'Fábio Anexo', 'ativo', 128.8, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-458ba31199');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7471', 'Gisele Anexo', 'cancelado', 134.71, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-458ba31199');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4133', 'Hugo Anexo', 'pendente', 11.33, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-458ba31199');
