-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-22ccac2f6f
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8894', 'Ana Nota', 'concluido', 488.94, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-22ccac2f6f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3161', 'Bruno Nota', 'pendente', 161.61, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-22ccac2f6f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3101', 'Carla Nota', 'pendente', 271.01, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-22ccac2f6f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4796', 'Diego Nota', 'ativo', 147.96, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-22ccac2f6f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2503', 'Elena Nota', 'cancelado', 405.03, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-22ccac2f6f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2356', 'Fábio Nota', 'ativo', 393.56, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-22ccac2f6f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9291', 'Gisele Nota', 'cancelado', 322.91, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-22ccac2f6f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3924', 'Hugo Nota', 'ativo', 119.24, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-22ccac2f6f');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6756', 'Ana Colaborador', 'ativo', 87.56, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-22ccac2f6f', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1705', 'Bruno Colaborador', 'pendente', 47.05, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-22ccac2f6f', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4486', 'Carla Colaborador', 'concluido', 114.86, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-22ccac2f6f', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9159', 'Diego Colaborador', 'cancelado', 281.59, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-22ccac2f6f', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8729', 'Elena Colaborador', 'pendente', 17.29, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-22ccac2f6f', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5685', 'Fábio Colaborador', 'pendente', 216.85, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-22ccac2f6f', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9777', 'Gisele Colaborador', 'pendente', 137.77, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-22ccac2f6f', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6907', 'Hugo Colaborador', 'cancelado', 249.07, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-22ccac2f6f', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8975', 'Ana Valor', 'cancelado', 229.75, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-22ccac2f6f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4684', 'Bruno Valor', 'ativo', 266.84, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-22ccac2f6f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6764', 'Carla Valor', 'ativo', 77.64, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-22ccac2f6f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9995', 'Diego Valor', 'cancelado', 59.95, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-22ccac2f6f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7387', 'Elena Valor', 'cancelado', 203.87, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-22ccac2f6f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4675', 'Fábio Valor', 'cancelado', 506.75, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-22ccac2f6f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6601', 'Gisele Valor', 'pendente', 176.01, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-22ccac2f6f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2295', 'Hugo Valor', 'cancelado', 402.95, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-22ccac2f6f');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2555', 'Ana Centro', 'cancelado', 135.55, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-22ccac2f6f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8993', 'Bruno Centro', 'pendente', 39.93, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-22ccac2f6f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3904', 'Carla Centro', 'ativo', 509.04, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-22ccac2f6f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6943', 'Diego Centro', 'cancelado', 219.43, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-22ccac2f6f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1955', 'Elena Centro', 'cancelado', 239.55, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-22ccac2f6f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6974', 'Fábio Centro', 'concluido', 199.74, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-22ccac2f6f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6560', 'Gisele Centro', 'ativo', 45.6, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-22ccac2f6f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8720', 'Hugo Centro', 'ativo', 487.2, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-22ccac2f6f');
