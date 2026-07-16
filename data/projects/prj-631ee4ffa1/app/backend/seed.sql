-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-631ee4ffa1
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5659', 'Ana Nota', 'cancelado', 26.59, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-631ee4ffa1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3662', 'Bruno Nota', 'concluido', 366.62, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-631ee4ffa1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7509', 'Carla Nota', 'pendente', 205.09, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-631ee4ffa1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9288', 'Diego Nota', 'ativo', 292.88, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-631ee4ffa1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3051', 'Elena Nota', 'cancelado', 120.51, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-631ee4ffa1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5240', 'Fábio Nota', 'ativo', 122.4, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-631ee4ffa1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3963', 'Gisele Nota', 'cancelado', 19.63, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-631ee4ffa1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1635', 'Hugo Nota', 'cancelado', 106.35, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-631ee4ffa1');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3177', 'Ana Colaborador', 'pendente', 161.77, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-631ee4ffa1', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7681', 'Bruno Colaborador', 'pendente', 216.81, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-631ee4ffa1', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8536', 'Carla Colaborador', 'ativo', 145.36, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-631ee4ffa1', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3299', 'Diego Colaborador', 'cancelado', 192.99, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-631ee4ffa1', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6688', 'Elena Colaborador', 'ativo', 426.88, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-631ee4ffa1', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3728', 'Fábio Colaborador', 'ativo', 307.28, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-631ee4ffa1', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6283', 'Gisele Colaborador', 'cancelado', 232.83, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-631ee4ffa1', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3688', 'Hugo Colaborador', 'ativo', 236.88, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-631ee4ffa1', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5546', 'Ana Valor', 'concluido', 225.46, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-631ee4ffa1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1147', 'Bruno Valor', 'cancelado', 361.47, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-631ee4ffa1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6590', 'Carla Valor', 'concluido', 465.9, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-631ee4ffa1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9217', 'Diego Valor', 'pendente', 392.17, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-631ee4ffa1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8044', 'Elena Valor', 'ativo', 430.44, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-631ee4ffa1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7750', 'Fábio Valor', 'concluido', 307.5, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-631ee4ffa1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9173', 'Gisele Valor', 'pendente', 11.73, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-631ee4ffa1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2365', 'Hugo Valor', 'pendente', 123.65, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-631ee4ffa1');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6411', 'Ana Centro', 'cancelado', 144.11, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-631ee4ffa1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6526', 'Bruno Centro', 'concluido', 415.26, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-631ee4ffa1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5114', 'Carla Centro', 'concluido', 501.14, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-631ee4ffa1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9500', 'Diego Centro', 'ativo', 135.0, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-631ee4ffa1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6588', 'Elena Centro', 'ativo', 225.88, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-631ee4ffa1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8307', 'Fábio Centro', 'cancelado', 333.07, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-631ee4ffa1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6224', 'Gisele Centro', 'ativo', 122.24, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-631ee4ffa1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6400', 'Hugo Centro', 'ativo', 254.0, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-631ee4ffa1');
