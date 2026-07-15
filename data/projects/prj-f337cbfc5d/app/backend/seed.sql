-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-f337cbfc5d
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3703', 'Ana Nota', 'cancelado', 287.03, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-f337cbfc5d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7526', 'Bruno Nota', 'concluido', 465.26, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-f337cbfc5d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3361', 'Carla Nota', 'pendente', 203.61, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-f337cbfc5d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9304', 'Diego Nota', 'ativo', 73.04, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-f337cbfc5d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3536', 'Elena Nota', 'ativo', 325.36, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-f337cbfc5d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9038', 'Fábio Nota', 'concluido', 190.38, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-f337cbfc5d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4899', 'Gisele Nota', 'cancelado', 118.99, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-f337cbfc5d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8511', 'Hugo Nota', 'cancelado', 125.11, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-f337cbfc5d');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3249', 'Ana Colaborador', 'pendente', 442.49, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-f337cbfc5d', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4035', 'Bruno Colaborador', 'cancelado', 260.35, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-f337cbfc5d', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9232', 'Carla Colaborador', 'ativo', 302.32, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-f337cbfc5d', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4411', 'Diego Colaborador', 'cancelado', 484.11, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-f337cbfc5d', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9024', 'Elena Colaborador', 'ativo', 500.24, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-f337cbfc5d', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9328', 'Fábio Colaborador', 'ativo', 273.28, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-f337cbfc5d', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5587', 'Gisele Colaborador', 'cancelado', 475.87, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-f337cbfc5d', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7066', 'Hugo Colaborador', 'concluido', 500.66, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-f337cbfc5d', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8002', 'Ana Valor', 'concluido', 50.02, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-f337cbfc5d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5228', 'Bruno Valor', 'ativo', 482.28, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-f337cbfc5d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9088', 'Carla Valor', 'ativo', 160.88, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-f337cbfc5d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3010', 'Diego Valor', 'concluido', 130.1, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-f337cbfc5d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6441', 'Elena Valor', 'pendente', 264.41, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-f337cbfc5d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8169', 'Fábio Valor', 'pendente', 301.69, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-f337cbfc5d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9677', 'Gisele Valor', 'pendente', 106.77, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-f337cbfc5d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4225', 'Hugo Valor', 'pendente', 42.25, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-f337cbfc5d');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4310', 'Ana Centro', 'concluido', 243.1, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-f337cbfc5d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5110', 'Bruno Centro', 'concluido', 221.1, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-f337cbfc5d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6073', 'Carla Centro', 'pendente', 440.73, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-f337cbfc5d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5176', 'Diego Centro', 'ativo', 91.76, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-f337cbfc5d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4339', 'Elena Centro', 'cancelado', 133.39, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-f337cbfc5d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7408', 'Fábio Centro', 'ativo', 264.08, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-f337cbfc5d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1119', 'Gisele Centro', 'cancelado', 181.19, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-f337cbfc5d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6075', 'Hugo Centro', 'cancelado', 140.75, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-f337cbfc5d');
