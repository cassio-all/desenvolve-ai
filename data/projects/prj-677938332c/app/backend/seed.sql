-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-677938332c
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6444', 'Ana Nota', 'ativo', 314.44, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-677938332c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7753', 'Bruno Nota', 'pendente', 77.53, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-677938332c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7979', 'Carla Nota', 'cancelado', 389.79, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-677938332c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2698', 'Diego Nota', 'concluido', 226.98, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-677938332c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5488', 'Elena Nota', 'ativo', 84.88, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-677938332c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9231', 'Fábio Nota', 'cancelado', 472.31, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-677938332c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5569', 'Gisele Nota', 'pendente', 95.69, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-677938332c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7534', 'Hugo Nota', 'concluido', 145.34, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-677938332c');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5981', 'Ana Colaborador', 'pendente', 249.81, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-677938332c', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7164', 'Bruno Colaborador', 'ativo', 281.64, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-677938332c', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8825', 'Carla Colaborador', 'pendente', 328.25, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-677938332c', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2581', 'Diego Colaborador', 'pendente', 155.81, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-677938332c', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2462', 'Elena Colaborador', 'concluido', 404.62, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-677938332c', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4019', 'Fábio Colaborador', 'cancelado', 160.19, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-677938332c', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2502', 'Gisele Colaborador', 'concluido', 345.02, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-677938332c', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3223', 'Hugo Colaborador', 'cancelado', 492.23, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-677938332c', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9946', 'Ana Valor', 'concluido', 99.46, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-677938332c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4143', 'Bruno Valor', 'cancelado', 351.43, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-677938332c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4518', 'Carla Valor', 'concluido', 305.18, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-677938332c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3884', 'Diego Valor', 'ativo', 138.84, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-677938332c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3261', 'Elena Valor', 'pendente', 282.61, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-677938332c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9001', 'Fábio Valor', 'pendente', 140.01, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-677938332c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4584', 'Gisele Valor', 'ativo', 125.84, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-677938332c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8469', 'Hugo Valor', 'pendente', 284.69, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-677938332c');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9100', 'Ana Centro', 'ativo', 501.0, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-677938332c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8371', 'Bruno Centro', 'cancelado', 313.71, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-677938332c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8355', 'Carla Centro', 'cancelado', 63.55, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-677938332c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5880', 'Diego Centro', 'ativo', 468.8, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-677938332c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2083', 'Elena Centro', 'cancelado', 90.83, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-677938332c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3421', 'Fábio Centro', 'pendente', 354.21, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-677938332c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3551', 'Gisele Centro', 'cancelado', 395.51, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-677938332c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7229', 'Hugo Centro', 'pendente', 202.29, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-677938332c');
