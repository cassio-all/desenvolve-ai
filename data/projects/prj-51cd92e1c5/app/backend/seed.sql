-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-51cd92e1c5
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4147', 'Ana Nota', 'cancelado', 121.47, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-51cd92e1c5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3366', 'Bruno Nota', 'concluido', 283.66, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-51cd92e1c5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7332', 'Carla Nota', 'ativo', 63.32, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-51cd92e1c5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6584', 'Diego Nota', 'ativo', 325.84, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-51cd92e1c5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1196', 'Elena Nota', 'ativo', 171.96, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-51cd92e1c5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1593', 'Fábio Nota', 'pendente', 35.93, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-51cd92e1c5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6036', 'Gisele Nota', 'ativo', 240.36, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-51cd92e1c5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7582', 'Hugo Nota', 'concluido', 485.82, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-51cd92e1c5');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8691', 'Ana Colaborador', 'cancelado', 226.91, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-51cd92e1c5', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2359', 'Bruno Colaborador', 'cancelado', 63.59, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-51cd92e1c5', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4098', 'Carla Colaborador', 'concluido', 380.98, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-51cd92e1c5', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2036', 'Diego Colaborador', 'ativo', 190.36, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-51cd92e1c5', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8173', 'Elena Colaborador', 'pendente', 201.73, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-51cd92e1c5', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7225', 'Fábio Colaborador', 'pendente', 322.25, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-51cd92e1c5', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1863', 'Gisele Colaborador', 'cancelado', 328.63, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-51cd92e1c5', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4632', 'Hugo Colaborador', 'ativo', 286.32, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-51cd92e1c5', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8084', 'Ana Valor', 'ativo', 380.84, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-51cd92e1c5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9493', 'Bruno Valor', 'pendente', 24.93, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-51cd92e1c5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5340', 'Carla Valor', 'ativo', 123.4, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-51cd92e1c5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8287', 'Diego Valor', 'cancelado', 142.87, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-51cd92e1c5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3508', 'Elena Valor', 'ativo', 235.08, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-51cd92e1c5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2667', 'Fábio Valor', 'cancelado', 256.67, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-51cd92e1c5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6118', 'Gisele Valor', 'concluido', 91.18, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-51cd92e1c5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6293', 'Hugo Valor', 'pendente', 352.93, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-51cd92e1c5');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7046', 'Ana Centro', 'concluido', 270.46, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-51cd92e1c5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2687', 'Bruno Centro', 'cancelado', 26.87, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-51cd92e1c5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9600', 'Carla Centro', 'ativo', 326.0, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-51cd92e1c5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9775', 'Diego Centro', 'cancelado', 267.75, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-51cd92e1c5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4784', 'Elena Centro', 'ativo', 117.84, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-51cd92e1c5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2430', 'Fábio Centro', 'concluido', 344.3, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-51cd92e1c5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5298', 'Gisele Centro', 'concluido', 132.98, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-51cd92e1c5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4437', 'Hugo Centro', 'pendente', 64.37, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-51cd92e1c5');
