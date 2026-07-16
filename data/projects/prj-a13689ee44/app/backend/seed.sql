-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a13689ee44
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6472', 'Ana Nota', 'ativo', 34.72, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-a13689ee44');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7230', 'Bruno Nota', 'concluido', 252.3, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-a13689ee44');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9207', 'Carla Nota', 'cancelado', 302.07, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-a13689ee44');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4705', 'Diego Nota', 'pendente', 497.05, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-a13689ee44');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4017', 'Elena Nota', 'pendente', 290.17, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-a13689ee44');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5743', 'Fábio Nota', 'cancelado', 347.43, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-a13689ee44');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8576', 'Gisele Nota', 'ativo', 305.76, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-a13689ee44');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5073', 'Hugo Nota', 'pendente', 60.73, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-a13689ee44');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2818', 'Ana Colaborador', 'concluido', 258.18, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a13689ee44', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3042', 'Bruno Colaborador', 'concluido', 130.42, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a13689ee44', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9402', 'Carla Colaborador', 'concluido', 394.02, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a13689ee44', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1052', 'Diego Colaborador', 'ativo', 340.52, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a13689ee44', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9094', 'Elena Colaborador', 'concluido', 200.94, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a13689ee44', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8384', 'Fábio Colaborador', 'ativo', 203.84, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a13689ee44', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6410', 'Gisele Colaborador', 'concluido', 164.1, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a13689ee44', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8577', 'Hugo Colaborador', 'pendente', 285.77, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a13689ee44', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1463', 'Ana Valor', 'cancelado', 214.63, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-a13689ee44');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3681', 'Bruno Valor', 'pendente', 186.81, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-a13689ee44');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1038', 'Carla Valor', 'concluido', 330.38, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-a13689ee44');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1199', 'Diego Valor', 'cancelado', 151.99, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-a13689ee44');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4695', 'Elena Valor', 'cancelado', 186.95, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-a13689ee44');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9767', 'Fábio Valor', 'cancelado', 307.67, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-a13689ee44');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8005', 'Gisele Valor', 'pendente', 80.05, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-a13689ee44');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8286', 'Hugo Valor', 'concluido', 12.86, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-a13689ee44');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9994', 'Ana Centro', 'concluido', 79.94, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-a13689ee44');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6374', 'Bruno Centro', 'concluido', 503.74, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-a13689ee44');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5911', 'Carla Centro', 'cancelado', 499.11, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-a13689ee44');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3972', 'Diego Centro', 'ativo', 139.72, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-a13689ee44');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4227', 'Elena Centro', 'cancelado', 232.27, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-a13689ee44');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3346', 'Fábio Centro', 'concluido', 193.46, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-a13689ee44');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8248', 'Gisele Centro', 'ativo', 402.48, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-a13689ee44');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2010', 'Hugo Centro', 'concluido', 170.1, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-a13689ee44');
