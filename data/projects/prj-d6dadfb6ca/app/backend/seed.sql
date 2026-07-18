-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d6dadfb6ca
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2302', 'Ana Nota', 'concluido', 273.02, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3825', 'Bruno Nota', 'pendente', 398.25, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6081', 'Carla Nota', 'pendente', 50.81, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2761', 'Diego Nota', 'pendente', 277.61, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3986', 'Elena Nota', 'concluido', 29.86, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1428', 'Fábio Nota', 'ativo', 274.28, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8891', 'Gisele Nota', 'cancelado', 188.91, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5552', 'Hugo Nota', 'ativo', 355.52, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6947', 'Ana Colaborador', 'cancelado', 119.47, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d6dadfb6ca', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3087', 'Bruno Colaborador', 'cancelado', 320.87, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d6dadfb6ca', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6496', 'Carla Colaborador', 'ativo', 104.96, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d6dadfb6ca', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5098', 'Diego Colaborador', 'concluido', 480.98, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d6dadfb6ca', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4667', 'Elena Colaborador', 'cancelado', 446.67, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d6dadfb6ca', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7679', 'Fábio Colaborador', 'cancelado', 266.79, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d6dadfb6ca', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3173', 'Gisele Colaborador', 'pendente', 171.73, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d6dadfb6ca', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4410', 'Hugo Colaborador', 'concluido', 204.1, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d6dadfb6ca', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5741', 'Ana Valor', 'pendente', 437.41, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8893', 'Bruno Valor', 'pendente', 488.93, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7223', 'Carla Valor', 'cancelado', 272.23, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4844', 'Diego Valor', 'ativo', 48.44, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6443', 'Elena Valor', 'cancelado', 494.43, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6777', 'Fábio Valor', 'pendente', 487.77, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8663', 'Gisele Valor', 'cancelado', 456.63, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4139', 'Hugo Valor', 'cancelado', 321.39, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9048', 'Ana Centro', 'ativo', 190.48, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7855', 'Bruno Centro', 'cancelado', 138.55, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3595', 'Carla Centro', 'cancelado', 505.95, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5552', 'Diego Centro', 'ativo', 505.52, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5380', 'Elena Centro', 'ativo', 273.8, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8322', 'Fábio Centro', 'concluido', 413.22, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6431', 'Gisele Centro', 'cancelado', 144.31, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3281', 'Hugo Centro', 'pendente', 142.81, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d6dadfb6ca');
