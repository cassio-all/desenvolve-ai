-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-dcc6cd8479
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5534', 'Ana Nota', 'concluido', 145.34, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-dcc6cd8479');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7741', 'Bruno Nota', 'pendente', 47.41, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-dcc6cd8479');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3757', 'Carla Nota', 'pendente', 237.57, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-dcc6cd8479');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7861', 'Diego Nota', 'pendente', 318.61, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-dcc6cd8479');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3030', 'Elena Nota', 'concluido', 120.3, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-dcc6cd8479');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9017', 'Fábio Nota', 'pendente', 180.17, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-dcc6cd8479');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9601', 'Gisele Nota', 'pendente', 76.01, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-dcc6cd8479');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1018', 'Hugo Nota', 'concluido', 360.18, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-dcc6cd8479');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9446', 'Ana Colaborador', 'concluido', 24.46, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-dcc6cd8479', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5816', 'Bruno Colaborador', 'ativo', 68.16, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-dcc6cd8479', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7422', 'Carla Colaborador', 'concluido', 364.22, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-dcc6cd8479', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6796', 'Diego Colaborador', 'ativo', 87.96, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-dcc6cd8479', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6477', 'Elena Colaborador', 'pendente', 504.77, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-dcc6cd8479', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6619', 'Fábio Colaborador', 'cancelado', 156.19, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-dcc6cd8479', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5227', 'Gisele Colaborador', 'cancelado', 242.27, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-dcc6cd8479', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1236', 'Hugo Colaborador', 'ativo', 272.36, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-dcc6cd8479', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4226', 'Ana Valor', 'concluido', 12.26, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-dcc6cd8479');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3533', 'Bruno Valor', 'pendente', 465.33, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-dcc6cd8479');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9771', 'Carla Valor', 'cancelado', 437.71, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-dcc6cd8479');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8941', 'Diego Valor', 'pendente', 289.41, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-dcc6cd8479');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7047', 'Elena Valor', 'cancelado', 70.47, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-dcc6cd8479');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9836', 'Fábio Valor', 'ativo', 98.36, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-dcc6cd8479');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9973', 'Gisele Valor', 'pendente', 219.73, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-dcc6cd8479');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4964', 'Hugo Valor', 'ativo', 69.64, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-dcc6cd8479');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8500', 'Ana Centro', 'ativo', 115.0, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-dcc6cd8479');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3700', 'Bruno Centro', 'ativo', 17.0, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-dcc6cd8479');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7110', 'Carla Centro', 'concluido', 191.1, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-dcc6cd8479');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6898', 'Diego Centro', 'concluido', 108.98, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-dcc6cd8479');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2650', 'Elena Centro', 'concluido', 36.5, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-dcc6cd8479');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5629', 'Fábio Centro', 'pendente', 206.29, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-dcc6cd8479');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7784', 'Gisele Centro', 'ativo', 217.84, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-dcc6cd8479');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1893', 'Hugo Centro', 'pendente', 58.93, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-dcc6cd8479');
