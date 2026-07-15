-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-eae71a6405
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8310', 'Ana Colaborador', 'concluido', 363.1, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-eae71a6405', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5069', 'Bruno Colaborador', 'pendente', 440.69, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-eae71a6405', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4894', 'Carla Colaborador', 'concluido', 108.94, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-eae71a6405', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4734', 'Diego Colaborador', 'concluido', 267.34, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-eae71a6405', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3484', 'Elena Colaborador', 'ativo', 34.84, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-eae71a6405', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7992', 'Fábio Colaborador', 'ativo', 439.92, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-eae71a6405', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1840', 'Gisele Colaborador', 'ativo', 68.4, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-eae71a6405', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6095', 'Hugo Colaborador', 'cancelado', 390.95, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-eae71a6405', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5583', 'Ana Solicitacao', 'cancelado', 75.83, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-eae71a6405', 'REF-06583', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7610', 'Bruno Solicitacao', 'concluido', 326.1, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-eae71a6405', 'REF-81610', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-9736', 'Carla Solicitacao', 'ativo', 427.36, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-eae71a6405', 'REF-41736', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2953', 'Diego Solicitacao', 'pendente', 109.53, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-eae71a6405', 'REF-59953', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4476', 'Elena Solicitacao', 'ativo', 24.76, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-eae71a6405', 'REF-51476', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-3299', 'Fábio Solicitacao', 'cancelado', 112.99, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-eae71a6405', 'REF-10299', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1919', 'Gisele Solicitacao', 'cancelado', 409.19, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-eae71a6405', 'REF-39919', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4068', 'Hugo Solicitacao', 'ativo', 210.68, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-eae71a6405', 'REF-70068', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-4569', 'Ana Aprovacao', 'pendente', 355.69, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-eae71a6405');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7650', 'Bruno Aprovacao', 'concluido', 406.5, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-eae71a6405');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9559', 'Carla Aprovacao', 'cancelado', 505.59, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-eae71a6405');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2201', 'Diego Aprovacao', 'pendente', 132.01, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-eae71a6405');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4056', 'Elena Aprovacao', 'ativo', 300.56, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-eae71a6405');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-5047', 'Fábio Aprovacao', 'cancelado', 360.47, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-eae71a6405');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7032', 'Gisele Aprovacao', 'ativo', 450.32, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-eae71a6405');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7677', 'Hugo Aprovacao', 'pendente', 446.77, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-eae71a6405');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2071', 'Ana Anexo', 'cancelado', 50.71, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-eae71a6405');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4383', 'Bruno Anexo', 'cancelado', 303.83, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-eae71a6405');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1067', 'Carla Anexo', 'cancelado', 240.67, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-eae71a6405');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-9375', 'Diego Anexo', 'cancelado', 283.75, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-eae71a6405');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-7149', 'Elena Anexo', 'pendente', 451.49, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-eae71a6405');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-8981', 'Fábio Anexo', 'pendente', 259.81, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-eae71a6405');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4875', 'Gisele Anexo', 'cancelado', 28.75, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-eae71a6405');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3792', 'Hugo Anexo', 'ativo', 207.92, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-eae71a6405');
