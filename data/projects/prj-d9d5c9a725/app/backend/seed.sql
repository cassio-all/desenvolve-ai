-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d9d5c9a725
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5994', 'Ana Nota', 'concluido', 349.94, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d9d5c9a725');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1382', 'Bruno Nota', 'concluido', 413.82, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d9d5c9a725');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2597', 'Carla Nota', 'pendente', 455.97, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d9d5c9a725');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7167', 'Diego Nota', 'cancelado', 111.67, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d9d5c9a725');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8766', 'Elena Nota', 'concluido', 167.66, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d9d5c9a725');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8804', 'Fábio Nota', 'ativo', 408.04, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d9d5c9a725');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3413', 'Gisele Nota', 'pendente', 54.13, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d9d5c9a725');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4156', 'Hugo Nota', 'ativo', 401.56, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d9d5c9a725');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6317', 'Ana Colaborador', 'pendente', 33.17, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d9d5c9a725', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2987', 'Bruno Colaborador', 'cancelado', 459.87, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d9d5c9a725', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9628', 'Carla Colaborador', 'ativo', 116.28, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d9d5c9a725', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6536', 'Diego Colaborador', 'ativo', 25.36, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d9d5c9a725', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6051', 'Elena Colaborador', 'cancelado', 300.51, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d9d5c9a725', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6451', 'Fábio Colaborador', 'cancelado', 54.51, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d9d5c9a725', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8917', 'Gisele Colaborador', 'pendente', 259.17, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d9d5c9a725', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1891', 'Hugo Colaborador', 'cancelado', 488.91, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d9d5c9a725', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4313', 'Ana Valor', 'pendente', 503.13, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d9d5c9a725');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4092', 'Bruno Valor', 'ativo', 330.92, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d9d5c9a725');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3895', 'Carla Valor', 'cancelado', 138.95, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d9d5c9a725');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4507', 'Diego Valor', 'cancelado', 445.07, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d9d5c9a725');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6020', 'Elena Valor', 'ativo', 270.2, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d9d5c9a725');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9529', 'Fábio Valor', 'pendente', 135.29, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d9d5c9a725');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6261', 'Gisele Valor', 'pendente', 442.61, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d9d5c9a725');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2250', 'Hugo Valor', 'concluido', 232.5, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d9d5c9a725');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8981', 'Ana Centro', 'pendente', 159.81, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d9d5c9a725');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7482', 'Bruno Centro', 'concluido', 54.82, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d9d5c9a725');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2399', 'Carla Centro', 'cancelado', 183.99, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d9d5c9a725');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7656', 'Diego Centro', 'ativo', 106.56, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d9d5c9a725');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1300', 'Elena Centro', 'ativo', 73.0, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d9d5c9a725');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3260', 'Fábio Centro', 'ativo', 432.6, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d9d5c9a725');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9016', 'Gisele Centro', 'ativo', 290.16, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d9d5c9a725');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6885', 'Hugo Centro', 'pendente', 258.85, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d9d5c9a725');
