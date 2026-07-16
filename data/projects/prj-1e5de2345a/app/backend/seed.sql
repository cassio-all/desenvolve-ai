-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-1e5de2345a
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7843', 'Ana Nota', 'cancelado', 278.43, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-1e5de2345a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5441', 'Bruno Nota', 'pendente', 394.41, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-1e5de2345a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1093', 'Carla Nota', 'pendente', 380.93, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-1e5de2345a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4998', 'Diego Nota', 'concluido', 229.98, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-1e5de2345a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5862', 'Elena Nota', 'concluido', 418.62, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-1e5de2345a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8223', 'Fábio Nota', 'cancelado', 322.23, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-1e5de2345a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9244', 'Gisele Nota', 'ativo', 432.44, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-1e5de2345a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5574', 'Hugo Nota', 'concluido', 415.74, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-1e5de2345a');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4270', 'Ana Colaborador', 'concluido', 242.7, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-1e5de2345a', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5252', 'Bruno Colaborador', 'ativo', 272.52, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-1e5de2345a', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3725', 'Carla Colaborador', 'pendente', 327.25, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-1e5de2345a', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3551', 'Diego Colaborador', 'cancelado', 505.51, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-1e5de2345a', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6667', 'Elena Colaborador', 'cancelado', 456.67, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-1e5de2345a', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6194', 'Fábio Colaborador', 'concluido', 341.94, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-1e5de2345a', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4133', 'Gisele Colaborador', 'pendente', 211.33, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-1e5de2345a', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5332', 'Hugo Colaborador', 'ativo', 503.32, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-1e5de2345a', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2396', 'Ana Valor', 'ativo', 183.96, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-1e5de2345a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5029', 'Bruno Valor', 'pendente', 210.29, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-1e5de2345a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5901', 'Carla Valor', 'pendente', 429.01, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-1e5de2345a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7714', 'Diego Valor', 'concluido', 437.14, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-1e5de2345a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1149', 'Elena Valor', 'pendente', 351.49, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-1e5de2345a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2267', 'Fábio Valor', 'cancelado', 32.67, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-1e5de2345a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9772', 'Gisele Valor', 'ativo', 227.72, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-1e5de2345a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3606', 'Hugo Valor', 'concluido', 106.06, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-1e5de2345a');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8254', 'Ana Centro', 'concluido', 282.54, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-1e5de2345a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1768', 'Bruno Centro', 'ativo', 227.68, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-1e5de2345a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7321', 'Carla Centro', 'pendente', 143.21, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-1e5de2345a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4872', 'Diego Centro', 'ativo', 28.72, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-1e5de2345a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1059', 'Elena Centro', 'cancelado', 490.59, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-1e5de2345a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5365', 'Fábio Centro', 'pendente', 493.65, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-1e5de2345a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9811', 'Gisele Centro', 'cancelado', 78.11, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-1e5de2345a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4092', 'Hugo Centro', 'ativo', 420.92, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-1e5de2345a');
