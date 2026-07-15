-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-12ddb95799
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6349', 'Ana Nota', 'pendente', 443.49, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-12ddb95799');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9695', 'Bruno Nota', 'cancelado', 96.95, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-12ddb95799');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2012', 'Carla Nota', 'ativo', 440.12, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-12ddb95799');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8804', 'Diego Nota', 'ativo', 468.04, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-12ddb95799');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7896', 'Elena Nota', 'ativo', 308.96, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-12ddb95799');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6078', 'Fábio Nota', 'concluido', 370.78, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-12ddb95799');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5652', 'Gisele Nota', 'ativo', 236.52, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-12ddb95799');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6564', 'Hugo Nota', 'ativo', 465.64, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-12ddb95799');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1938', 'Ana Colaborador', 'concluido', 19.38, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-12ddb95799', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3440', 'Bruno Colaborador', 'ativo', 444.4, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-12ddb95799', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1879', 'Carla Colaborador', 'cancelado', 168.79, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-12ddb95799', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5889', 'Diego Colaborador', 'pendente', 58.89, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-12ddb95799', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4515', 'Elena Colaborador', 'cancelado', 35.15, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-12ddb95799', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6440', 'Fábio Colaborador', 'ativo', 294.4, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-12ddb95799', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3645', 'Gisele Colaborador', 'pendente', 76.45, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-12ddb95799', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9980', 'Hugo Colaborador', 'ativo', 469.8, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-12ddb95799', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2610', 'Ana Valor', 'concluido', 166.1, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-12ddb95799');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1462', 'Bruno Valor', 'concluido', 294.62, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-12ddb95799');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3724', 'Carla Valor', 'ativo', 487.24, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-12ddb95799');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5097', 'Diego Valor', 'pendente', 400.97, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-12ddb95799');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5361', 'Elena Valor', 'pendente', 93.61, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-12ddb95799');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9597', 'Fábio Valor', 'pendente', 505.97, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-12ddb95799');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9280', 'Gisele Valor', 'ativo', 342.8, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-12ddb95799');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9839', 'Hugo Valor', 'cancelado', 248.39, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-12ddb95799');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7142', 'Ana Centro', 'concluido', 441.42, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-12ddb95799');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2176', 'Bruno Centro', 'ativo', 421.76, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-12ddb95799');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3677', 'Carla Centro', 'pendente', 416.77, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-12ddb95799');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9283', 'Diego Centro', 'cancelado', 222.83, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-12ddb95799');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7579', 'Elena Centro', 'cancelado', 355.79, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-12ddb95799');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2662', 'Fábio Centro', 'concluido', 396.62, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-12ddb95799');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4303', 'Gisele Centro', 'cancelado', 463.03, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-12ddb95799');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2477', 'Hugo Centro', 'pendente', 94.77, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-12ddb95799');
