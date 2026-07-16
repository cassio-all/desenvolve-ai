-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-5a5fe1f40b
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8577', 'Ana Nota', 'pendente', 135.77, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6619', 'Bruno Nota', 'cancelado', 226.19, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7434', 'Carla Nota', 'concluido', 104.34, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4500', 'Diego Nota', 'ativo', 85.0, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4768', 'Elena Nota', 'ativo', 107.68, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7943', 'Fábio Nota', 'cancelado', 229.43, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5351', 'Gisele Nota', 'cancelado', 373.51, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3950', 'Hugo Nota', 'concluido', 339.5, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4668', 'Ana Colaborador', 'ativo', 226.68, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-5a5fe1f40b', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5694', 'Bruno Colaborador', 'concluido', 156.94, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-5a5fe1f40b', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3878', 'Carla Colaborador', 'concluido', 178.78, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-5a5fe1f40b', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5174', 'Diego Colaborador', 'concluido', 131.74, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-5a5fe1f40b', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4169', 'Elena Colaborador', 'pendente', 491.69, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-5a5fe1f40b', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4291', 'Fábio Colaborador', 'cancelado', 382.91, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-5a5fe1f40b', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2367', 'Gisele Colaborador', 'cancelado', 133.67, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-5a5fe1f40b', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2608', 'Hugo Colaborador', 'ativo', 296.08, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-5a5fe1f40b', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3345', 'Ana Valor', 'pendente', 93.45, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3453', 'Bruno Valor', 'pendente', 374.53, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9213', 'Carla Valor', 'pendente', 202.13, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7715', 'Diego Valor', 'cancelado', 197.15, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6519', 'Elena Valor', 'cancelado', 315.19, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6905', 'Fábio Valor', 'pendente', 369.05, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1519', 'Gisele Valor', 'cancelado', 75.19, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4455', 'Hugo Valor', 'cancelado', 184.55, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5349', 'Ana Centro', 'pendente', 143.49, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9314', 'Bruno Centro', 'concluido', 363.14, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4279', 'Carla Centro', 'cancelado', 292.79, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5491', 'Diego Centro', 'cancelado', 264.91, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7302', 'Elena Centro', 'concluido', 313.02, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8599', 'Fábio Centro', 'cancelado', 65.99, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6753', 'Gisele Centro', 'pendente', 377.53, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1188', 'Hugo Centro', 'ativo', 111.88, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-5a5fe1f40b');
