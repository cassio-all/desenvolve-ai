-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-956f271726
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7533', 'Ana Colaborador', 'pendente', 465.33, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-956f271726', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9056', 'Bruno Colaborador', 'ativo', 410.56, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-956f271726', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1688', 'Carla Colaborador', 'ativo', 126.88, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-956f271726', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6932', 'Diego Colaborador', 'ativo', 199.32, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-956f271726', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6248', 'Elena Colaborador', 'ativo', 412.48, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-956f271726', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3007', 'Fábio Colaborador', 'cancelado', 210.07, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-956f271726', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1697', 'Gisele Colaborador', 'pendente', 336.97, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-956f271726', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4714', 'Hugo Colaborador', 'concluido', 127.14, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-956f271726', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-8158', 'Ana Solicitacao', 'concluido', 101.58, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-956f271726', 'REF-59158', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6057', 'Bruno Solicitacao', 'pendente', 170.57, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-956f271726', 'REF-16057', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6678', 'Carla Solicitacao', 'concluido', 356.78, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-956f271726', 'REF-34678', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9105', 'Diego Solicitacao', 'pendente', 311.05, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-956f271726', 'REF-30105', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4545', 'Elena Solicitacao', 'pendente', 75.45, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-956f271726', 'REF-06545', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2800', 'Fábio Solicitacao', 'ativo', 368.0, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-956f271726', 'REF-35800', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1095', 'Gisele Solicitacao', 'cancelado', 440.95, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-956f271726', 'REF-93095', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2780', 'Hugo Solicitacao', 'ativo', 497.8, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-956f271726', 'REF-48780', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5253', 'Ana Aprovacao', 'pendente', 292.53, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-956f271726');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2556', 'Bruno Aprovacao', 'ativo', 455.56, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-956f271726');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2475', 'Carla Aprovacao', 'cancelado', 364.75, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-956f271726');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5046', 'Diego Aprovacao', 'concluido', 200.46, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-956f271726');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-7184', 'Elena Aprovacao', 'ativo', 411.84, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-956f271726');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-5400', 'Fábio Aprovacao', 'ativo', 314.0, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-956f271726');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8831', 'Gisele Aprovacao', 'cancelado', 358.31, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-956f271726');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5651', 'Hugo Aprovacao', 'cancelado', 116.51, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-956f271726');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9009', 'Ana Anexo', 'pendente', 280.09, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-956f271726');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1090', 'Bruno Anexo', 'concluido', 430.9, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-956f271726');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4497', 'Carla Anexo', 'pendente', 324.97, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-956f271726');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3395', 'Diego Anexo', 'cancelado', 333.95, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-956f271726');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-7008', 'Elena Anexo', 'ativo', 270.08, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-956f271726');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4124', 'Fábio Anexo', 'ativo', 271.24, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-956f271726');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1031', 'Gisele Anexo', 'cancelado', 20.31, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-956f271726');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7184', 'Hugo Anexo', 'ativo', 341.84, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-956f271726');
