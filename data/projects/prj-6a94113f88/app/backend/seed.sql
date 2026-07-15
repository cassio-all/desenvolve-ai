-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-6a94113f88
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6557', 'Ana Nota', 'pendente', 445.57, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-6a94113f88');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9268', 'Bruno Nota', 'ativo', 182.68, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-6a94113f88');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6440', 'Carla Nota', 'ativo', 234.4, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-6a94113f88');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4942', 'Diego Nota', 'concluido', 69.42, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-6a94113f88');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7663', 'Elena Nota', 'cancelado', 296.63, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-6a94113f88');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7838', 'Fábio Nota', 'concluido', 478.38, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-6a94113f88');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5856', 'Gisele Nota', 'ativo', 348.56, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-6a94113f88');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8056', 'Hugo Nota', 'ativo', 380.56, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-6a94113f88');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3272', 'Ana Colaborador', 'ativo', 42.72, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-6a94113f88', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5709', 'Bruno Colaborador', 'pendente', 327.09, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-6a94113f88', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2500', 'Carla Colaborador', 'ativo', 195.0, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-6a94113f88', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6124', 'Diego Colaborador', 'ativo', 101.24, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-6a94113f88', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1870', 'Elena Colaborador', 'concluido', 168.7, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-6a94113f88', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6153', 'Fábio Colaborador', 'pendente', 451.53, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-6a94113f88', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3254', 'Gisele Colaborador', 'concluido', 232.54, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-6a94113f88', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7636', 'Hugo Colaborador', 'ativo', 246.36, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-6a94113f88', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4723', 'Ana Valor', 'cancelado', 187.23, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-6a94113f88');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5644', 'Bruno Valor', 'ativo', 256.44, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-6a94113f88');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5794', 'Carla Valor', 'concluido', 437.94, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-6a94113f88');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9140', 'Diego Valor', 'ativo', 41.4, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-6a94113f88');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5682', 'Elena Valor', 'concluido', 276.82, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-6a94113f88');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4458', 'Fábio Valor', 'concluido', 224.58, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-6a94113f88');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6840', 'Gisele Valor', 'ativo', 438.4, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-6a94113f88');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2947', 'Hugo Valor', 'cancelado', 359.47, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-6a94113f88');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4881', 'Ana Centro', 'pendente', 398.81, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-6a94113f88');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7503', 'Bruno Centro', 'cancelado', 385.03, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-6a94113f88');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9343', 'Carla Centro', 'cancelado', 53.43, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-6a94113f88');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9691', 'Diego Centro', 'cancelado', 486.91, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-6a94113f88');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7110', 'Elena Centro', 'concluido', 131.1, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-6a94113f88');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7437', 'Fábio Centro', 'pendente', 24.37, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-6a94113f88');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6964', 'Gisele Centro', 'ativo', 149.64, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-6a94113f88');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8253', 'Hugo Centro', 'pendente', 172.53, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-6a94113f88');
