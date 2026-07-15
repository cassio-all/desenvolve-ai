-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0c4d4ab9b9
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2645', 'Ana Nota', 'pendente', 276.45, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4143', 'Bruno Nota', 'cancelado', 51.43, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1503', 'Carla Nota', 'cancelado', 295.03, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9846', 'Diego Nota', 'concluido', 498.46, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7883', 'Elena Nota', 'cancelado', 18.83, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1275', 'Fábio Nota', 'cancelado', 162.75, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4970', 'Gisele Nota', 'concluido', 269.7, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3860', 'Hugo Nota', 'ativo', 338.6, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1318', 'Ana Colaborador', 'concluido', 73.18, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3406', 'Bruno Colaborador', 'concluido', 374.06, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3305', 'Carla Colaborador', 'pendente', 43.05, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8578', 'Diego Colaborador', 'concluido', 145.78, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1948', 'Elena Colaborador', 'ativo', 409.48, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6218', 'Fábio Colaborador', 'concluido', 382.18, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8048', 'Gisele Colaborador', 'ativo', 420.48, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5600', 'Hugo Colaborador', 'ativo', 286.0, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9610', 'Ana Valor', 'concluido', 226.1, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2423', 'Bruno Valor', 'cancelado', 94.23, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7197', 'Carla Valor', 'pendente', 231.97, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1131', 'Diego Valor', 'cancelado', 401.31, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7203', 'Elena Valor', 'cancelado', 332.03, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1545', 'Fábio Valor', 'pendente', 365.45, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9094', 'Gisele Valor', 'concluido', 240.94, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3411', 'Hugo Valor', 'cancelado', 414.11, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1060', 'Ana Centro', 'ativo', 220.6, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1143', 'Bruno Centro', 'cancelado', 291.43, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3491', 'Carla Centro', 'cancelado', 314.91, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6255', 'Diego Centro', 'cancelado', 222.55, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1073', 'Elena Centro', 'pendente', 440.73, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8747', 'Fábio Centro', 'cancelado', 287.47, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6995', 'Gisele Centro', 'cancelado', 399.95, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6623', 'Hugo Centro', 'cancelado', 406.23, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-0c4d4ab9b9');
