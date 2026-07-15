-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-21ebe12a18
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3931', 'Ana Colaborador', 'cancelado', 319.31, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-21ebe12a18', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8331', 'Bruno Colaborador', 'cancelado', 423.31, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-21ebe12a18', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9957', 'Carla Colaborador', 'pendente', 189.57, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-21ebe12a18', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9914', 'Diego Colaborador', 'concluido', 59.14, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-21ebe12a18', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5029', 'Elena Colaborador', 'pendente', 270.29, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-21ebe12a18', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3433', 'Fábio Colaborador', 'pendente', 74.33, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-21ebe12a18', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5635', 'Gisele Colaborador', 'cancelado', 26.35, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-21ebe12a18', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5439', 'Hugo Colaborador', 'cancelado', 404.39, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-21ebe12a18', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3734', 'Ana Solicitacao', 'concluido', 257.34, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-21ebe12a18', 'REF-24734', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7351', 'Bruno Solicitacao', 'cancelado', 293.51, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-21ebe12a18', 'REF-28351', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2416', 'Carla Solicitacao', 'ativo', 454.16, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-21ebe12a18', 'REF-94416', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7493', 'Diego Solicitacao', 'pendente', 144.93, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-21ebe12a18', 'REF-63493', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3016', 'Elena Solicitacao', 'ativo', 480.16, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-21ebe12a18', 'REF-97016', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-3618', 'Fábio Solicitacao', 'concluido', 416.18, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-21ebe12a18', 'REF-40618', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7603', 'Gisele Solicitacao', 'cancelado', 56.03, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-21ebe12a18', 'REF-54603', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9067', 'Hugo Solicitacao', 'cancelado', 10.67, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-21ebe12a18', 'REF-00067', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8205', 'Ana Aprovacao', 'pendente', 302.05, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-21ebe12a18');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3168', 'Bruno Aprovacao', 'ativo', 321.68, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-21ebe12a18');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4920', 'Carla Aprovacao', 'ativo', 29.2, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-21ebe12a18');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7396', 'Diego Aprovacao', 'ativo', 273.96, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-21ebe12a18');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3680', 'Elena Aprovacao', 'ativo', 416.8, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-21ebe12a18');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1959', 'Fábio Aprovacao', 'cancelado', 169.59, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-21ebe12a18');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4877', 'Gisele Aprovacao', 'pendente', 418.77, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-21ebe12a18');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7904', 'Hugo Aprovacao', 'ativo', 429.04, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-21ebe12a18');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5171', 'Ana Anexo', 'cancelado', 461.71, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-21ebe12a18');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6237', 'Bruno Anexo', 'pendente', 162.37, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-21ebe12a18');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5769', 'Carla Anexo', 'pendente', 147.69, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-21ebe12a18');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5836', 'Diego Anexo', 'ativo', 278.36, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-21ebe12a18');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3223', 'Elena Anexo', 'cancelado', 322.23, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-21ebe12a18');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6883', 'Fábio Anexo', 'cancelado', 138.83, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-21ebe12a18');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2431', 'Gisele Anexo', 'cancelado', 384.31, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-21ebe12a18');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5030', 'Hugo Anexo', 'concluido', 120.3, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-21ebe12a18');
