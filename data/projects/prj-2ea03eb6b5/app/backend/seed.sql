-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2ea03eb6b5
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8526', 'Ana Nota', 'concluido', 215.26, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6344', 'Bruno Nota', 'ativo', 43.44, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7917', 'Carla Nota', 'pendente', 139.17, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6924', 'Diego Nota', 'ativo', 39.24, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8231', 'Elena Nota', 'cancelado', 432.31, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1147', 'Fábio Nota', 'cancelado', 421.47, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5523', 'Gisele Nota', 'cancelado', 275.23, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7231', 'Hugo Nota', 'cancelado', 302.31, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8665', 'Ana Colaborador', 'pendente', 486.65, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-2ea03eb6b5', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8568', 'Bruno Colaborador', 'ativo', 315.68, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-2ea03eb6b5', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3704', 'Carla Colaborador', 'ativo', 137.04, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-2ea03eb6b5', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1995', 'Diego Colaborador', 'cancelado', 299.95, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-2ea03eb6b5', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5697', 'Elena Colaborador', 'pendente', 116.97, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-2ea03eb6b5', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8483', 'Fábio Colaborador', 'cancelado', 94.83, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-2ea03eb6b5', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9829', 'Gisele Colaborador', 'pendente', 308.29, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-2ea03eb6b5', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9231', 'Hugo Colaborador', 'cancelado', 102.31, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-2ea03eb6b5', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2440', 'Ana Valor', 'ativo', 124.4, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7445', 'Bruno Valor', 'pendente', 464.45, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7172', 'Carla Valor', 'ativo', 301.72, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5523', 'Diego Valor', 'cancelado', 345.23, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6836', 'Elena Valor', 'ativo', 468.36, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2390', 'Fábio Valor', 'concluido', 213.9, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5136', 'Gisele Valor', 'ativo', 131.36, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3769', 'Hugo Valor', 'pendente', 267.69, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7354', 'Ana Centro', 'concluido', 383.54, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1684', 'Bruno Centro', 'ativo', 376.84, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4266', 'Carla Centro', 'concluido', 402.66, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7041', 'Diego Centro', 'pendente', 150.41, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1124', 'Elena Centro', 'ativo', 161.24, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3457', 'Fábio Centro', 'pendente', 114.57, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1503', 'Gisele Centro', 'cancelado', 355.03, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2319', 'Hugo Centro', 'cancelado', 463.19, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-2ea03eb6b5');
