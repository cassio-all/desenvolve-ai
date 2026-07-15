-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7f5a3cd45d
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9340', 'Ana Nota', 'ativo', 443.4, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9907', 'Bruno Nota', 'cancelado', 369.07, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5828', 'Carla Nota', 'ativo', 358.28, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6692', 'Diego Nota', 'ativo', 116.92, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7664', 'Elena Nota', 'ativo', 496.64, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1186', 'Fábio Nota', 'concluido', 81.86, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1031', 'Gisele Nota', 'cancelado', 150.31, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4967', 'Hugo Nota', 'cancelado', 369.67, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5365', 'Ana Colaborador', 'pendente', 253.65, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7f5a3cd45d', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4830', 'Bruno Colaborador', 'concluido', 158.3, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7f5a3cd45d', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3353', 'Carla Colaborador', 'pendente', 23.53, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7f5a3cd45d', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1395', 'Diego Colaborador', 'cancelado', 43.95, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7f5a3cd45d', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7420', 'Elena Colaborador', 'ativo', 424.2, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7f5a3cd45d', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6876', 'Fábio Colaborador', 'ativo', 78.76, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7f5a3cd45d', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9832', 'Gisele Colaborador', 'ativo', 308.32, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7f5a3cd45d', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7678', 'Hugo Colaborador', 'concluido', 126.78, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7f5a3cd45d', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3301', 'Ana Valor', 'pendente', 133.01, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1024', 'Bruno Valor', 'ativo', 490.24, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6527', 'Carla Valor', 'cancelado', 465.27, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3767', 'Diego Valor', 'cancelado', 227.67, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9748', 'Elena Valor', 'ativo', 497.48, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8987', 'Fábio Valor', 'cancelado', 489.87, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6619', 'Gisele Valor', 'cancelado', 56.19, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7043', 'Hugo Valor', 'cancelado', 130.43, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9555', 'Ana Centro', 'cancelado', 15.55, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8327', 'Bruno Centro', 'cancelado', 153.27, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3287', 'Carla Centro', 'cancelado', 162.87, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2392', 'Diego Centro', 'ativo', 173.92, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8756', 'Elena Centro', 'ativo', 477.56, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8671', 'Fábio Centro', 'cancelado', 276.71, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1923', 'Gisele Centro', 'cancelado', 229.23, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5295', 'Hugo Centro', 'cancelado', 172.95, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-7f5a3cd45d');
