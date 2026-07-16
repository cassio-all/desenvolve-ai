-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4199556558
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5703', 'Ana Nota', 'cancelado', 147.03, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-4199556558');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1162', 'Bruno Nota', 'concluido', 221.62, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-4199556558');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7768', 'Carla Nota', 'ativo', 287.68, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-4199556558');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6163', 'Diego Nota', 'cancelado', 111.63, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-4199556558');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2753', 'Elena Nota', 'pendente', 167.53, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-4199556558');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8869', 'Fábio Nota', 'pendente', 48.69, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-4199556558');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5977', 'Gisele Nota', 'pendente', 289.77, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-4199556558');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1544', 'Hugo Nota', 'ativo', 285.44, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-4199556558');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7863', 'Ana Colaborador', 'cancelado', 148.63, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4199556558', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6853', 'Bruno Colaborador', 'pendente', 368.53, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4199556558', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9294', 'Carla Colaborador', 'concluido', 122.94, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4199556558', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2224', 'Diego Colaborador', 'ativo', 282.24, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4199556558', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2999', 'Elena Colaborador', 'cancelado', 489.99, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4199556558', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8151', 'Fábio Colaborador', 'cancelado', 31.51, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4199556558', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5064', 'Gisele Colaborador', 'ativo', 420.64, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4199556558', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4456', 'Hugo Colaborador', 'ativo', 144.56, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4199556558', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7824', 'Ana Valor', 'ativo', 368.24, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-4199556558');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7640', 'Bruno Valor', 'ativo', 296.4, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-4199556558');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3951', 'Carla Valor', 'cancelado', 39.51, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-4199556558');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1148', 'Diego Valor', 'ativo', 281.48, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-4199556558');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4119', 'Elena Valor', 'cancelado', 411.19, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-4199556558');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7934', 'Fábio Valor', 'concluido', 499.34, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-4199556558');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4757', 'Gisele Valor', 'pendente', 397.57, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-4199556558');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9691', 'Hugo Valor', 'cancelado', 106.91, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-4199556558');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4211', 'Ana Centro', 'cancelado', 142.11, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-4199556558');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5683', 'Bruno Centro', 'cancelado', 386.83, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-4199556558');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8776', 'Carla Centro', 'ativo', 257.76, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-4199556558');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4586', 'Diego Centro', 'concluido', 345.86, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-4199556558');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5557', 'Elena Centro', 'pendente', 365.57, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-4199556558');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8164', 'Fábio Centro', 'ativo', 151.64, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-4199556558');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1170', 'Gisele Centro', 'concluido', 381.7, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-4199556558');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2411', 'Hugo Centro', 'cancelado', 444.11, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-4199556558');
