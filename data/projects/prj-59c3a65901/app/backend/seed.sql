-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-59c3a65901
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1835', 'Ana Nota', 'cancelado', 218.35, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-59c3a65901');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2102', 'Bruno Nota', 'concluido', 31.02, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-59c3a65901');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8824', 'Carla Nota', 'ativo', 18.24, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-59c3a65901');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3993', 'Diego Nota', 'pendente', 229.93, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-59c3a65901');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3939', 'Elena Nota', 'cancelado', 289.39, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-59c3a65901');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3833', 'Fábio Nota', 'pendente', 58.33, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-59c3a65901');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4313', 'Gisele Nota', 'pendente', 333.13, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-59c3a65901');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8849', 'Hugo Nota', 'pendente', 78.49, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-59c3a65901');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7517', 'Ana Colaborador', 'pendente', 305.17, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-59c3a65901', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8179', 'Bruno Colaborador', 'cancelado', 421.79, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-59c3a65901', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5276', 'Carla Colaborador', 'ativo', 412.76, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-59c3a65901', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7492', 'Diego Colaborador', 'ativo', 54.92, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-59c3a65901', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8874', 'Elena Colaborador', 'concluido', 508.74, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-59c3a65901', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2061', 'Fábio Colaborador', 'pendente', 390.61, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-59c3a65901', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5095', 'Gisele Colaborador', 'cancelado', 500.95, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-59c3a65901', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3603', 'Hugo Colaborador', 'cancelado', 106.03, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-59c3a65901', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1292', 'Ana Valor', 'ativo', 422.92, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-59c3a65901');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3936', 'Bruno Valor', 'ativo', 499.36, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-59c3a65901');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4833', 'Carla Valor', 'pendente', 358.33, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-59c3a65901');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3652', 'Diego Valor', 'ativo', 96.52, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-59c3a65901');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8712', 'Elena Valor', 'ativo', 337.12, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-59c3a65901');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3249', 'Fábio Valor', 'pendente', 192.49, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-59c3a65901');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6801', 'Gisele Valor', 'pendente', 118.01, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-59c3a65901');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8358', 'Hugo Valor', 'concluido', 33.58, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-59c3a65901');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6715', 'Ana Centro', 'cancelado', 137.15, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-59c3a65901');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2586', 'Bruno Centro', 'concluido', 105.86, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-59c3a65901');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9458', 'Carla Centro', 'concluido', 84.58, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-59c3a65901');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8210', 'Diego Centro', 'concluido', 292.1, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-59c3a65901');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7167', 'Elena Centro', 'cancelado', 101.67, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-59c3a65901');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7959', 'Fábio Centro', 'cancelado', 19.59, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-59c3a65901');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3714', 'Gisele Centro', 'concluido', 147.14, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-59c3a65901');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8719', 'Hugo Centro', 'cancelado', 277.19, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-59c3a65901');
