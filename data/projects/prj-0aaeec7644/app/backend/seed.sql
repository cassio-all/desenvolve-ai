-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0aaeec7644
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9447', 'Ana Nota', 'cancelado', 284.47, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-0aaeec7644');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5256', 'Bruno Nota', 'ativo', 272.56, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-0aaeec7644');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4816', 'Carla Nota', 'ativo', 18.16, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-0aaeec7644');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1629', 'Diego Nota', 'pendente', 156.29, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-0aaeec7644');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3383', 'Elena Nota', 'cancelado', 413.83, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-0aaeec7644');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1444', 'Fábio Nota', 'ativo', 64.44, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-0aaeec7644');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9809', 'Gisele Nota', 'pendente', 378.09, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-0aaeec7644');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5619', 'Hugo Nota', 'cancelado', 316.19, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-0aaeec7644');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2449', 'Ana Colaborador', 'pendente', 214.49, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0aaeec7644', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9306', 'Bruno Colaborador', 'concluido', 323.06, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0aaeec7644', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3797', 'Carla Colaborador', 'pendente', 437.97, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0aaeec7644', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7040', 'Diego Colaborador', 'ativo', 170.4, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0aaeec7644', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6324', 'Elena Colaborador', 'ativo', 103.24, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0aaeec7644', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2063', 'Fábio Colaborador', 'cancelado', 180.63, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0aaeec7644', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7840', 'Gisele Colaborador', 'ativo', 338.4, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0aaeec7644', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6023', 'Hugo Colaborador', 'cancelado', 190.23, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0aaeec7644', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7796', 'Ana Valor', 'ativo', 277.96, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-0aaeec7644');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4003', 'Bruno Valor', 'cancelado', 400.03, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-0aaeec7644');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5112', 'Carla Valor', 'ativo', 11.12, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-0aaeec7644');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2775', 'Diego Valor', 'cancelado', 107.75, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-0aaeec7644');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7465', 'Elena Valor', 'pendente', 494.65, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-0aaeec7644');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8784', 'Fábio Valor', 'ativo', 387.84, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-0aaeec7644');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4043', 'Gisele Valor', 'cancelado', 190.43, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-0aaeec7644');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5781', 'Hugo Valor', 'pendente', 27.81, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-0aaeec7644');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5970', 'Ana Centro', 'concluido', 29.7, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-0aaeec7644');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2193', 'Bruno Centro', 'pendente', 51.93, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-0aaeec7644');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7294', 'Carla Centro', 'concluido', 322.94, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-0aaeec7644');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1089', 'Diego Centro', 'pendente', 60.89, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-0aaeec7644');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1590', 'Elena Centro', 'concluido', 245.9, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-0aaeec7644');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8201', 'Fábio Centro', 'pendente', 172.01, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-0aaeec7644');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3512', 'Gisele Centro', 'ativo', 125.12, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-0aaeec7644');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2810', 'Hugo Centro', 'concluido', 398.1, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-0aaeec7644');
