-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-6895163a2f
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2381', 'Ana Colaborador', 'pendente', 43.81, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-6895163a2f', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9910', 'Bruno Colaborador', 'concluido', 249.1, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-6895163a2f', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4122', 'Carla Colaborador', 'concluido', 501.22, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-6895163a2f', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2523', 'Diego Colaborador', 'cancelado', 315.23, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-6895163a2f', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6741', 'Elena Colaborador', 'pendente', 507.41, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-6895163a2f', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8218', 'Fábio Colaborador', 'concluido', 42.18, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-6895163a2f', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8185', 'Gisele Colaborador', 'pendente', 441.85, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-6895163a2f', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3100', 'Hugo Colaborador', 'ativo', 271.0, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-6895163a2f', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7019', 'Ana Solicitacao', 'cancelado', 150.19, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-6895163a2f', 'REF-14019', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3382', 'Bruno Solicitacao', 'concluido', 413.82, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-6895163a2f', 'REF-40382', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8102', 'Carla Solicitacao', 'concluido', 431.02, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-6895163a2f', 'REF-42102', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3875', 'Diego Solicitacao', 'cancelado', 118.75, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-6895163a2f', 'REF-60875', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3605', 'Elena Solicitacao', 'pendente', 246.05, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-6895163a2f', 'REF-73605', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5668', 'Fábio Solicitacao', 'ativo', 16.68, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-6895163a2f', 'REF-50668', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4673', 'Gisele Solicitacao', 'pendente', 36.73, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-6895163a2f', 'REF-52673', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5488', 'Hugo Solicitacao', 'ativo', 104.88, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-6895163a2f', 'REF-09488', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2658', 'Ana Aprovacao', 'concluido', 236.58, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-6895163a2f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8733', 'Bruno Aprovacao', 'pendente', 337.33, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-6895163a2f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1458', 'Carla Aprovacao', 'concluido', 454.58, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-6895163a2f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8123', 'Diego Aprovacao', 'cancelado', 271.23, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-6895163a2f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8557', 'Elena Aprovacao', 'pendente', 505.57, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-6895163a2f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-4488', 'Fábio Aprovacao', 'ativo', 454.88, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-6895163a2f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6481', 'Gisele Aprovacao', 'pendente', 14.81, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-6895163a2f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7220', 'Hugo Aprovacao', 'ativo', 52.2, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-6895163a2f');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-7509', 'Ana Anexo', 'pendente', 65.09, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-6895163a2f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8841', 'Bruno Anexo', 'pendente', 88.41, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-6895163a2f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4979', 'Carla Anexo', 'cancelado', 339.79, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-6895163a2f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3667', 'Diego Anexo', 'cancelado', 326.67, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-6895163a2f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6142', 'Elena Anexo', 'concluido', 101.42, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-6895163a2f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4548', 'Fábio Anexo', 'ativo', 225.48, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-6895163a2f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7817', 'Gisele Anexo', 'pendente', 148.17, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-6895163a2f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2640', 'Hugo Anexo', 'ativo', 496.4, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-6895163a2f');
