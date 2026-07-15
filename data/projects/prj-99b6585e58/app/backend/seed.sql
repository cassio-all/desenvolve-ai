-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-99b6585e58
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2618', 'Ana Nota', 'concluido', 316.18, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-99b6585e58');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7308', 'Bruno Nota', 'ativo', 413.08, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-99b6585e58');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5814', 'Carla Nota', 'concluido', 48.14, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-99b6585e58');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9739', 'Diego Nota', 'cancelado', 217.39, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-99b6585e58');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3348', 'Elena Nota', 'ativo', 353.48, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-99b6585e58');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4054', 'Fábio Nota', 'concluido', 20.54, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-99b6585e58');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8055', 'Gisele Nota', 'cancelado', 80.55, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-99b6585e58');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7966', 'Hugo Nota', 'concluido', 139.66, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-99b6585e58');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2120', 'Ana Colaborador', 'ativo', 241.2, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-99b6585e58', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7700', 'Bruno Colaborador', 'ativo', 287.0, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-99b6585e58', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3309', 'Carla Colaborador', 'pendente', 363.09, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-99b6585e58', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6732', 'Diego Colaborador', 'ativo', 137.32, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-99b6585e58', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2483', 'Elena Colaborador', 'cancelado', 364.83, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-99b6585e58', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7782', 'Fábio Colaborador', 'concluido', 57.82, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-99b6585e58', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1866', 'Gisele Colaborador', 'concluido', 128.66, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-99b6585e58', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1654', 'Hugo Colaborador', 'concluido', 456.54, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-99b6585e58', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4400', 'Ana Valor', 'ativo', 154.0, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-99b6585e58');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3114', 'Bruno Valor', 'concluido', 141.14, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-99b6585e58');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6193', 'Carla Valor', 'pendente', 271.93, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-99b6585e58');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3983', 'Diego Valor', 'cancelado', 29.83, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-99b6585e58');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8301', 'Elena Valor', 'pendente', 143.01, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-99b6585e58');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6384', 'Fábio Valor', 'ativo', 133.84, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-99b6585e58');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1862', 'Gisele Valor', 'concluido', 148.62, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-99b6585e58');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7142', 'Hugo Valor', 'concluido', 411.42, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-99b6585e58');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5078', 'Ana Centro', 'concluido', 210.78, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-99b6585e58');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7713', 'Bruno Centro', 'pendente', 137.13, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-99b6585e58');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2691', 'Carla Centro', 'cancelado', 76.91, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-99b6585e58');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7568', 'Diego Centro', 'ativo', 325.68, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-99b6585e58');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4165', 'Elena Centro', 'pendente', 451.65, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-99b6585e58');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6656', 'Fábio Centro', 'ativo', 246.56, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-99b6585e58');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5525', 'Gisele Centro', 'pendente', 115.25, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-99b6585e58');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6575', 'Hugo Centro', 'cancelado', 405.75, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-99b6585e58');
