-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-40ed0b2fe7
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6502', 'Ana Nota', 'concluido', 385.02, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9441', 'Bruno Nota', 'pendente', 434.41, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6331', 'Carla Nota', 'cancelado', 463.31, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3588', 'Diego Nota', 'ativo', 115.88, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8913', 'Elena Nota', 'pendente', 159.13, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5760', 'Fábio Nota', 'ativo', 97.6, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4637', 'Gisele Nota', 'pendente', 456.37, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5449', 'Hugo Nota', 'pendente', 174.49, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3044', 'Ana Colaborador', 'ativo', 480.44, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-40ed0b2fe7', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1854', 'Bruno Colaborador', 'concluido', 78.54, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-40ed0b2fe7', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2584', 'Carla Colaborador', 'ativo', 85.84, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-40ed0b2fe7', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8127', 'Diego Colaborador', 'cancelado', 371.27, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-40ed0b2fe7', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6399', 'Elena Colaborador', 'cancelado', 313.99, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-40ed0b2fe7', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6364', 'Fábio Colaborador', 'ativo', 243.64, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-40ed0b2fe7', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9034', 'Gisele Colaborador', 'concluido', 190.34, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-40ed0b2fe7', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3481', 'Hugo Colaborador', 'pendente', 494.81, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-40ed0b2fe7', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3956', 'Ana Valor', 'ativo', 429.56, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7447', 'Bruno Valor', 'cancelado', 274.47, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8865', 'Carla Valor', 'pendente', 398.65, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1341', 'Diego Valor', 'pendente', 303.41, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7886', 'Elena Valor', 'concluido', 78.86, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9740', 'Fábio Valor', 'ativo', 257.4, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4356', 'Gisele Valor', 'ativo', 313.56, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6255', 'Hugo Valor', 'cancelado', 352.55, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7665', 'Ana Centro', 'pendente', 426.65, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2200', 'Bruno Centro', 'ativo', 222.0, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1995', 'Carla Centro', 'cancelado', 459.95, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8529', 'Diego Centro', 'pendente', 505.29, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4198', 'Elena Centro', 'concluido', 451.98, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2401', 'Fábio Centro', 'pendente', 144.01, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7088', 'Gisele Centro', 'ativo', 400.88, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4141', 'Hugo Centro', 'pendente', 91.41, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-40ed0b2fe7');
