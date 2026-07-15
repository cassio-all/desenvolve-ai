-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-25347107c4
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8536', 'Ana Colaborador', 'ativo', 25.36, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-25347107c4', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7227', 'Bruno Colaborador', 'cancelado', 292.27, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-25347107c4', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3946', 'Carla Colaborador', 'concluido', 469.46, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-25347107c4', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3695', 'Diego Colaborador', 'cancelado', 306.95, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-25347107c4', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3202', 'Elena Colaborador', 'concluido', 412.02, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-25347107c4', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4591', 'Fábio Colaborador', 'cancelado', 215.91, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-25347107c4', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3143', 'Gisele Colaborador', 'cancelado', 351.43, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-25347107c4', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5660', 'Hugo Colaborador', 'ativo', 276.6, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-25347107c4', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1524', 'Ana Solicitacao', 'ativo', 375.24, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-25347107c4', 'REF-36524', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4259', 'Bruno Solicitacao', 'cancelado', 242.59, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-25347107c4', 'REF-23259', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7376', 'Carla Solicitacao', 'ativo', 213.76, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-25347107c4', 'REF-70376', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3032', 'Diego Solicitacao', 'ativo', 170.32, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-25347107c4', 'REF-16032', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7630', 'Elena Solicitacao', 'concluido', 336.3, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-25347107c4', 'REF-82630', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5764', 'Fábio Solicitacao', 'ativo', 77.64, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-25347107c4', 'REF-56764', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3461', 'Gisele Solicitacao', 'pendente', 274.61, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-25347107c4', 'REF-76461', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-3343', 'Hugo Solicitacao', 'cancelado', 273.43, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-25347107c4', 'REF-26343', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7106', 'Ana Aprovacao', 'concluido', 171.06, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-25347107c4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7043', 'Bruno Aprovacao', 'cancelado', 490.43, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-25347107c4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1021', 'Carla Aprovacao', 'pendente', 380.21, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-25347107c4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7836', 'Diego Aprovacao', 'ativo', 468.36, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-25347107c4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-7389', 'Elena Aprovacao', 'pendente', 163.89, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-25347107c4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9534', 'Fábio Aprovacao', 'concluido', 95.34, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-25347107c4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8099', 'Gisele Aprovacao', 'cancelado', 430.99, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-25347107c4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7071', 'Hugo Aprovacao', 'cancelado', 330.71, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-25347107c4');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9403', 'Ana Anexo', 'cancelado', 294.03, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-25347107c4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1955', 'Bruno Anexo', 'cancelado', 249.55, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-25347107c4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-3305', 'Carla Anexo', 'pendente', 403.05, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-25347107c4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8348', 'Diego Anexo', 'ativo', 433.48, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-25347107c4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5441', 'Elena Anexo', 'pendente', 144.41, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-25347107c4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2511', 'Fábio Anexo', 'cancelado', 35.11, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-25347107c4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4193', 'Gisele Anexo', 'pendente', 361.93, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-25347107c4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3683', 'Hugo Anexo', 'cancelado', 506.83, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-25347107c4');
