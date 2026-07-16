-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-f2b1a92907
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1021', 'Ana Nota', 'pendente', 360.21, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-f2b1a92907');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1436', 'Bruno Nota', 'ativo', 284.36, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-f2b1a92907');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5127', 'Carla Nota', 'cancelado', 121.27, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-f2b1a92907');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2307', 'Diego Nota', 'cancelado', 423.07, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-f2b1a92907');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6646', 'Elena Nota', 'concluido', 206.46, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-f2b1a92907');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4040', 'Fábio Nota', 'ativo', 120.4, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-f2b1a92907');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2413', 'Gisele Nota', 'pendente', 304.13, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-f2b1a92907');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2096', 'Hugo Nota', 'ativo', 80.96, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-f2b1a92907');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9652', 'Ana Colaborador', 'ativo', 316.52, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-f2b1a92907', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4730', 'Bruno Colaborador', 'concluido', 277.3, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-f2b1a92907', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9325', 'Carla Colaborador', 'pendente', 43.25, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-f2b1a92907', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1347', 'Diego Colaborador', 'cancelado', 63.47, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-f2b1a92907', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8337', 'Elena Colaborador', 'pendente', 433.37, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-f2b1a92907', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2500', 'Fábio Colaborador', 'ativo', 175.0, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-f2b1a92907', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2884', 'Gisele Colaborador', 'ativo', 328.84, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-f2b1a92907', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4428', 'Hugo Colaborador', 'ativo', 424.28, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-f2b1a92907', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1186', 'Ana Valor', 'concluido', 151.86, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-f2b1a92907');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9392', 'Bruno Valor', 'ativo', 423.92, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-f2b1a92907');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2964', 'Carla Valor', 'ativo', 159.64, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-f2b1a92907');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7426', 'Diego Valor', 'concluido', 104.26, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-f2b1a92907');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1422', 'Elena Valor', 'concluido', 194.22, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-f2b1a92907');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9981', 'Fábio Valor', 'pendente', 409.81, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-f2b1a92907');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7443', 'Gisele Valor', 'cancelado', 494.43, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-f2b1a92907');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3628', 'Hugo Valor', 'ativo', 356.28, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-f2b1a92907');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8376', 'Ana Centro', 'ativo', 273.76, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-f2b1a92907');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3378', 'Bruno Centro', 'concluido', 223.78, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-f2b1a92907');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1719', 'Carla Centro', 'cancelado', 417.19, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-f2b1a92907');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6566', 'Diego Centro', 'concluido', 45.66, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-f2b1a92907');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5655', 'Elena Centro', 'cancelado', 476.55, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-f2b1a92907');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6178', 'Fábio Centro', 'concluido', 201.78, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-f2b1a92907');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5351', 'Gisele Centro', 'cancelado', 383.51, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-f2b1a92907');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4628', 'Hugo Centro', 'ativo', 396.28, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-f2b1a92907');
