-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b47279929e
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6479', 'Ana Nota', 'cancelado', 254.79, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-b47279929e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7198', 'Bruno Nota', 'concluido', 201.98, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-b47279929e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6061', 'Carla Nota', 'pendente', 200.61, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-b47279929e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6164', 'Diego Nota', 'ativo', 251.64, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-b47279929e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1134', 'Elena Nota', 'concluido', 181.34, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-b47279929e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2836', 'Fábio Nota', 'ativo', 268.36, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-b47279929e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1663', 'Gisele Nota', 'cancelado', 276.63, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-b47279929e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1280', 'Hugo Nota', 'ativo', 502.8, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-b47279929e');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7977', 'Ana Colaborador', 'pendente', 219.77, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b47279929e', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2864', 'Bruno Colaborador', 'ativo', 78.64, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b47279929e', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2928', 'Carla Colaborador', 'ativo', 89.28, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b47279929e', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9276', 'Diego Colaborador', 'ativo', 462.76, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b47279929e', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1262', 'Elena Colaborador', 'concluido', 32.62, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b47279929e', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2635', 'Fábio Colaborador', 'cancelado', 496.35, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b47279929e', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7831', 'Gisele Colaborador', 'cancelado', 328.31, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b47279929e', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8097', 'Hugo Colaborador', 'pendente', 200.97, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b47279929e', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2977', 'Ana Valor', 'pendente', 39.77, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-b47279929e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8357', 'Bruno Valor', 'pendente', 273.57, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-b47279929e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2590', 'Carla Valor', 'concluido', 165.9, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-b47279929e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2727', 'Diego Valor', 'cancelado', 77.27, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-b47279929e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5999', 'Elena Valor', 'cancelado', 379.99, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-b47279929e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8786', 'Fábio Valor', 'concluido', 337.86, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-b47279929e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9507', 'Gisele Valor', 'cancelado', 175.07, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-b47279929e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4624', 'Hugo Valor', 'ativo', 346.24, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-b47279929e');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9998', 'Ana Centro', 'concluido', 439.98, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-b47279929e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9409', 'Bruno Centro', 'pendente', 484.09, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-b47279929e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1043', 'Carla Centro', 'cancelado', 60.43, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-b47279929e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7484', 'Diego Centro', 'ativo', 354.84, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-b47279929e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8464', 'Elena Centro', 'ativo', 424.64, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-b47279929e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9061', 'Fábio Centro', 'pendente', 80.61, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-b47279929e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6801', 'Gisele Centro', 'pendente', 358.01, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-b47279929e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7511', 'Hugo Centro', 'cancelado', 125.11, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-b47279929e');
