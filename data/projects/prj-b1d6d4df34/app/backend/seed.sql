-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b1d6d4df34
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2735', 'Ana Nota', 'cancelado', 397.35, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-b1d6d4df34');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6306', 'Bruno Nota', 'concluido', 253.06, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-b1d6d4df34');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7878', 'Carla Nota', 'concluido', 138.78, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-b1d6d4df34');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1859', 'Diego Nota', 'cancelado', 328.59, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-b1d6d4df34');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6887', 'Elena Nota', 'cancelado', 228.87, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-b1d6d4df34');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1752', 'Fábio Nota', 'ativo', 457.52, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-b1d6d4df34');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1297', 'Gisele Nota', 'pendente', 62.97, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-b1d6d4df34');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5510', 'Hugo Nota', 'concluido', 385.1, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-b1d6d4df34');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1610', 'Ana Colaborador', 'concluido', 476.1, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b1d6d4df34', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8883', 'Bruno Colaborador', 'cancelado', 368.83, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b1d6d4df34', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3891', 'Carla Colaborador', 'cancelado', 398.91, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b1d6d4df34', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9554', 'Diego Colaborador', 'concluido', 325.54, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b1d6d4df34', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3834', 'Elena Colaborador', 'concluido', 298.34, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b1d6d4df34', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6515', 'Fábio Colaborador', 'cancelado', 305.15, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b1d6d4df34', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6863', 'Gisele Colaborador', 'cancelado', 308.63, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b1d6d4df34', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2986', 'Hugo Colaborador', 'concluido', 49.86, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b1d6d4df34', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6701', 'Ana Valor', 'pendente', 327.01, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-b1d6d4df34');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6273', 'Bruno Valor', 'pendente', 382.73, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-b1d6d4df34');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2937', 'Carla Valor', 'pendente', 219.37, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-b1d6d4df34');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3081', 'Diego Valor', 'pendente', 360.81, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-b1d6d4df34');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2043', 'Elena Valor', 'cancelado', 490.43, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-b1d6d4df34');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5265', 'Fábio Valor', 'pendente', 492.65, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-b1d6d4df34');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4196', 'Gisele Valor', 'ativo', 411.96, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-b1d6d4df34');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7658', 'Hugo Valor', 'concluido', 16.58, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-b1d6d4df34');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4181', 'Ana Centro', 'pendente', 421.81, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-b1d6d4df34');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3283', 'Bruno Centro', 'cancelado', 122.83, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-b1d6d4df34');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5024', 'Carla Centro', 'ativo', 300.24, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-b1d6d4df34');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7984', 'Diego Centro', 'ativo', 219.84, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-b1d6d4df34');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6744', 'Elena Centro', 'ativo', 357.44, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-b1d6d4df34');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1349', 'Fábio Centro', 'pendente', 313.49, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-b1d6d4df34');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7640', 'Gisele Centro', 'ativo', 186.4, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-b1d6d4df34');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1056', 'Hugo Centro', 'ativo', 40.56, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-b1d6d4df34');
