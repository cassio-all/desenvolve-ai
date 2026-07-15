-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-10fe4fb2f9
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3288', 'Ana Nota', 'ativo', 382.88, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8149', 'Bruno Nota', 'pendente', 81.49, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1792', 'Carla Nota', 'ativo', 227.92, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2928', 'Diego Nota', 'ativo', 289.28, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3590', 'Elena Nota', 'concluido', 185.9, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4681', 'Fábio Nota', 'pendente', 456.81, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6734', 'Gisele Nota', 'concluido', 37.34, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8241', 'Hugo Nota', 'pendente', 222.41, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7039', 'Ana Colaborador', 'cancelado', 260.39, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-10fe4fb2f9', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5842', 'Bruno Colaborador', 'concluido', 218.42, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-10fe4fb2f9', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4583', 'Carla Colaborador', 'cancelado', 25.83, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-10fe4fb2f9', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9180', 'Diego Colaborador', 'ativo', 411.8, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-10fe4fb2f9', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7615', 'Elena Colaborador', 'cancelado', 306.15, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-10fe4fb2f9', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5599', 'Fábio Colaborador', 'cancelado', 125.99, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-10fe4fb2f9', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3448', 'Gisele Colaborador', 'ativo', 444.48, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-10fe4fb2f9', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5610', 'Hugo Colaborador', 'concluido', 276.1, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-10fe4fb2f9', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1266', 'Ana Valor', 'concluido', 232.66, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1760', 'Bruno Valor', 'ativo', 137.6, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8079', 'Carla Valor', 'cancelado', 70.79, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8908', 'Diego Valor', 'ativo', 479.08, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4874', 'Elena Valor', 'concluido', 448.74, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4597', 'Fábio Valor', 'pendente', 265.97, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5077', 'Gisele Valor', 'pendente', 60.77, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8780', 'Hugo Valor', 'ativo', 457.8, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3940', 'Ana Centro', 'ativo', 299.4, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6373', 'Bruno Centro', 'pendente', 73.73, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1038', 'Carla Centro', 'concluido', 480.38, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9178', 'Diego Centro', 'concluido', 61.78, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6523', 'Elena Centro', 'cancelado', 405.23, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5095', 'Fábio Centro', 'cancelado', 200.95, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7198', 'Gisele Centro', 'concluido', 221.98, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3976', 'Hugo Centro', 'ativo', 339.76, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-10fe4fb2f9');
