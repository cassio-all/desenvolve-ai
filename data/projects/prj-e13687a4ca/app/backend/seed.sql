-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e13687a4ca
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5881', 'Ana Nota', 'pendente', 108.81, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-e13687a4ca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3591', 'Bruno Nota', 'cancelado', 135.91, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-e13687a4ca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5726', 'Carla Nota', 'concluido', 217.26, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-e13687a4ca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1047', 'Diego Nota', 'cancelado', 330.47, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-e13687a4ca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6492', 'Elena Nota', 'ativo', 164.92, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-e13687a4ca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4028', 'Fábio Nota', 'ativo', 190.28, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-e13687a4ca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5874', 'Gisele Nota', 'concluido', 228.74, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-e13687a4ca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9952', 'Hugo Nota', 'ativo', 489.52, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-e13687a4ca');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1757', 'Ana Colaborador', 'pendente', 507.57, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e13687a4ca', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9324', 'Bruno Colaborador', 'ativo', 73.24, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e13687a4ca', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6403', 'Carla Colaborador', 'cancelado', 404.03, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e13687a4ca', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9036', 'Diego Colaborador', 'ativo', 60.36, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e13687a4ca', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1873', 'Elena Colaborador', 'pendente', 338.73, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e13687a4ca', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8099', 'Fábio Colaborador', 'cancelado', 130.99, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e13687a4ca', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8689', 'Gisele Colaborador', 'pendente', 496.89, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e13687a4ca', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3913', 'Hugo Colaborador', 'pendente', 239.13, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e13687a4ca', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9428', 'Ana Valor', 'ativo', 384.28, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-e13687a4ca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5274', 'Bruno Valor', 'concluido', 312.74, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-e13687a4ca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4629', 'Carla Valor', 'pendente', 376.29, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-e13687a4ca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1798', 'Diego Valor', 'concluido', 407.98, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-e13687a4ca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2288', 'Elena Valor', 'ativo', 72.88, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-e13687a4ca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8067', 'Fábio Valor', 'cancelado', 80.67, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-e13687a4ca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2301', 'Gisele Valor', 'pendente', 163.01, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-e13687a4ca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5090', 'Hugo Valor', 'concluido', 310.9, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-e13687a4ca');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8297', 'Ana Centro', 'pendente', 372.97, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-e13687a4ca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8525', 'Bruno Centro', 'pendente', 205.25, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-e13687a4ca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6930', 'Carla Centro', 'concluido', 239.3, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-e13687a4ca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7310', 'Diego Centro', 'concluido', 223.1, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-e13687a4ca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4407', 'Elena Centro', 'cancelado', 224.07, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-e13687a4ca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6927', 'Fábio Centro', 'cancelado', 359.27, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-e13687a4ca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3686', 'Gisele Centro', 'concluido', 106.86, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-e13687a4ca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5408', 'Hugo Centro', 'ativo', 384.08, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-e13687a4ca');
