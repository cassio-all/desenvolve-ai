-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7f544da936
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4171', 'Ana Colaborador', 'cancelado', 291.71, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7f544da936', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6418', 'Bruno Colaborador', 'concluido', 84.18, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7f544da936', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8028', 'Carla Colaborador', 'ativo', 420.28, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7f544da936', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1322', 'Diego Colaborador', 'concluido', 63.22, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7f544da936', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8948', 'Elena Colaborador', 'ativo', 239.48, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7f544da936', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3060', 'Fábio Colaborador', 'ativo', 30.6, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7f544da936', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6775', 'Gisele Colaborador', 'cancelado', 467.75, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7f544da936', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1803', 'Hugo Colaborador', 'cancelado', 248.03, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7f544da936', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1901', 'Ana Solicitacao', 'pendente', 499.01, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-7f544da936', 'REF-98901', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8124', 'Bruno Solicitacao', 'ativo', 271.24, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-7f544da936', 'REF-26124', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8329', 'Carla Solicitacao', 'pendente', 273.29, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-7f544da936', 'REF-26329', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8610', 'Diego Solicitacao', 'concluido', 426.1, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-7f544da936', 'REF-91610', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7802', 'Elena Solicitacao', 'concluido', 88.02, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-7f544da936', 'REF-57802', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5696', 'Fábio Solicitacao', 'ativo', 286.96, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-7f544da936', 'REF-27696', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8551', 'Gisele Solicitacao', 'cancelado', 325.51, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-7f544da936', 'REF-81551', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2285', 'Hugo Solicitacao', 'pendente', 272.85, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-7f544da936', 'REF-76285', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-6867', 'Ana Aprovacao', 'cancelado', 318.67, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-7f544da936');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5341', 'Bruno Aprovacao', 'pendente', 33.41, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-7f544da936');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1354', 'Carla Aprovacao', 'concluido', 323.54, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-7f544da936');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5117', 'Diego Aprovacao', 'pendente', 291.17, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-7f544da936');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9318', 'Elena Aprovacao', 'concluido', 343.18, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-7f544da936');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3891', 'Fábio Aprovacao', 'cancelado', 148.91, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-7f544da936');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9291', 'Gisele Aprovacao', 'cancelado', 162.91, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-7f544da936');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3323', 'Hugo Aprovacao', 'cancelado', 453.23, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-7f544da936');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-8007', 'Ana Anexo', 'cancelado', 410.07, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-7f544da936');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8871', 'Bruno Anexo', 'cancelado', 48.71, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-7f544da936');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8683', 'Carla Anexo', 'cancelado', 386.83, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-7f544da936');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6993', 'Diego Anexo', 'pendente', 249.93, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-7f544da936');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1392', 'Elena Anexo', 'ativo', 483.92, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-7f544da936');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7962', 'Fábio Anexo', 'concluido', 19.62, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-7f544da936');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3149', 'Gisele Anexo', 'pendente', 171.49, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-7f544da936');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2998', 'Hugo Anexo', 'concluido', 49.98, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-7f544da936');
