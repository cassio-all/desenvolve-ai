-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e9854d2920
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3082', 'Ana Nota', 'concluido', 440.82, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-e9854d2920');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1512', 'Bruno Nota', 'ativo', 395.12, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-e9854d2920');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8197', 'Carla Nota', 'pendente', 41.97, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-e9854d2920');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4072', 'Diego Nota', 'ativo', 370.72, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-e9854d2920');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3757', 'Elena Nota', 'pendente', 137.57, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-e9854d2920');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3236', 'Fábio Nota', 'ativo', 122.36, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-e9854d2920');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9701', 'Gisele Nota', 'pendente', 27.01, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-e9854d2920');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7154', 'Hugo Nota', 'concluido', 201.54, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-e9854d2920');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2211', 'Ana Colaborador', 'cancelado', 312.11, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e9854d2920', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8807', 'Bruno Colaborador', 'cancelado', 248.07, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e9854d2920', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8521', 'Carla Colaborador', 'pendente', 55.21, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e9854d2920', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5607', 'Diego Colaborador', 'cancelado', 176.07, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e9854d2920', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7418', 'Elena Colaborador', 'concluido', 14.18, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e9854d2920', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7915', 'Fábio Colaborador', 'cancelado', 469.15, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e9854d2920', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6824', 'Gisele Colaborador', 'ativo', 28.24, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e9854d2920', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6527', 'Hugo Colaborador', 'cancelado', 55.27, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e9854d2920', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7374', 'Ana Valor', 'concluido', 223.74, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-e9854d2920');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8397', 'Bruno Valor', 'pendente', 343.97, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-e9854d2920');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1654', 'Carla Valor', 'concluido', 416.54, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-e9854d2920');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6411', 'Diego Valor', 'cancelado', 484.11, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-e9854d2920');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1287', 'Elena Valor', 'cancelado', 102.87, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-e9854d2920');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2446', 'Fábio Valor', 'concluido', 374.46, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-e9854d2920');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4769', 'Gisele Valor', 'pendente', 237.69, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-e9854d2920');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5140', 'Hugo Valor', 'ativo', 141.4, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-e9854d2920');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6353', 'Ana Centro', 'pendente', 283.53, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-e9854d2920');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6985', 'Bruno Centro', 'pendente', 369.85, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-e9854d2920');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8845', 'Carla Centro', 'pendente', 488.45, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-e9854d2920');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2261', 'Diego Centro', 'pendente', 342.61, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-e9854d2920');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1716', 'Elena Centro', 'ativo', 37.16, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-e9854d2920');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6838', 'Fábio Centro', 'concluido', 228.38, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-e9854d2920');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1573', 'Gisele Centro', 'pendente', 475.73, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-e9854d2920');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3095', 'Hugo Centro', 'cancelado', 190.95, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-e9854d2920');
