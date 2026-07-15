-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b9480e6032
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-5788', 'Ana Reembolso', 'ativo', 37.88, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-b9480e6032');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-2100', 'Bruno Reembolso', 'ativo', 111.0, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-b9480e6032');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-1803', 'Carla Reembolso', 'cancelado', 28.03, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-b9480e6032');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-4506', 'Diego Reembolso', 'concluido', 145.06, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-b9480e6032');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-1038', 'Elena Reembolso', 'concluido', 20.38, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-b9480e6032');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-3357', 'Fábio Reembolso', 'pendente', 383.57, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-b9480e6032');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-6055', 'Gisele Reembolso', 'cancelado', 380.55, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-b9480e6032');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-4534', 'Hugo Reembolso', 'concluido', 45.34, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-b9480e6032');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-8420', 'Ana Despesa', 'ativo', 174.2, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-b9480e6032');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-7218', 'Bruno Despesa', 'concluido', 472.18, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-b9480e6032');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-4145', 'Carla Despesa', 'pendente', 61.45, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-b9480e6032');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-9837', 'Diego Despesa', 'pendente', 368.37, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-b9480e6032');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-3620', 'Elena Despesa', 'ativo', 126.2, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-b9480e6032');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-4146', 'Fábio Despesa', 'concluido', 91.46, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-b9480e6032');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-4454', 'Gisele Despesa', 'concluido', 114.54, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-b9480e6032');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-8163', 'Hugo Despesa', 'cancelado', 381.63, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-b9480e6032');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4635', 'Ana Colaborador', 'cancelado', 496.35, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b9480e6032', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5644', 'Bruno Colaborador', 'ativo', 506.44, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b9480e6032', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5505', 'Carla Colaborador', 'pendente', 135.05, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b9480e6032', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3665', 'Diego Colaborador', 'pendente', 216.65, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b9480e6032', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8384', 'Elena Colaborador', 'ativo', 493.84, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b9480e6032', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2597', 'Fábio Colaborador', 'pendente', 325.97, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b9480e6032', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1420', 'Gisele Colaborador', 'ativo', 414.2, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b9480e6032', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9676', 'Hugo Colaborador', 'ativo', 316.76, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b9480e6032', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3065', 'Ana Centro', 'pendente', 30.65, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-b9480e6032');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2419', 'Bruno Centro', 'cancelado', 24.19, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-b9480e6032');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5692', 'Carla Centro', 'ativo', 506.92, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-b9480e6032');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9590', 'Diego Centro', 'concluido', 105.9, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-b9480e6032');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4147', 'Elena Centro', 'cancelado', 491.47, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-b9480e6032');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2664', 'Fábio Centro', 'ativo', 206.64, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-b9480e6032');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4333', 'Gisele Centro', 'pendente', 243.33, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-b9480e6032');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9295', 'Hugo Centro', 'cancelado', 472.95, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-b9480e6032');
