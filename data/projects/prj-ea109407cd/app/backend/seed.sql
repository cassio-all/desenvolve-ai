-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ea109407cd
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7030', 'Ana Nota', 'concluido', 250.3, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-ea109407cd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1643', 'Bruno Nota', 'cancelado', 226.43, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-ea109407cd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1384', 'Carla Nota', 'ativo', 273.84, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-ea109407cd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3903', 'Diego Nota', 'cancelado', 339.03, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-ea109407cd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3709', 'Elena Nota', 'pendente', 267.09, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-ea109407cd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9763', 'Fábio Nota', 'cancelado', 447.63, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-ea109407cd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9232', 'Gisele Nota', 'ativo', 62.32, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-ea109407cd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1668', 'Hugo Nota', 'ativo', 36.68, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-ea109407cd');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2635', 'Ana Colaborador', 'cancelado', 496.35, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ea109407cd', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3333', 'Bruno Colaborador', 'pendente', 313.33, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ea109407cd', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8384', 'Carla Colaborador', 'ativo', 353.84, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ea109407cd', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1536', 'Diego Colaborador', 'ativo', 85.36, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ea109407cd', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6223', 'Elena Colaborador', 'cancelado', 422.23, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ea109407cd', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3619', 'Fábio Colaborador', 'cancelado', 86.19, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ea109407cd', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4039', 'Gisele Colaborador', 'cancelado', 350.39, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ea109407cd', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4169', 'Hugo Colaborador', 'pendente', 341.69, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ea109407cd', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8656', 'Ana Valor', 'ativo', 66.56, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-ea109407cd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6633', 'Bruno Valor', 'pendente', 356.33, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-ea109407cd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4995', 'Carla Valor', 'cancelado', 89.95, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-ea109407cd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2310', 'Diego Valor', 'concluido', 243.1, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-ea109407cd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1724', 'Elena Valor', 'ativo', 227.24, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-ea109407cd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6526', 'Fábio Valor', 'concluido', 445.26, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-ea109407cd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4924', 'Gisele Valor', 'ativo', 69.24, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-ea109407cd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6660', 'Hugo Valor', 'ativo', 66.6, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-ea109407cd');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1055', 'Ana Centro', 'cancelado', 420.55, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-ea109407cd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3930', 'Bruno Centro', 'concluido', 499.3, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-ea109407cd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7945', 'Carla Centro', 'pendente', 509.45, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-ea109407cd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9113', 'Diego Centro', 'pendente', 191.13, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-ea109407cd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3380', 'Elena Centro', 'ativo', 373.8, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-ea109407cd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5466', 'Fábio Centro', 'concluido', 254.66, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-ea109407cd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4259', 'Gisele Centro', 'cancelado', 432.59, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-ea109407cd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7798', 'Hugo Centro', 'concluido', 77.98, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-ea109407cd');
