-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-25d42ace6b
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2172', 'Ana Nota', 'ativo', 241.72, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-25d42ace6b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3918', 'Bruno Nota', 'concluido', 209.18, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-25d42ace6b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4156', 'Carla Nota', 'ativo', 251.56, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-25d42ace6b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1685', 'Diego Nota', 'pendente', 76.85, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-25d42ace6b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4232', 'Elena Nota', 'ativo', 332.32, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-25d42ace6b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2023', 'Fábio Nota', 'cancelado', 120.23, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-25d42ace6b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1544', 'Gisele Nota', 'ativo', 425.44, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-25d42ace6b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2384', 'Hugo Nota', 'ativo', 253.84, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-25d42ace6b');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6745', 'Ana Colaborador', 'pendente', 367.45, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-25d42ace6b', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5943', 'Bruno Colaborador', 'cancelado', 299.43, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-25d42ace6b', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2773', 'Carla Colaborador', 'pendente', 447.73, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-25d42ace6b', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3434', 'Diego Colaborador', 'concluido', 274.34, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-25d42ace6b', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1802', 'Elena Colaborador', 'concluido', 468.02, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-25d42ace6b', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4256', 'Fábio Colaborador', 'ativo', 272.56, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-25d42ace6b', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5610', 'Gisele Colaborador', 'concluido', 326.1, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-25d42ace6b', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3640', 'Hugo Colaborador', 'ativo', 426.4, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-25d42ace6b', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5168', 'Ana Valor', 'ativo', 281.68, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-25d42ace6b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9761', 'Bruno Valor', 'pendente', 337.61, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-25d42ace6b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5837', 'Carla Valor', 'pendente', 458.37, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-25d42ace6b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8917', 'Diego Valor', 'pendente', 389.17, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-25d42ace6b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7249', 'Elena Valor', 'pendente', 162.49, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-25d42ace6b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3222', 'Fábio Valor', 'concluido', 32.22, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-25d42ace6b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8533', 'Gisele Valor', 'pendente', 495.33, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-25d42ace6b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1883', 'Hugo Valor', 'cancelado', 468.83, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-25d42ace6b');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2887', 'Ana Centro', 'cancelado', 158.87, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-25d42ace6b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2127', 'Bruno Centro', 'cancelado', 341.27, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-25d42ace6b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5179', 'Carla Centro', 'cancelado', 281.79, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-25d42ace6b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3418', 'Diego Centro', 'concluido', 374.18, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-25d42ace6b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1168', 'Elena Centro', 'ativo', 421.68, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-25d42ace6b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7993', 'Fábio Centro', 'pendente', 139.93, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-25d42ace6b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1351', 'Gisele Centro', 'cancelado', 213.51, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-25d42ace6b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8205', 'Hugo Centro', 'pendente', 392.05, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-25d42ace6b');
