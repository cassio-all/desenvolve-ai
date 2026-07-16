-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d907e43ff5
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5195', 'Ana Nota', 'cancelado', 431.95, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d907e43ff5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9515', 'Bruno Nota', 'cancelado', 25.15, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d907e43ff5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6216', 'Carla Nota', 'ativo', 82.16, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d907e43ff5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1000', 'Diego Nota', 'ativo', 20.0, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d907e43ff5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4694', 'Elena Nota', 'concluido', 226.94, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d907e43ff5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4618', 'Fábio Nota', 'concluido', 106.18, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d907e43ff5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4979', 'Gisele Nota', 'cancelado', 169.79, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d907e43ff5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2664', 'Hugo Nota', 'ativo', 416.64, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d907e43ff5');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6487', 'Ana Colaborador', 'cancelado', 474.87, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d907e43ff5', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8780', 'Bruno Colaborador', 'ativo', 387.8, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d907e43ff5', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4155', 'Carla Colaborador', 'cancelado', 301.55, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d907e43ff5', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3165', 'Diego Colaborador', 'pendente', 11.65, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d907e43ff5', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9202', 'Elena Colaborador', 'concluido', 12.02, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d907e43ff5', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8170', 'Fábio Colaborador', 'concluido', 401.7, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d907e43ff5', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6002', 'Gisele Colaborador', 'concluido', 250.02, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d907e43ff5', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2650', 'Hugo Colaborador', 'concluido', 506.5, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d907e43ff5', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1542', 'Ana Valor', 'concluido', 145.42, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d907e43ff5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2479', 'Bruno Valor', 'cancelado', 364.79, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d907e43ff5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2529', 'Carla Valor', 'pendente', 355.29, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d907e43ff5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2074', 'Diego Valor', 'concluido', 10.74, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d907e43ff5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4754', 'Elena Valor', 'concluido', 217.54, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d907e43ff5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9506', 'Fábio Valor', 'concluido', 425.06, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d907e43ff5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7729', 'Gisele Valor', 'pendente', 247.29, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d907e43ff5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6740', 'Hugo Valor', 'ativo', 437.4, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d907e43ff5');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3654', 'Ana Centro', 'concluido', 176.54, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d907e43ff5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8687', 'Bruno Centro', 'cancelado', 106.87, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d907e43ff5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8023', 'Carla Centro', 'cancelado', 270.23, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d907e43ff5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4392', 'Diego Centro', 'ativo', 293.92, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d907e43ff5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6213', 'Elena Centro', 'pendente', 472.13, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d907e43ff5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1270', 'Fábio Centro', 'concluido', 82.7, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d907e43ff5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5160', 'Gisele Centro', 'ativo', 11.6, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d907e43ff5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4092', 'Hugo Centro', 'ativo', 290.92, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d907e43ff5');
