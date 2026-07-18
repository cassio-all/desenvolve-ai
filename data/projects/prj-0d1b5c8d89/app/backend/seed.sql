-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0d1b5c8d89
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8512', 'Ana Nota', 'ativo', 295.12, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4500', 'Bruno Nota', 'ativo', 115.0, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6635', 'Carla Nota', 'cancelado', 236.35, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8539', 'Diego Nota', 'cancelado', 75.39, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7908', 'Elena Nota', 'ativo', 229.08, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8327', 'Fábio Nota', 'cancelado', 303.27, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1815', 'Gisele Nota', 'cancelado', 468.15, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9774', 'Hugo Nota', 'concluido', 417.74, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4741', 'Ana Colaborador', 'pendente', 387.41, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0d1b5c8d89', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4821', 'Bruno Colaborador', 'pendente', 498.21, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0d1b5c8d89', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1196', 'Carla Colaborador', 'ativo', 441.96, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0d1b5c8d89', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7558', 'Diego Colaborador', 'concluido', 365.58, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0d1b5c8d89', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9349', 'Elena Colaborador', 'pendente', 313.49, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0d1b5c8d89', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6423', 'Fábio Colaborador', 'cancelado', 454.23, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0d1b5c8d89', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4094', 'Gisele Colaborador', 'concluido', 200.94, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0d1b5c8d89', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1433', 'Hugo Colaborador', 'pendente', 84.33, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0d1b5c8d89', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3146', 'Ana Valor', 'concluido', 321.46, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8358', 'Bruno Valor', 'concluido', 73.58, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6325', 'Carla Valor', 'pendente', 193.25, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9597', 'Diego Valor', 'pendente', 365.97, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6465', 'Elena Valor', 'pendente', 504.65, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1030', 'Fábio Valor', 'concluido', 220.3, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4593', 'Gisele Valor', 'pendente', 375.93, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7855', 'Hugo Valor', 'cancelado', 408.55, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4124', 'Ana Centro', 'ativo', 81.24, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6705', 'Bruno Centro', 'pendente', 397.05, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4884', 'Carla Centro', 'ativo', 98.84, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2507', 'Diego Centro', 'cancelado', 255.07, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8915', 'Elena Centro', 'cancelado', 129.15, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4751', 'Fábio Centro', 'cancelado', 367.51, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6740', 'Gisele Centro', 'ativo', 27.4, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2136', 'Hugo Centro', 'ativo', 61.36, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-0d1b5c8d89');
