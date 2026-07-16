-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4e2f9d098e
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4150', 'Ana Nota', 'concluido', 181.5, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-4e2f9d098e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4364', 'Bruno Nota', 'ativo', 483.64, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-4e2f9d098e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4922', 'Carla Nota', 'concluido', 489.22, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-4e2f9d098e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5331', 'Diego Nota', 'cancelado', 163.31, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-4e2f9d098e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8027', 'Elena Nota', 'cancelado', 240.27, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-4e2f9d098e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4060', 'Fábio Nota', 'ativo', 470.6, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-4e2f9d098e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2569', 'Gisele Nota', 'pendente', 95.69, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-4e2f9d098e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2585', 'Hugo Nota', 'pendente', 375.85, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-4e2f9d098e');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8494', 'Ana Colaborador', 'concluido', 254.94, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4e2f9d098e', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8872', 'Bruno Colaborador', 'ativo', 278.72, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4e2f9d098e', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9922', 'Carla Colaborador', 'concluido', 399.22, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4e2f9d098e', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3212', 'Diego Colaborador', 'ativo', 412.12, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4e2f9d098e', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6568', 'Elena Colaborador', 'ativo', 375.68, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4e2f9d098e', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7246', 'Fábio Colaborador', 'concluido', 442.46, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4e2f9d098e', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8605', 'Gisele Colaborador', 'pendente', 326.05, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4e2f9d098e', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1677', 'Hugo Colaborador', 'pendente', 36.77, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4e2f9d098e', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4311', 'Ana Valor', 'cancelado', 53.11, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-4e2f9d098e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4189', 'Bruno Valor', 'pendente', 141.89, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-4e2f9d098e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4223', 'Carla Valor', 'cancelado', 112.23, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-4e2f9d098e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5445', 'Diego Valor', 'pendente', 224.45, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-4e2f9d098e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2021', 'Elena Valor', 'pendente', 500.21, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-4e2f9d098e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7687', 'Fábio Valor', 'cancelado', 496.87, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-4e2f9d098e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6295', 'Gisele Valor', 'cancelado', 352.95, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-4e2f9d098e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1676', 'Hugo Valor', 'ativo', 396.76, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-4e2f9d098e');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1408', 'Ana Centro', 'ativo', 124.08, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-4e2f9d098e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7735', 'Bruno Centro', 'cancelado', 157.35, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-4e2f9d098e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6176', 'Carla Centro', 'ativo', 411.76, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-4e2f9d098e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5643', 'Diego Centro', 'cancelado', 36.43, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-4e2f9d098e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9633', 'Elena Centro', 'pendente', 126.33, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-4e2f9d098e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9469', 'Fábio Centro', 'pendente', 84.69, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-4e2f9d098e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8925', 'Gisele Centro', 'pendente', 269.25, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-4e2f9d098e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9663', 'Hugo Centro', 'cancelado', 266.63, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-4e2f9d098e');
