-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d3b5788f8e
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5107', 'Ana Nota', 'cancelado', 351.07, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d3b5788f8e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6189', 'Bruno Nota', 'pendente', 261.89, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d3b5788f8e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8693', 'Carla Nota', 'pendente', 456.93, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d3b5788f8e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5087', 'Diego Nota', 'cancelado', 220.87, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d3b5788f8e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4365', 'Elena Nota', 'pendente', 243.65, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d3b5788f8e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4994', 'Fábio Nota', 'concluido', 349.94, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d3b5788f8e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6942', 'Gisele Nota', 'concluido', 439.42, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d3b5788f8e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3421', 'Hugo Nota', 'pendente', 484.21, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d3b5788f8e');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9376', 'Ana Colaborador', 'ativo', 453.76, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d3b5788f8e', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7087', 'Bruno Colaborador', 'cancelado', 210.87, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d3b5788f8e', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1463', 'Carla Colaborador', 'cancelado', 154.63, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d3b5788f8e', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3559', 'Diego Colaborador', 'cancelado', 145.59, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d3b5788f8e', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2157', 'Elena Colaborador', 'pendente', 331.57, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d3b5788f8e', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9792', 'Fábio Colaborador', 'ativo', 327.92, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d3b5788f8e', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9509', 'Gisele Colaborador', 'pendente', 505.09, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d3b5788f8e', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2575', 'Hugo Colaborador', 'cancelado', 285.75, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d3b5788f8e', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6266', 'Ana Valor', 'concluido', 362.66, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d3b5788f8e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9284', 'Bruno Valor', 'ativo', 392.84, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d3b5788f8e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9583', 'Carla Valor', 'cancelado', 75.83, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d3b5788f8e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3801', 'Diego Valor', 'pendente', 328.01, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d3b5788f8e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3837', 'Elena Valor', 'pendente', 138.37, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d3b5788f8e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1207', 'Fábio Valor', 'cancelado', 432.07, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d3b5788f8e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1278', 'Gisele Valor', 'concluido', 402.78, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d3b5788f8e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8057', 'Hugo Valor', 'pendente', 370.57, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d3b5788f8e');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1482', 'Ana Centro', 'concluido', 314.82, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d3b5788f8e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9942', 'Bruno Centro', 'concluido', 139.42, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d3b5788f8e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5704', 'Carla Centro', 'ativo', 377.04, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d3b5788f8e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2219', 'Diego Centro', 'cancelado', 112.19, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d3b5788f8e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3080', 'Elena Centro', 'ativo', 500.8, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d3b5788f8e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1269', 'Fábio Centro', 'pendente', 22.69, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d3b5788f8e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1458', 'Gisele Centro', 'concluido', 134.58, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d3b5788f8e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5131', 'Hugo Centro', 'cancelado', 291.31, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d3b5788f8e');
