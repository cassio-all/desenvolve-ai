-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a29dfbf06f
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7767', 'Ana Colaborador', 'cancelado', 377.67, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a29dfbf06f', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8008', 'Bruno Colaborador', 'ativo', 40.08, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a29dfbf06f', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2547', 'Carla Colaborador', 'cancelado', 485.47, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a29dfbf06f', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3797', 'Diego Colaborador', 'pendente', 267.97, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a29dfbf06f', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2018', 'Elena Colaborador', 'concluido', 40.18, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a29dfbf06f', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2189', 'Fábio Colaborador', 'pendente', 211.89, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a29dfbf06f', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3138', 'Gisele Colaborador', 'concluido', 271.38, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a29dfbf06f', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6817', 'Hugo Colaborador', 'pendente', 158.17, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a29dfbf06f', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9917', 'Ana Solicitacao', 'pendente', 459.17, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-a29dfbf06f', 'REF-94917', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3202', 'Bruno Solicitacao', 'concluido', 302.02, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-a29dfbf06f', 'REF-29202', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-4350', 'Carla Solicitacao', 'concluido', 183.5, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-a29dfbf06f', 'REF-17350', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1365', 'Diego Solicitacao', 'pendente', 273.65, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-a29dfbf06f', 'REF-26365', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2181', 'Elena Solicitacao', 'pendente', 311.81, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-a29dfbf06f', 'REF-30181', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-8596', 'Fábio Solicitacao', 'ativo', 195.96, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-a29dfbf06f', 'REF-18596', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2338', 'Gisele Solicitacao', 'concluido', 383.38, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-a29dfbf06f', 'REF-87338', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1158', 'Hugo Solicitacao', 'concluido', 411.58, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-a29dfbf06f', 'REF-90158', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-4031', 'Ana Aprovacao', 'cancelado', 320.31, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-a29dfbf06f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8369', 'Bruno Aprovacao', 'pendente', 13.69, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-a29dfbf06f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4607', 'Carla Aprovacao', 'cancelado', 446.07, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-a29dfbf06f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3519', 'Diego Aprovacao', 'cancelado', 15.19, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-a29dfbf06f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9058', 'Elena Aprovacao', 'concluido', 150.58, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-a29dfbf06f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6909', 'Fábio Aprovacao', 'pendente', 119.09, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-a29dfbf06f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-1411', 'Gisele Aprovacao', 'cancelado', 444.11, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-a29dfbf06f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-2469', 'Hugo Aprovacao', 'pendente', 24.69, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-a29dfbf06f');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-7557', 'Ana Anexo', 'pendente', 15.57, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-a29dfbf06f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4057', 'Bruno Anexo', 'pendente', 350.57, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-a29dfbf06f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1554', 'Carla Anexo', 'concluido', 255.54, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-a29dfbf06f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1610', 'Diego Anexo', 'concluido', 176.1, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-a29dfbf06f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6857', 'Elena Anexo', 'pendente', 158.57, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-a29dfbf06f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-9496', 'Fábio Anexo', 'ativo', 184.96, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-a29dfbf06f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8559', 'Gisele Anexo', 'cancelado', 315.59, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-a29dfbf06f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1821', 'Hugo Anexo', 'pendente', 478.21, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-a29dfbf06f');
