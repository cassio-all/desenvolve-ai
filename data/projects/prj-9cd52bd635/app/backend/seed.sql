-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9cd52bd635
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8732', 'Ana Colaborador', 'ativo', 137.32, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9cd52bd635', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4052', 'Bruno Colaborador', 'ativo', 70.52, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9cd52bd635', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5099', 'Carla Colaborador', 'cancelado', 440.99, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9cd52bd635', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2645', 'Diego Colaborador', 'pendente', 486.45, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9cd52bd635', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3606', 'Elena Colaborador', 'concluido', 56.06, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9cd52bd635', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2695', 'Fábio Colaborador', 'cancelado', 356.95, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9cd52bd635', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4381', 'Gisele Colaborador', 'pendente', 13.81, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9cd52bd635', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1273', 'Hugo Colaborador', 'pendente', 222.73, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9cd52bd635', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9768', 'Ana Solicitacao', 'ativo', 147.68, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-9cd52bd635', 'REF-13768', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1272', 'Bruno Solicitacao', 'ativo', 152.72, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-9cd52bd635', 'REF-14272', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2215', 'Carla Solicitacao', 'cancelado', 302.15, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-9cd52bd635', 'REF-29215', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7466', 'Diego Solicitacao', 'concluido', 364.66, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-9cd52bd635', 'REF-35466', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9332', 'Elena Solicitacao', 'ativo', 433.32, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-9cd52bd635', 'REF-42332', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9614', 'Fábio Solicitacao', 'concluido', 206.14, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-9cd52bd635', 'REF-69614', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3379', 'Gisele Solicitacao', 'cancelado', 303.79, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-9cd52bd635', 'REF-29379', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4152', 'Hugo Solicitacao', 'ativo', 71.52, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-9cd52bd635', 'REF-06152', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7333', 'Ana Aprovacao', 'pendente', 403.33, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-9cd52bd635');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8694', 'Bruno Aprovacao', 'concluido', 246.94, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-9cd52bd635');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-8096', 'Carla Aprovacao', 'ativo', 170.96, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-9cd52bd635');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9141', 'Diego Aprovacao', 'pendente', 351.41, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-9cd52bd635');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2592', 'Elena Aprovacao', 'ativo', 105.92, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-9cd52bd635');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1350', 'Fábio Aprovacao', 'concluido', 343.5, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-9cd52bd635');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7220', 'Gisele Aprovacao', 'ativo', 182.2, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-9cd52bd635');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8895', 'Hugo Aprovacao', 'cancelado', 448.95, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-9cd52bd635');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6727', 'Ana Anexo', 'cancelado', 287.27, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-9cd52bd635');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5344', 'Bruno Anexo', 'ativo', 93.44, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-9cd52bd635');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1997', 'Carla Anexo', 'pendente', 329.97, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-9cd52bd635');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4624', 'Diego Anexo', 'ativo', 426.24, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-9cd52bd635');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2825', 'Elena Anexo', 'pendente', 228.25, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-9cd52bd635');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3512', 'Fábio Anexo', 'ativo', 455.12, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-9cd52bd635');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2959', 'Gisele Anexo', 'cancelado', 419.59, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-9cd52bd635');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5408', 'Hugo Anexo', 'ativo', 234.08, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-9cd52bd635');
