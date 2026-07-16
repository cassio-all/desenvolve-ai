-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2e09b5877f
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9228', 'Ana Nota', 'ativo', 152.28, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-2e09b5877f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4951', 'Bruno Nota', 'cancelado', 69.51, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-2e09b5877f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8077', 'Carla Nota', 'pendente', 90.77, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-2e09b5877f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3868', 'Diego Nota', 'ativo', 468.68, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-2e09b5877f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6318', 'Elena Nota', 'concluido', 283.18, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-2e09b5877f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4825', 'Fábio Nota', 'pendente', 468.25, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-2e09b5877f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1660', 'Gisele Nota', 'ativo', 276.6, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-2e09b5877f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1044', 'Hugo Nota', 'ativo', 30.44, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-2e09b5877f');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1055', 'Ana Colaborador', 'cancelado', 200.55, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-2e09b5877f', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4841', 'Bruno Colaborador', 'pendente', 158.41, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-2e09b5877f', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9066', 'Carla Colaborador', 'concluido', 20.66, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-2e09b5877f', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8814', 'Diego Colaborador', 'concluido', 258.14, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-2e09b5877f', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6052', 'Elena Colaborador', 'ativo', 250.52, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-2e09b5877f', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2709', 'Fábio Colaborador', 'pendente', 477.09, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-2e09b5877f', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8306', 'Gisele Colaborador', 'concluido', 293.06, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-2e09b5877f', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4523', 'Hugo Colaborador', 'cancelado', 215.23, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-2e09b5877f', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7126', 'Ana Valor', 'concluido', 401.26, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-2e09b5877f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6890', 'Bruno Valor', 'concluido', 308.9, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-2e09b5877f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5518', 'Carla Valor', 'concluido', 325.18, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-2e09b5877f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8633', 'Diego Valor', 'pendente', 436.33, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-2e09b5877f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7603', 'Elena Valor', 'cancelado', 166.03, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-2e09b5877f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9479', 'Fábio Valor', 'cancelado', 224.79, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-2e09b5877f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3118', 'Gisele Valor', 'concluido', 21.18, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-2e09b5877f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9136', 'Hugo Valor', 'ativo', 301.36, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-2e09b5877f');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7191', 'Ana Centro', 'cancelado', 231.91, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-2e09b5877f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5460', 'Bruno Centro', 'ativo', 324.6, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-2e09b5877f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2462', 'Carla Centro', 'concluido', 214.62, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-2e09b5877f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5641', 'Diego Centro', 'pendente', 366.41, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-2e09b5877f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3802', 'Elena Centro', 'concluido', 98.02, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-2e09b5877f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9111', 'Fábio Centro', 'cancelado', 21.11, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-2e09b5877f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7483', 'Gisele Centro', 'cancelado', 484.83, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-2e09b5877f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6873', 'Hugo Centro', 'pendente', 98.73, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-2e09b5877f');
