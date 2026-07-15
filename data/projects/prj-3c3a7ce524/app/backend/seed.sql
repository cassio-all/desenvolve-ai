-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3c3a7ce524
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4596', 'Ana Nota', 'ativo', 475.96, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-3c3a7ce524');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6247', 'Bruno Nota', 'cancelado', 122.47, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-3c3a7ce524');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5138', 'Carla Nota', 'concluido', 351.38, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-3c3a7ce524');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4284', 'Diego Nota', 'ativo', 32.84, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-3c3a7ce524');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6525', 'Elena Nota', 'pendente', 215.25, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-3c3a7ce524');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8578', 'Fábio Nota', 'concluido', 485.78, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-3c3a7ce524');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1139', 'Gisele Nota', 'cancelado', 191.39, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-3c3a7ce524');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3782', 'Hugo Nota', 'concluido', 287.82, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-3c3a7ce524');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9993', 'Ana Colaborador', 'pendente', 29.93, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3c3a7ce524', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8880', 'Bruno Colaborador', 'ativo', 208.8, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3c3a7ce524', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2103', 'Carla Colaborador', 'cancelado', 481.03, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3c3a7ce524', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2538', 'Diego Colaborador', 'concluido', 265.38, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3c3a7ce524', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7140', 'Elena Colaborador', 'ativo', 311.4, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3c3a7ce524', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5154', 'Fábio Colaborador', 'concluido', 361.54, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3c3a7ce524', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3266', 'Gisele Colaborador', 'concluido', 162.66, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3c3a7ce524', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7758', 'Hugo Colaborador', 'concluido', 57.58, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3c3a7ce524', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9946', 'Ana Valor', 'concluido', 139.46, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-3c3a7ce524');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7764', 'Bruno Valor', 'ativo', 357.64, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-3c3a7ce524');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7985', 'Carla Valor', 'pendente', 399.85, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-3c3a7ce524');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2491', 'Diego Valor', 'cancelado', 354.91, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-3c3a7ce524');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3425', 'Elena Valor', 'pendente', 54.25, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-3c3a7ce524');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1221', 'Fábio Valor', 'pendente', 322.21, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-3c3a7ce524');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3547', 'Gisele Valor', 'cancelado', 215.47, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-3c3a7ce524');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9779', 'Hugo Valor', 'cancelado', 387.79, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-3c3a7ce524');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8828', 'Ana Centro', 'ativo', 28.28, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-3c3a7ce524');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1461', 'Bruno Centro', 'pendente', 64.61, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-3c3a7ce524');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2819', 'Carla Centro', 'cancelado', 458.19, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-3c3a7ce524');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8844', 'Diego Centro', 'ativo', 478.44, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-3c3a7ce524');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6103', 'Elena Centro', 'cancelado', 271.03, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-3c3a7ce524');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7153', 'Fábio Centro', 'pendente', 11.53, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-3c3a7ce524');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1881', 'Gisele Centro', 'pendente', 228.81, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-3c3a7ce524');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1238', 'Hugo Centro', 'concluido', 32.38, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-3c3a7ce524');
