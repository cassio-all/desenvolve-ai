-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b722ac3fdc
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9846', 'Ana Nota', 'concluido', 138.46, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-b722ac3fdc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6077', 'Bruno Nota', 'pendente', 310.77, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-b722ac3fdc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8510', 'Carla Nota', 'concluido', 195.1, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-b722ac3fdc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8667', 'Diego Nota', 'cancelado', 66.67, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-b722ac3fdc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3798', 'Elena Nota', 'concluido', 457.98, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-b722ac3fdc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2582', 'Fábio Nota', 'concluido', 335.82, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-b722ac3fdc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9453', 'Gisele Nota', 'pendente', 394.53, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-b722ac3fdc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5023', 'Hugo Nota', 'cancelado', 430.23, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-b722ac3fdc');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6550', 'Ana Colaborador', 'concluido', 505.5, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b722ac3fdc', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5740', 'Bruno Colaborador', 'ativo', 307.4, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b722ac3fdc', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3583', 'Carla Colaborador', 'cancelado', 245.83, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b722ac3fdc', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3888', 'Diego Colaborador', 'ativo', 158.88, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b722ac3fdc', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8900', 'Elena Colaborador', 'ativo', 459.0, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b722ac3fdc', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4792', 'Fábio Colaborador', 'ativo', 357.92, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b722ac3fdc', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1335', 'Gisele Colaborador', 'cancelado', 93.35, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b722ac3fdc', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8228', 'Hugo Colaborador', 'ativo', 52.28, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b722ac3fdc', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3377', 'Ana Valor', 'pendente', 173.77, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-b722ac3fdc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5009', 'Bruno Valor', 'pendente', 500.09, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-b722ac3fdc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1082', 'Carla Valor', 'concluido', 140.82, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-b722ac3fdc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1545', 'Diego Valor', 'pendente', 355.45, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-b722ac3fdc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3863', 'Elena Valor', 'cancelado', 338.63, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-b722ac3fdc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5795', 'Fábio Valor', 'cancelado', 117.95, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-b722ac3fdc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3678', 'Gisele Valor', 'concluido', 336.78, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-b722ac3fdc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5953', 'Hugo Valor', 'pendente', 129.53, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-b722ac3fdc');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1812', 'Ana Centro', 'ativo', 38.12, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-b722ac3fdc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1471', 'Bruno Centro', 'cancelado', 284.71, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-b722ac3fdc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1964', 'Carla Centro', 'ativo', 189.64, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-b722ac3fdc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6521', 'Diego Centro', 'pendente', 85.21, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-b722ac3fdc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5946', 'Elena Centro', 'concluido', 409.46, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-b722ac3fdc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7551', 'Fábio Centro', 'cancelado', 215.51, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-b722ac3fdc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6979', 'Gisele Centro', 'cancelado', 219.79, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-b722ac3fdc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8409', 'Hugo Centro', 'pendente', 154.09, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-b722ac3fdc');
