-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-1129d01972
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7579', 'Ana Nota', 'cancelado', 195.79, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-1129d01972');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7273', 'Bruno Nota', 'pendente', 492.73, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-1129d01972');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8834', 'Carla Nota', 'concluido', 158.34, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-1129d01972');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5315', 'Diego Nota', 'cancelado', 153.15, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-1129d01972');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4555', 'Elena Nota', 'cancelado', 505.55, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-1129d01972');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7910', 'Fábio Nota', 'concluido', 309.1, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-1129d01972');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1698', 'Gisele Nota', 'concluido', 236.98, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-1129d01972');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2942', 'Hugo Nota', 'concluido', 399.42, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-1129d01972');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9525', 'Ana Colaborador', 'pendente', 235.25, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-1129d01972', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2008', 'Bruno Colaborador', 'ativo', 100.08, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-1129d01972', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7437', 'Carla Colaborador', 'pendente', 334.37, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-1129d01972', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4908', 'Diego Colaborador', 'ativo', 59.08, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-1129d01972', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7601', 'Elena Colaborador', 'pendente', 476.01, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-1129d01972', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6207', 'Fábio Colaborador', 'cancelado', 112.07, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-1129d01972', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3247', 'Gisele Colaborador', 'cancelado', 122.47, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-1129d01972', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4737', 'Hugo Colaborador', 'pendente', 397.37, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-1129d01972', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8712', 'Ana Valor', 'ativo', 507.12, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-1129d01972');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1712', 'Bruno Valor', 'ativo', 197.12, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-1129d01972');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2675', 'Carla Valor', 'cancelado', 306.75, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-1129d01972');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5343', 'Diego Valor', 'cancelado', 273.43, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-1129d01972');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3847', 'Elena Valor', 'cancelado', 18.47, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-1129d01972');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9520', 'Fábio Valor', 'ativo', 465.2, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-1129d01972');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7327', 'Gisele Valor', 'cancelado', 353.27, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-1129d01972');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9906', 'Hugo Valor', 'concluido', 429.06, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-1129d01972');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1810', 'Ana Centro', 'concluido', 458.1, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-1129d01972');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3714', 'Bruno Centro', 'concluido', 207.14, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-1129d01972');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2109', 'Carla Centro', 'pendente', 381.09, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-1129d01972');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5823', 'Diego Centro', 'cancelado', 358.23, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-1129d01972');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2637', 'Elena Centro', 'pendente', 356.37, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-1129d01972');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8484', 'Fábio Centro', 'ativo', 54.84, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-1129d01972');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4658', 'Gisele Centro', 'concluido', 156.58, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-1129d01972');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3702', 'Hugo Centro', 'concluido', 117.02, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-1129d01972');
