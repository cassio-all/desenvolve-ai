-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-5a551f24ce
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5514', 'Ana Nota', 'concluido', 125.14, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-5a551f24ce');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3729', 'Bruno Nota', 'pendente', 457.29, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-5a551f24ce');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3251', 'Carla Nota', 'cancelado', 182.51, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-5a551f24ce');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3684', 'Diego Nota', 'ativo', 356.84, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-5a551f24ce');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9304', 'Elena Nota', 'ativo', 43.04, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-5a551f24ce');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9190', 'Fábio Nota', 'concluido', 461.9, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-5a551f24ce');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6887', 'Gisele Nota', 'cancelado', 478.87, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-5a551f24ce');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9694', 'Hugo Nota', 'concluido', 246.94, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-5a551f24ce');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3919', 'Ana Colaborador', 'cancelado', 289.19, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-5a551f24ce', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4901', 'Bruno Colaborador', 'pendente', 179.01, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-5a551f24ce', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1943', 'Carla Colaborador', 'cancelado', 489.43, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-5a551f24ce', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4904', 'Diego Colaborador', 'ativo', 149.04, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-5a551f24ce', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7363', 'Elena Colaborador', 'cancelado', 413.63, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-5a551f24ce', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1777', 'Fábio Colaborador', 'pendente', 407.77, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-5a551f24ce', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4576', 'Gisele Colaborador', 'ativo', 235.76, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-5a551f24ce', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8423', 'Hugo Colaborador', 'cancelado', 74.23, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-5a551f24ce', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6995', 'Ana Valor', 'cancelado', 469.95, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-5a551f24ce');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9615', 'Bruno Valor', 'cancelado', 316.15, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-5a551f24ce');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4424', 'Carla Valor', 'ativo', 174.24, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-5a551f24ce');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8958', 'Diego Valor', 'concluido', 339.58, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-5a551f24ce');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7551', 'Elena Valor', 'cancelado', 275.51, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-5a551f24ce');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7514', 'Fábio Valor', 'concluido', 395.14, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-5a551f24ce');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6160', 'Gisele Valor', 'ativo', 31.6, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-5a551f24ce');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6033', 'Hugo Valor', 'pendente', 420.33, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-5a551f24ce');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2427', 'Ana Centro', 'cancelado', 24.27, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-5a551f24ce');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2458', 'Bruno Centro', 'concluido', 224.58, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-5a551f24ce');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2234', 'Carla Centro', 'concluido', 272.34, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-5a551f24ce');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8123', 'Diego Centro', 'cancelado', 171.23, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-5a551f24ce');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4072', 'Elena Centro', 'ativo', 150.72, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-5a551f24ce');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4047', 'Fábio Centro', 'cancelado', 90.47, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-5a551f24ce');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9452', 'Gisele Centro', 'ativo', 54.52, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-5a551f24ce');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4779', 'Hugo Centro', 'cancelado', 427.79, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-5a551f24ce');
