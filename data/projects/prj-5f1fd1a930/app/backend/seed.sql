-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-5f1fd1a930
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6530', 'Ana Nota', 'concluido', 35.3, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-5f1fd1a930');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7987', 'Bruno Nota', 'cancelado', 419.87, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-5f1fd1a930');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1542', 'Carla Nota', 'concluido', 145.42, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-5f1fd1a930');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7695', 'Diego Nota', 'cancelado', 56.95, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-5f1fd1a930');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9313', 'Elena Nota', 'pendente', 353.13, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-5f1fd1a930');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3501', 'Fábio Nota', 'pendente', 335.01, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-5f1fd1a930');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7932', 'Gisele Nota', 'ativo', 179.32, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-5f1fd1a930');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4566', 'Hugo Nota', 'concluido', 15.66, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-5f1fd1a930');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4154', 'Ana Colaborador', 'concluido', 461.54, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-5f1fd1a930', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9102', 'Bruno Colaborador', 'concluido', 151.02, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-5f1fd1a930', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4889', 'Carla Colaborador', 'pendente', 88.89, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-5f1fd1a930', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5572', 'Diego Colaborador', 'ativo', 385.72, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-5f1fd1a930', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1343', 'Elena Colaborador', 'cancelado', 383.43, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-5f1fd1a930', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1249', 'Fábio Colaborador', 'pendente', 242.49, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-5f1fd1a930', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6028', 'Gisele Colaborador', 'ativo', 180.28, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-5f1fd1a930', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3492', 'Hugo Colaborador', 'ativo', 504.92, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-5f1fd1a930', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7424', 'Ana Valor', 'ativo', 334.24, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-5f1fd1a930');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9376', 'Bruno Valor', 'ativo', 503.76, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-5f1fd1a930');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8148', 'Carla Valor', 'ativo', 311.48, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-5f1fd1a930');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6551', 'Diego Valor', 'cancelado', 295.51, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-5f1fd1a930');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1235', 'Elena Valor', 'cancelado', 52.35, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-5f1fd1a930');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1327', 'Fábio Valor', 'cancelado', 83.27, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-5f1fd1a930');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3305', 'Gisele Valor', 'pendente', 93.05, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-5f1fd1a930');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1776', 'Hugo Valor', 'ativo', 157.76, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-5f1fd1a930');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8316', 'Ana Centro', 'ativo', 373.16, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-5f1fd1a930');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3211', 'Bruno Centro', 'cancelado', 52.11, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-5f1fd1a930');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5568', 'Carla Centro', 'ativo', 165.68, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-5f1fd1a930');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2773', 'Diego Centro', 'pendente', 97.73, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-5f1fd1a930');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2280', 'Elena Centro', 'ativo', 372.8, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-5f1fd1a930');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4749', 'Fábio Centro', 'pendente', 157.49, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-5f1fd1a930');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8033', 'Gisele Centro', 'pendente', 220.33, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-5f1fd1a930');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1189', 'Hugo Centro', 'pendente', 101.89, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-5f1fd1a930');
