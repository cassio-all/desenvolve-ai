-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3c10688a6f
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7545', 'Ana Nota', 'pendente', 205.45, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-3c10688a6f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7009', 'Bruno Nota', 'pendente', 150.09, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-3c10688a6f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1666', 'Carla Nota', 'concluido', 196.66, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-3c10688a6f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8559', 'Diego Nota', 'cancelado', 265.59, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-3c10688a6f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2014', 'Elena Nota', 'concluido', 360.14, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-3c10688a6f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9708', 'Fábio Nota', 'ativo', 187.08, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-3c10688a6f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6215', 'Gisele Nota', 'cancelado', 162.15, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-3c10688a6f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3032', 'Hugo Nota', 'ativo', 290.32, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-3c10688a6f');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7829', 'Ana Colaborador', 'pendente', 468.29, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3c10688a6f', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3034', 'Bruno Colaborador', 'concluido', 280.34, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3c10688a6f', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9173', 'Carla Colaborador', 'pendente', 271.73, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3c10688a6f', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8525', 'Diego Colaborador', 'pendente', 75.25, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3c10688a6f', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8623', 'Elena Colaborador', 'cancelado', 466.23, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3c10688a6f', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5702', 'Fábio Colaborador', 'concluido', 287.02, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3c10688a6f', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6610', 'Gisele Colaborador', 'concluido', 26.1, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3c10688a6f', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3009', 'Hugo Colaborador', 'pendente', 360.09, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3c10688a6f', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5049', 'Ana Valor', 'pendente', 120.49, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-3c10688a6f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5256', 'Bruno Valor', 'ativo', 12.56, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-3c10688a6f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9467', 'Carla Valor', 'cancelado', 444.67, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-3c10688a6f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4009', 'Diego Valor', 'pendente', 410.09, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-3c10688a6f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1787', 'Elena Valor', 'cancelado', 167.87, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-3c10688a6f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3942', 'Fábio Valor', 'concluido', 269.42, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-3c10688a6f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9540', 'Gisele Valor', 'ativo', 415.4, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-3c10688a6f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4616', 'Hugo Valor', 'ativo', 376.16, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-3c10688a6f');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7668', 'Ana Centro', 'ativo', 26.68, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-3c10688a6f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5192', 'Bruno Centro', 'ativo', 361.92, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-3c10688a6f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3009', 'Carla Centro', 'pendente', 100.09, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-3c10688a6f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7448', 'Diego Centro', 'ativo', 304.48, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-3c10688a6f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4925', 'Elena Centro', 'pendente', 259.25, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-3c10688a6f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5524', 'Fábio Centro', 'ativo', 325.24, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-3c10688a6f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4870', 'Gisele Centro', 'concluido', 448.7, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-3c10688a6f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9203', 'Hugo Centro', 'cancelado', 72.03, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-3c10688a6f');
