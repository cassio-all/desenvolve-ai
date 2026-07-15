-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-19f39729ff
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1079', 'Ana Colaborador', 'cancelado', 430.79, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-19f39729ff', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5747', 'Bruno Colaborador', 'cancelado', 287.47, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-19f39729ff', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4155', 'Carla Colaborador', 'cancelado', 41.55, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-19f39729ff', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5689', 'Diego Colaborador', 'pendente', 116.89, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-19f39729ff', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6308', 'Elena Colaborador', 'ativo', 123.08, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-19f39729ff', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3837', 'Fábio Colaborador', 'pendente', 238.37, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-19f39729ff', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6851', 'Gisele Colaborador', 'cancelado', 458.51, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-19f39729ff', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2452', 'Hugo Colaborador', 'ativo', 324.52, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-19f39729ff', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5516', 'Ana Solicitacao', 'ativo', 425.16, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-19f39729ff', 'REF-41516', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6744', 'Bruno Solicitacao', 'ativo', 157.44, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-19f39729ff', 'REF-14744', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-9622', 'Carla Solicitacao', 'concluido', 306.22, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-19f39729ff', 'REF-79622', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6160', 'Diego Solicitacao', 'ativo', 301.6, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-19f39729ff', 'REF-29160', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3336', 'Elena Solicitacao', 'ativo', 173.36, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-19f39729ff', 'REF-16336', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6037', 'Fábio Solicitacao', 'pendente', 330.37, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-19f39729ff', 'REF-82037', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2979', 'Gisele Solicitacao', 'cancelado', 29.79, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-19f39729ff', 'REF-51979', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9152', 'Hugo Solicitacao', 'ativo', 451.52, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-19f39729ff', 'REF-44152', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-6687', 'Ana Aprovacao', 'cancelado', 256.87, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-19f39729ff');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3966', 'Bruno Aprovacao', 'concluido', 119.66, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-19f39729ff');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5637', 'Carla Aprovacao', 'pendente', 376.37, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-19f39729ff');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9872', 'Diego Aprovacao', 'ativo', 168.72, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-19f39729ff');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-7099', 'Elena Aprovacao', 'cancelado', 110.99, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-19f39729ff');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9881', 'Fábio Aprovacao', 'pendente', 208.81, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-19f39729ff');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7004', 'Gisele Aprovacao', 'ativo', 60.04, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-19f39729ff');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1332', 'Hugo Aprovacao', 'ativo', 333.32, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-19f39729ff');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1003', 'Ana Anexo', 'cancelado', 170.03, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-19f39729ff');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-9751', 'Bruno Anexo', 'cancelado', 257.51, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-19f39729ff');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-2167', 'Carla Anexo', 'cancelado', 21.67, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-19f39729ff');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4462', 'Diego Anexo', 'concluido', 24.62, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-19f39729ff');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6565', 'Elena Anexo', 'pendente', 175.65, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-19f39729ff');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-8264', 'Fábio Anexo', 'ativo', 352.64, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-19f39729ff');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7633', 'Gisele Anexo', 'pendente', 386.33, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-19f39729ff');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-9511', 'Hugo Anexo', 'cancelado', 285.11, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-19f39729ff');
