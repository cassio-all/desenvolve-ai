-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a5f031ae51
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4105', 'Ana Nota', 'pendente', 211.05, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-a5f031ae51');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4058', 'Bruno Nota', 'concluido', 470.58, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-a5f031ae51');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6759', 'Carla Nota', 'cancelado', 57.59, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-a5f031ae51');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9741', 'Diego Nota', 'pendente', 217.41, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-a5f031ae51');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6068', 'Elena Nota', 'ativo', 460.68, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-a5f031ae51');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6925', 'Fábio Nota', 'pendente', 389.25, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-a5f031ae51');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5501', 'Gisele Nota', 'pendente', 385.01, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-a5f031ae51');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7628', 'Hugo Nota', 'ativo', 506.28, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-a5f031ae51');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1983', 'Ana Colaborador', 'cancelado', 309.83, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a5f031ae51', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3034', 'Bruno Colaborador', 'concluido', 320.34, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a5f031ae51', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1715', 'Carla Colaborador', 'cancelado', 497.15, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a5f031ae51', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2878', 'Diego Colaborador', 'concluido', 508.78, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a5f031ae51', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5775', 'Elena Colaborador', 'cancelado', 177.75, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a5f031ae51', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9837', 'Fábio Colaborador', 'pendente', 358.37, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a5f031ae51', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6208', 'Gisele Colaborador', 'ativo', 332.08, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a5f031ae51', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2207', 'Hugo Colaborador', 'cancelado', 162.07, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a5f031ae51', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5588', 'Ana Valor', 'ativo', 485.88, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-a5f031ae51');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6650', 'Bruno Valor', 'concluido', 366.5, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-a5f031ae51');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2804', 'Carla Valor', 'ativo', 428.04, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-a5f031ae51');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8102', 'Diego Valor', 'concluido', 431.02, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-a5f031ae51');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1127', 'Elena Valor', 'cancelado', 71.27, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-a5f031ae51');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4932', 'Fábio Valor', 'ativo', 69.32, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-a5f031ae51');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6099', 'Gisele Valor', 'cancelado', 360.99, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-a5f031ae51');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7669', 'Hugo Valor', 'pendente', 386.69, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-a5f031ae51');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1313', 'Ana Centro', 'pendente', 333.13, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-a5f031ae51');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3292', 'Bruno Centro', 'ativo', 222.92, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-a5f031ae51');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9500', 'Carla Centro', 'ativo', 255.0, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-a5f031ae51');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9944', 'Diego Centro', 'ativo', 369.44, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-a5f031ae51');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9741', 'Elena Centro', 'pendente', 107.41, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-a5f031ae51');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9507', 'Fábio Centro', 'cancelado', 145.07, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-a5f031ae51');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2706', 'Gisele Centro', 'concluido', 437.06, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-a5f031ae51');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5082', 'Hugo Centro', 'concluido', 460.82, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-a5f031ae51');
