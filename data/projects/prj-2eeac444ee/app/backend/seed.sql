-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2eeac444ee
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4434', 'Ana Colaborador', 'concluido', 484.34, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-2eeac444ee', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8250', 'Bruno Colaborador', 'concluido', 142.5, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-2eeac444ee', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6592', 'Carla Colaborador', 'ativo', 175.92, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-2eeac444ee', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4690', 'Diego Colaborador', 'concluido', 226.9, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-2eeac444ee', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3688', 'Elena Colaborador', 'ativo', 216.88, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-2eeac444ee', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8870', 'Fábio Colaborador', 'concluido', 268.7, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-2eeac444ee', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9091', 'Gisele Colaborador', 'cancelado', 220.91, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-2eeac444ee', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4878', 'Hugo Colaborador', 'concluido', 48.78, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-2eeac444ee', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4680', 'Ana Solicitacao', 'ativo', 426.8, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-2eeac444ee', 'REF-41680', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5903', 'Bruno Solicitacao', 'cancelado', 339.03, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-2eeac444ee', 'REF-82903', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1879', 'Carla Solicitacao', 'cancelado', 258.79, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-2eeac444ee', 'REF-24879', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-5700', 'Diego Solicitacao', 'ativo', 477.0, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-2eeac444ee', 'REF-96700', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3373', 'Elena Solicitacao', 'pendente', 53.73, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-2eeac444ee', 'REF-54373', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1221', 'Fábio Solicitacao', 'pendente', 22.21, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-2eeac444ee', 'REF-01221', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8859', 'Gisele Solicitacao', 'cancelado', 68.59, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-2eeac444ee', 'REF-55859', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-3055', 'Hugo Solicitacao', 'cancelado', 10.55, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-2eeac444ee', 'REF-50055', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9106', 'Ana Aprovacao', 'concluido', 131.06, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-2eeac444ee');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2584', 'Bruno Aprovacao', 'ativo', 275.84, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-2eeac444ee');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4945', 'Carla Aprovacao', 'pendente', 359.45, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-2eeac444ee');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9028', 'Diego Aprovacao', 'ativo', 180.28, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-2eeac444ee');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2010', 'Elena Aprovacao', 'concluido', 160.1, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-2eeac444ee');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-4016', 'Fábio Aprovacao', 'ativo', 210.16, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-2eeac444ee');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5168', 'Gisele Aprovacao', 'ativo', 391.68, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-2eeac444ee');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7853', 'Hugo Aprovacao', 'pendente', 58.53, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-2eeac444ee');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1345', 'Ana Anexo', 'pendente', 73.45, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-2eeac444ee');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4568', 'Bruno Anexo', 'ativo', 255.68, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-2eeac444ee');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-3445', 'Carla Anexo', 'pendente', 284.45, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-2eeac444ee');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4105', 'Diego Anexo', 'pendente', 451.05, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-2eeac444ee');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2826', 'Elena Anexo', 'concluido', 88.26, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-2eeac444ee');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4682', 'Fábio Anexo', 'concluido', 476.82, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-2eeac444ee');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7840', 'Gisele Anexo', 'ativo', 398.4, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-2eeac444ee');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1470', 'Hugo Anexo', 'concluido', 174.7, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-2eeac444ee');
