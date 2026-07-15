-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a52c9d791b
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5572', 'Ana Nota', 'ativo', 15.72, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-a52c9d791b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4391', 'Bruno Nota', 'cancelado', 403.91, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-a52c9d791b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6801', 'Carla Nota', 'pendente', 248.01, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-a52c9d791b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1025', 'Diego Nota', 'pendente', 180.25, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-a52c9d791b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1204', 'Elena Nota', 'ativo', 212.04, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-a52c9d791b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6728', 'Fábio Nota', 'ativo', 487.28, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-a52c9d791b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9272', 'Gisele Nota', 'ativo', 212.72, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-a52c9d791b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8141', 'Hugo Nota', 'pendente', 121.41, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-a52c9d791b');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9147', 'Ana Colaborador', 'cancelado', 101.47, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a52c9d791b', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7907', 'Bruno Colaborador', 'cancelado', 489.07, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a52c9d791b', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1933', 'Carla Colaborador', 'pendente', 409.33, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a52c9d791b', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8225', 'Diego Colaborador', 'pendente', 312.25, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a52c9d791b', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9585', 'Elena Colaborador', 'pendente', 185.85, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a52c9d791b', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7655', 'Fábio Colaborador', 'cancelado', 156.55, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a52c9d791b', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7275', 'Gisele Colaborador', 'cancelado', 182.75, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a52c9d791b', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2005', 'Hugo Colaborador', 'pendente', 380.05, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a52c9d791b', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4596', 'Ana Valor', 'ativo', 415.96, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-a52c9d791b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9455', 'Bruno Valor', 'cancelado', 134.55, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-a52c9d791b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5450', 'Carla Valor', 'concluido', 334.5, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-a52c9d791b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7719', 'Diego Valor', 'cancelado', 327.19, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-a52c9d791b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5222', 'Elena Valor', 'concluido', 492.22, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-a52c9d791b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2586', 'Fábio Valor', 'concluido', 395.86, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-a52c9d791b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6041', 'Gisele Valor', 'pendente', 410.41, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-a52c9d791b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7377', 'Hugo Valor', 'pendente', 443.77, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-a52c9d791b');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1682', 'Ana Centro', 'concluido', 476.82, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-a52c9d791b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8784', 'Bruno Centro', 'ativo', 167.84, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-a52c9d791b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1865', 'Carla Centro', 'pendente', 298.65, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-a52c9d791b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2707', 'Diego Centro', 'cancelado', 27.07, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-a52c9d791b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3006', 'Elena Centro', 'concluido', 50.06, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-a52c9d791b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4074', 'Fábio Centro', 'concluido', 150.74, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-a52c9d791b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9244', 'Gisele Centro', 'ativo', 482.44, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-a52c9d791b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9995', 'Hugo Centro', 'cancelado', 179.95, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-a52c9d791b');
