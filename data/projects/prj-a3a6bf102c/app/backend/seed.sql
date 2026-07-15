-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a3a6bf102c
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6423', 'Ana Nota', 'cancelado', 464.23, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-a3a6bf102c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8676', 'Bruno Nota', 'ativo', 486.76, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-a3a6bf102c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4777', 'Carla Nota', 'pendente', 27.77, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-a3a6bf102c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6949', 'Diego Nota', 'pendente', 239.49, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-a3a6bf102c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3681', 'Elena Nota', 'pendente', 226.81, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-a3a6bf102c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8587', 'Fábio Nota', 'cancelado', 415.87, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-a3a6bf102c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7483', 'Gisele Nota', 'cancelado', 314.83, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-a3a6bf102c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4201', 'Hugo Nota', 'pendente', 442.01, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-a3a6bf102c');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9955', 'Ana Colaborador', 'cancelado', 39.55, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a3a6bf102c', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9615', 'Bruno Colaborador', 'cancelado', 376.15, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a3a6bf102c', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2996', 'Carla Colaborador', 'ativo', 109.96, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a3a6bf102c', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8294', 'Diego Colaborador', 'concluido', 82.94, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a3a6bf102c', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4107', 'Elena Colaborador', 'cancelado', 351.07, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a3a6bf102c', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2311', 'Fábio Colaborador', 'cancelado', 13.11, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a3a6bf102c', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9138', 'Gisele Colaborador', 'concluido', 171.38, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a3a6bf102c', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9006', 'Hugo Colaborador', 'concluido', 270.06, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a3a6bf102c', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9146', 'Ana Valor', 'concluido', 261.46, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-a3a6bf102c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9124', 'Bruno Valor', 'ativo', 451.24, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-a3a6bf102c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7518', 'Carla Valor', 'concluido', 55.18, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-a3a6bf102c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2876', 'Diego Valor', 'ativo', 198.76, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-a3a6bf102c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4796', 'Elena Valor', 'ativo', 447.96, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-a3a6bf102c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7824', 'Fábio Valor', 'ativo', 348.24, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-a3a6bf102c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9175', 'Gisele Valor', 'cancelado', 451.75, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-a3a6bf102c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5741', 'Hugo Valor', 'pendente', 87.41, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-a3a6bf102c');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2653', 'Ana Centro', 'pendente', 106.53, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-a3a6bf102c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2739', 'Bruno Centro', 'cancelado', 297.39, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-a3a6bf102c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7742', 'Carla Centro', 'concluido', 357.42, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-a3a6bf102c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3807', 'Diego Centro', 'cancelado', 408.07, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-a3a6bf102c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8326', 'Elena Centro', 'concluido', 353.26, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-a3a6bf102c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2680', 'Fábio Centro', 'ativo', 66.8, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-a3a6bf102c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1976', 'Gisele Centro', 'ativo', 369.76, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-a3a6bf102c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1283', 'Hugo Centro', 'cancelado', 482.83, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-a3a6bf102c');
