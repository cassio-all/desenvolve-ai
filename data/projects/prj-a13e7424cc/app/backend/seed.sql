-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a13e7424cc
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3699', 'Ana Nota', 'cancelado', 116.99, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-a13e7424cc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3355', 'Bruno Nota', 'cancelado', 413.55, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-a13e7424cc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2458', 'Carla Nota', 'concluido', 404.58, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-a13e7424cc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9156', 'Diego Nota', 'ativo', 281.56, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-a13e7424cc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5019', 'Elena Nota', 'cancelado', 210.19, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-a13e7424cc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5140', 'Fábio Nota', 'ativo', 291.4, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-a13e7424cc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1643', 'Gisele Nota', 'cancelado', 506.43, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-a13e7424cc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6870', 'Hugo Nota', 'concluido', 78.7, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-a13e7424cc');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3239', 'Ana Colaborador', 'cancelado', 502.39, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a13e7424cc', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1721', 'Bruno Colaborador', 'pendente', 27.21, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a13e7424cc', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5924', 'Carla Colaborador', 'ativo', 169.24, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a13e7424cc', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7855', 'Diego Colaborador', 'cancelado', 238.55, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a13e7424cc', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5291', 'Elena Colaborador', 'cancelado', 242.91, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a13e7424cc', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6531', 'Fábio Colaborador', 'cancelado', 215.31, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a13e7424cc', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5904', 'Gisele Colaborador', 'ativo', 489.04, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a13e7424cc', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4117', 'Hugo Colaborador', 'pendente', 191.17, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a13e7424cc', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3165', 'Ana Valor', 'pendente', 131.65, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-a13e7424cc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5652', 'Bruno Valor', 'ativo', 16.52, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-a13e7424cc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2123', 'Carla Valor', 'cancelado', 161.23, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-a13e7424cc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8391', 'Diego Valor', 'cancelado', 93.91, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-a13e7424cc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8261', 'Elena Valor', 'pendente', 82.61, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-a13e7424cc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3649', 'Fábio Valor', 'pendente', 466.49, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-a13e7424cc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3262', 'Gisele Valor', 'concluido', 172.62, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-a13e7424cc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4566', 'Hugo Valor', 'concluido', 355.66, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-a13e7424cc');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9622', 'Ana Centro', 'concluido', 436.22, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-a13e7424cc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5104', 'Bruno Centro', 'ativo', 311.04, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-a13e7424cc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7724', 'Carla Centro', 'ativo', 217.24, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-a13e7424cc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2192', 'Diego Centro', 'ativo', 91.92, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-a13e7424cc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6221', 'Elena Centro', 'pendente', 322.21, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-a13e7424cc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6016', 'Fábio Centro', 'ativo', 10.16, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-a13e7424cc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1302', 'Gisele Centro', 'concluido', 403.02, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-a13e7424cc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3812', 'Hugo Centro', 'ativo', 268.12, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-a13e7424cc');
