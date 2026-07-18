-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-1d03f59992
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8518', 'Ana Nota', 'concluido', 455.18, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-1d03f59992');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2946', 'Bruno Nota', 'concluido', 349.46, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-1d03f59992');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9387', 'Carla Nota', 'cancelado', 183.87, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-1d03f59992');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3310', 'Diego Nota', 'concluido', 393.1, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-1d03f59992');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9531', 'Elena Nota', 'cancelado', 475.31, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-1d03f59992');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2399', 'Fábio Nota', 'cancelado', 473.99, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-1d03f59992');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1571', 'Gisele Nota', 'cancelado', 465.71, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-1d03f59992');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7029', 'Hugo Nota', 'pendente', 290.29, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-1d03f59992');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4136', 'Ana Colaborador', 'ativo', 11.36, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-1d03f59992', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2009', 'Bruno Colaborador', 'pendente', 20.09, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-1d03f59992', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6480', 'Carla Colaborador', 'ativo', 304.8, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-1d03f59992', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1764', 'Diego Colaborador', 'ativo', 357.64, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-1d03f59992', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5928', 'Elena Colaborador', 'ativo', 179.28, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-1d03f59992', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9295', 'Fábio Colaborador', 'cancelado', 382.95, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-1d03f59992', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9203', 'Gisele Colaborador', 'cancelado', 302.03, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-1d03f59992', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2238', 'Hugo Colaborador', 'concluido', 292.38, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-1d03f59992', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4037', 'Ana Valor', 'pendente', 40.37, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-1d03f59992');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7238', 'Bruno Valor', 'concluido', 252.38, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-1d03f59992');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2556', 'Carla Valor', 'ativo', 425.56, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-1d03f59992');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7679', 'Diego Valor', 'cancelado', 106.79, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-1d03f59992');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3018', 'Elena Valor', 'concluido', 450.18, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-1d03f59992');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9591', 'Fábio Valor', 'cancelado', 35.91, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-1d03f59992');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8837', 'Gisele Valor', 'pendente', 188.37, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-1d03f59992');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2748', 'Hugo Valor', 'ativo', 57.48, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-1d03f59992');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3812', 'Ana Centro', 'ativo', 88.12, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-1d03f59992');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6953', 'Bruno Centro', 'pendente', 329.53, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-1d03f59992');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7693', 'Carla Centro', 'pendente', 276.93, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-1d03f59992');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9791', 'Diego Centro', 'cancelado', 217.91, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-1d03f59992');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4202', 'Elena Centro', 'concluido', 232.02, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-1d03f59992');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5241', 'Fábio Centro', 'pendente', 182.41, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-1d03f59992');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1917', 'Gisele Centro', 'pendente', 509.17, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-1d03f59992');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9343', 'Hugo Centro', 'cancelado', 203.43, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-1d03f59992');
