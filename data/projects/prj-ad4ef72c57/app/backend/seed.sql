-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ad4ef72c57
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4995', 'Ana Nota', 'cancelado', 239.95, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-ad4ef72c57');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1359', 'Bruno Nota', 'cancelado', 33.59, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-ad4ef72c57');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8215', 'Carla Nota', 'cancelado', 412.15, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-ad4ef72c57');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4813', 'Diego Nota', 'pendente', 388.13, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-ad4ef72c57');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6654', 'Elena Nota', 'concluido', 296.54, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-ad4ef72c57');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4896', 'Fábio Nota', 'ativo', 418.96, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-ad4ef72c57');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5601', 'Gisele Nota', 'pendente', 436.01, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-ad4ef72c57');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7244', 'Hugo Nota', 'ativo', 142.44, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-ad4ef72c57');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8390', 'Ana Colaborador', 'concluido', 483.9, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ad4ef72c57', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4664', 'Bruno Colaborador', 'ativo', 66.64, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ad4ef72c57', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2631', 'Carla Colaborador', 'cancelado', 366.31, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ad4ef72c57', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7661', 'Diego Colaborador', 'pendente', 356.61, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ad4ef72c57', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9799', 'Elena Colaborador', 'cancelado', 347.99, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ad4ef72c57', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5814', 'Fábio Colaborador', 'concluido', 208.14, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ad4ef72c57', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2794', 'Gisele Colaborador', 'concluido', 277.94, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ad4ef72c57', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1678', 'Hugo Colaborador', 'concluido', 66.78, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ad4ef72c57', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7326', 'Ana Valor', 'concluido', 83.26, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-ad4ef72c57');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7035', 'Bruno Valor', 'cancelado', 110.35, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-ad4ef72c57');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6699', 'Carla Valor', 'cancelado', 276.99, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-ad4ef72c57');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8228', 'Diego Valor', 'ativo', 332.28, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-ad4ef72c57');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2226', 'Elena Valor', 'concluido', 72.26, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-ad4ef72c57');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4138', 'Fábio Valor', 'concluido', 381.38, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-ad4ef72c57');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5509', 'Gisele Valor', 'pendente', 75.09, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-ad4ef72c57');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7490', 'Hugo Valor', 'concluido', 274.9, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-ad4ef72c57');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8471', 'Ana Centro', 'cancelado', 74.71, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-ad4ef72c57');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9497', 'Bruno Centro', 'pendente', 304.97, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-ad4ef72c57');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7339', 'Carla Centro', 'cancelado', 463.39, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-ad4ef72c57');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9676', 'Diego Centro', 'ativo', 386.76, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-ad4ef72c57');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4275', 'Elena Centro', 'cancelado', 332.75, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-ad4ef72c57');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3798', 'Fábio Centro', 'concluido', 167.98, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-ad4ef72c57');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6343', 'Gisele Centro', 'cancelado', 233.43, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-ad4ef72c57');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9818', 'Hugo Centro', 'concluido', 288.18, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-ad4ef72c57');
