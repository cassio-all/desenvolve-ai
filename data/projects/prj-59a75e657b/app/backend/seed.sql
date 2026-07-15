-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-59a75e657b
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5721', 'Ana Nota', 'pendente', 237.21, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-59a75e657b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3794', 'Bruno Nota', 'concluido', 157.94, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-59a75e657b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3230', 'Carla Nota', 'concluido', 82.3, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-59a75e657b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4106', 'Diego Nota', 'concluido', 441.06, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-59a75e657b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9678', 'Elena Nota', 'concluido', 16.78, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-59a75e657b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2118', 'Fábio Nota', 'concluido', 491.18, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-59a75e657b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3170', 'Gisele Nota', 'concluido', 381.7, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-59a75e657b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7791', 'Hugo Nota', 'cancelado', 87.91, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-59a75e657b');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8869', 'Ana Colaborador', 'pendente', 298.69, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-59a75e657b', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7445', 'Bruno Colaborador', 'pendente', 94.45, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-59a75e657b', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2434', 'Carla Colaborador', 'concluido', 34.34, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-59a75e657b', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3523', 'Diego Colaborador', 'cancelado', 265.23, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-59a75e657b', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6319', 'Elena Colaborador', 'cancelado', 263.19, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-59a75e657b', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2106', 'Fábio Colaborador', 'concluido', 271.06, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-59a75e657b', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9886', 'Gisele Colaborador', 'concluido', 458.86, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-59a75e657b', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8944', 'Hugo Colaborador', 'ativo', 19.44, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-59a75e657b', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2319', 'Ana Valor', 'cancelado', 233.19, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-59a75e657b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5265', 'Bruno Valor', 'pendente', 412.65, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-59a75e657b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7089', 'Carla Valor', 'pendente', 150.89, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-59a75e657b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1608', 'Diego Valor', 'ativo', 396.08, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-59a75e657b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2216', 'Elena Valor', 'ativo', 352.16, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-59a75e657b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3479', 'Fábio Valor', 'cancelado', 84.79, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-59a75e657b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9714', 'Gisele Valor', 'concluido', 57.14, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-59a75e657b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6643', 'Hugo Valor', 'cancelado', 286.43, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-59a75e657b');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9741', 'Ana Centro', 'pendente', 107.41, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-59a75e657b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3968', 'Bruno Centro', 'ativo', 319.68, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-59a75e657b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7031', 'Carla Centro', 'cancelado', 280.31, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-59a75e657b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7601', 'Diego Centro', 'pendente', 26.01, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-59a75e657b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1699', 'Elena Centro', 'cancelado', 86.99, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-59a75e657b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3322', 'Fábio Centro', 'concluido', 243.22, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-59a75e657b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2698', 'Gisele Centro', 'concluido', 16.98, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-59a75e657b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5235', 'Hugo Centro', 'cancelado', 122.35, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-59a75e657b');
