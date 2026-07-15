-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c526abe78a
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5132', 'Ana Nota', 'ativo', 461.32, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-c526abe78a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8021', 'Bruno Nota', 'pendente', 110.21, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-c526abe78a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4229', 'Carla Nota', 'pendente', 72.29, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-c526abe78a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8104', 'Diego Nota', 'ativo', 91.04, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-c526abe78a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8411', 'Elena Nota', 'cancelado', 134.11, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-c526abe78a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7028', 'Fábio Nota', 'ativo', 110.28, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-c526abe78a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1331', 'Gisele Nota', 'cancelado', 333.31, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-c526abe78a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9345', 'Hugo Nota', 'pendente', 83.45, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-c526abe78a');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4499', 'Ana Colaborador', 'cancelado', 474.99, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c526abe78a', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1063', 'Bruno Colaborador', 'cancelado', 90.63, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c526abe78a', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8478', 'Carla Colaborador', 'concluido', 244.78, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c526abe78a', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4238', 'Diego Colaborador', 'concluido', 232.38, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c526abe78a', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3922', 'Elena Colaborador', 'concluido', 419.22, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c526abe78a', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4078', 'Fábio Colaborador', 'concluido', 130.78, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c526abe78a', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6626', 'Gisele Colaborador', 'concluido', 416.26, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c526abe78a', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9831', 'Hugo Colaborador', 'cancelado', 378.31, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c526abe78a', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9719', 'Ana Valor', 'cancelado', 137.19, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-c526abe78a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8105', 'Bruno Valor', 'pendente', 401.05, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-c526abe78a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1368', 'Carla Valor', 'ativo', 243.68, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-c526abe78a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3804', 'Diego Valor', 'ativo', 408.04, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-c526abe78a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4380', 'Elena Valor', 'ativo', 213.8, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-c526abe78a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8278', 'Fábio Valor', 'concluido', 152.78, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-c526abe78a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5795', 'Gisele Valor', 'cancelado', 317.95, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-c526abe78a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5848', 'Hugo Valor', 'ativo', 108.48, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-c526abe78a');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6088', 'Ana Centro', 'ativo', 300.88, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-c526abe78a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5720', 'Bruno Centro', 'ativo', 227.2, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-c526abe78a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5926', 'Carla Centro', 'concluido', 399.26, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-c526abe78a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6511', 'Diego Centro', 'cancelado', 345.11, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-c526abe78a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8778', 'Elena Centro', 'concluido', 177.78, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-c526abe78a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4496', 'Fábio Centro', 'ativo', 364.96, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-c526abe78a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3832', 'Gisele Centro', 'ativo', 208.32, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-c526abe78a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2177', 'Hugo Centro', 'pendente', 361.77, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-c526abe78a');
