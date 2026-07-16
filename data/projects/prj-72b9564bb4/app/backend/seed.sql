-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-72b9564bb4
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7811', 'Ana Nota', 'cancelado', 178.11, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-72b9564bb4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4753', 'Bruno Nota', 'pendente', 437.53, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-72b9564bb4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8559', 'Carla Nota', 'cancelado', 285.59, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-72b9564bb4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4095', 'Diego Nota', 'cancelado', 490.95, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-72b9564bb4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8272', 'Elena Nota', 'ativo', 52.72, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-72b9564bb4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2145', 'Fábio Nota', 'pendente', 191.45, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-72b9564bb4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7018', 'Gisele Nota', 'concluido', 120.18, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-72b9564bb4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9191', 'Hugo Nota', 'cancelado', 351.91, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-72b9564bb4');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2091', 'Ana Colaborador', 'cancelado', 70.91, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-72b9564bb4', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2841', 'Bruno Colaborador', 'pendente', 478.41, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-72b9564bb4', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7084', 'Carla Colaborador', 'ativo', 110.84, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-72b9564bb4', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2533', 'Diego Colaborador', 'pendente', 365.33, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-72b9564bb4', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1852', 'Elena Colaborador', 'ativo', 168.52, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-72b9564bb4', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7584', 'Fábio Colaborador', 'ativo', 255.84, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-72b9564bb4', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1265', 'Gisele Colaborador', 'pendente', 342.65, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-72b9564bb4', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3208', 'Hugo Colaborador', 'ativo', 322.08, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-72b9564bb4', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1858', 'Ana Valor', 'concluido', 318.58, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-72b9564bb4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7751', 'Bruno Valor', 'cancelado', 327.51, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-72b9564bb4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8643', 'Carla Valor', 'cancelado', 16.43, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-72b9564bb4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9600', 'Diego Valor', 'ativo', 256.0, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-72b9564bb4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5982', 'Elena Valor', 'concluido', 59.82, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-72b9564bb4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8645', 'Fábio Valor', 'pendente', 416.45, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-72b9564bb4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1962', 'Gisele Valor', 'concluido', 19.62, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-72b9564bb4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3067', 'Hugo Valor', 'cancelado', 140.67, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-72b9564bb4');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4179', 'Ana Centro', 'cancelado', 151.79, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-72b9564bb4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5746', 'Bruno Centro', 'concluido', 27.46, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-72b9564bb4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4067', 'Carla Centro', 'cancelado', 320.67, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-72b9564bb4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8644', 'Diego Centro', 'ativo', 96.44, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-72b9564bb4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6810', 'Elena Centro', 'concluido', 388.1, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-72b9564bb4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1530', 'Fábio Centro', 'concluido', 185.3, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-72b9564bb4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7328', 'Gisele Centro', 'ativo', 33.28, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-72b9564bb4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8629', 'Hugo Centro', 'pendente', 306.29, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-72b9564bb4');
