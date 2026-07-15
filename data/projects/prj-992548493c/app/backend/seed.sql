-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-992548493c
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7042', 'Ana Nota', 'concluido', 210.42, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-992548493c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8150', 'Bruno Nota', 'concluido', 181.5, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-992548493c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3839', 'Carla Nota', 'cancelado', 68.39, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-992548493c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8380', 'Diego Nota', 'ativo', 33.8, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-992548493c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9430', 'Elena Nota', 'concluido', 174.3, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-992548493c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9109', 'Fábio Nota', 'pendente', 421.09, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-992548493c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5941', 'Gisele Nota', 'pendente', 29.41, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-992548493c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7030', 'Hugo Nota', 'concluido', 10.3, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-992548493c');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1937', 'Ana Colaborador', 'pendente', 239.37, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-992548493c', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2769', 'Bruno Colaborador', 'pendente', 407.69, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-992548493c', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7124', 'Carla Colaborador', 'ativo', 431.24, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-992548493c', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6127', 'Diego Colaborador', 'cancelado', 81.27, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-992548493c', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5342', 'Elena Colaborador', 'concluido', 63.42, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-992548493c', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4429', 'Fábio Colaborador', 'pendente', 254.29, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-992548493c', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6988', 'Gisele Colaborador', 'ativo', 69.88, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-992548493c', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1115', 'Hugo Colaborador', 'cancelado', 271.15, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-992548493c', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4711', 'Ana Valor', 'cancelado', 507.11, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-992548493c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9818', 'Bruno Valor', 'concluido', 488.18, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-992548493c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4597', 'Carla Valor', 'pendente', 205.97, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-992548493c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6364', 'Diego Valor', 'ativo', 443.64, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-992548493c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6824', 'Elena Valor', 'ativo', 338.24, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-992548493c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3394', 'Fábio Valor', 'concluido', 473.94, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-992548493c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8447', 'Gisele Valor', 'cancelado', 94.47, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-992548493c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7609', 'Hugo Valor', 'pendente', 26.09, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-992548493c');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6566', 'Ana Centro', 'concluido', 105.66, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-992548493c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7212', 'Bruno Centro', 'ativo', 452.12, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-992548493c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6121', 'Carla Centro', 'pendente', 201.21, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-992548493c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7432', 'Diego Centro', 'ativo', 224.32, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-992548493c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2355', 'Elena Centro', 'cancelado', 113.55, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-992548493c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4755', 'Fábio Centro', 'cancelado', 77.55, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-992548493c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9336', 'Gisele Centro', 'ativo', 453.36, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-992548493c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7340', 'Hugo Centro', 'ativo', 73.4, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-992548493c');
