-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0dfa0a0692
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7467', 'Ana Nota', 'cancelado', 164.67, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-0dfa0a0692');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4552', 'Bruno Nota', 'ativo', 65.52, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-0dfa0a0692');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4543', 'Carla Nota', 'cancelado', 25.43, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-0dfa0a0692');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6070', 'Diego Nota', 'concluido', 240.7, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-0dfa0a0692');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9321', 'Elena Nota', 'pendente', 433.21, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-0dfa0a0692');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2393', 'Fábio Nota', 'pendente', 43.93, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-0dfa0a0692');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3427', 'Gisele Nota', 'cancelado', 494.27, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-0dfa0a0692');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8503', 'Hugo Nota', 'cancelado', 115.03, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-0dfa0a0692');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4782', 'Ana Colaborador', 'concluido', 217.82, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0dfa0a0692', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1235', 'Bruno Colaborador', 'cancelado', 492.35, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0dfa0a0692', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8289', 'Carla Colaborador', 'pendente', 232.89, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0dfa0a0692', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2442', 'Diego Colaborador', 'concluido', 204.42, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0dfa0a0692', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5397', 'Elena Colaborador', 'pendente', 73.97, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0dfa0a0692', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3911', 'Fábio Colaborador', 'cancelado', 379.11, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0dfa0a0692', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1746', 'Gisele Colaborador', 'concluido', 227.46, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0dfa0a0692', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4651', 'Hugo Colaborador', 'cancelado', 186.51, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0dfa0a0692', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2438', 'Ana Valor', 'concluido', 354.38, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-0dfa0a0692');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6797', 'Bruno Valor', 'pendente', 217.97, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-0dfa0a0692');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1741', 'Carla Valor', 'pendente', 127.41, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-0dfa0a0692');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6427', 'Diego Valor', 'cancelado', 74.27, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-0dfa0a0692');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9550', 'Elena Valor', 'concluido', 145.5, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-0dfa0a0692');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5143', 'Fábio Valor', 'cancelado', 151.43, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-0dfa0a0692');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9847', 'Gisele Valor', 'cancelado', 488.47, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-0dfa0a0692');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1533', 'Hugo Valor', 'pendente', 15.33, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-0dfa0a0692');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2543', 'Ana Centro', 'cancelado', 105.43, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-0dfa0a0692');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9033', 'Bruno Centro', 'pendente', 320.33, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-0dfa0a0692');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6735', 'Carla Centro', 'cancelado', 157.35, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-0dfa0a0692');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2067', 'Diego Centro', 'cancelado', 200.67, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-0dfa0a0692');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6416', 'Elena Centro', 'ativo', 494.16, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-0dfa0a0692');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8193', 'Fábio Centro', 'pendente', 361.93, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-0dfa0a0692');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7652', 'Gisele Centro', 'ativo', 216.52, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-0dfa0a0692');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1534', 'Hugo Centro', 'concluido', 145.34, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-0dfa0a0692');
