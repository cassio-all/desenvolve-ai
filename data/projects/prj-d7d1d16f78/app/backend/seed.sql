-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d7d1d16f78
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7166', 'Ana Nota', 'concluido', 381.66, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d7d1d16f78');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2371', 'Bruno Nota', 'cancelado', 213.71, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d7d1d16f78');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9147', 'Carla Nota', 'cancelado', 341.47, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d7d1d16f78');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8710', 'Diego Nota', 'concluido', 17.1, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d7d1d16f78');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7084', 'Elena Nota', 'ativo', 290.84, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d7d1d16f78');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7619', 'Fábio Nota', 'cancelado', 256.19, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d7d1d16f78');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8804', 'Gisele Nota', 'ativo', 168.04, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d7d1d16f78');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6244', 'Hugo Nota', 'ativo', 42.44, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d7d1d16f78');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9153', 'Ana Colaborador', 'pendente', 41.53, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d7d1d16f78', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6738', 'Bruno Colaborador', 'concluido', 307.38, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d7d1d16f78', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7888', 'Carla Colaborador', 'ativo', 138.88, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d7d1d16f78', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9611', 'Diego Colaborador', 'cancelado', 326.11, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d7d1d16f78', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7404', 'Elena Colaborador', 'ativo', 484.04, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d7d1d16f78', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3338', 'Fábio Colaborador', 'concluido', 273.38, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d7d1d16f78', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5121', 'Gisele Colaborador', 'pendente', 481.21, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d7d1d16f78', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3509', 'Hugo Colaborador', 'pendente', 45.09, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d7d1d16f78', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4835', 'Ana Valor', 'cancelado', 448.35, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d7d1d16f78');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2281', 'Bruno Valor', 'pendente', 132.81, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d7d1d16f78');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4114', 'Carla Valor', 'concluido', 371.14, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d7d1d16f78');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9364', 'Diego Valor', 'ativo', 233.64, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d7d1d16f78');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5822', 'Elena Valor', 'concluido', 168.22, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d7d1d16f78');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8094', 'Fábio Valor', 'concluido', 20.94, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d7d1d16f78');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7627', 'Gisele Valor', 'cancelado', 276.27, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d7d1d16f78');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6256', 'Hugo Valor', 'ativo', 402.56, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d7d1d16f78');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5808', 'Ana Centro', 'ativo', 88.08, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d7d1d16f78');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5733', 'Bruno Centro', 'pendente', 197.33, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d7d1d16f78');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3216', 'Carla Centro', 'ativo', 452.16, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d7d1d16f78');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8284', 'Diego Centro', 'ativo', 302.84, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d7d1d16f78');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7836', 'Elena Centro', 'ativo', 58.36, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d7d1d16f78');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9670', 'Fábio Centro', 'concluido', 466.7, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d7d1d16f78');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2736', 'Gisele Centro', 'ativo', 377.36, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d7d1d16f78');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9653', 'Hugo Centro', 'pendente', 16.53, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d7d1d16f78');
