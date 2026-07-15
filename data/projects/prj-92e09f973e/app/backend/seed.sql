-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-92e09f973e
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5405', 'Ana Nota', 'pendente', 434.05, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-92e09f973e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3441', 'Bruno Nota', 'pendente', 414.41, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-92e09f973e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4977', 'Carla Nota', 'pendente', 59.77, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-92e09f973e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9149', 'Diego Nota', 'pendente', 231.49, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-92e09f973e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8872', 'Elena Nota', 'ativo', 448.72, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-92e09f973e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4131', 'Fábio Nota', 'cancelado', 171.31, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-92e09f973e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9675', 'Gisele Nota', 'cancelado', 126.75, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-92e09f973e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1654', 'Hugo Nota', 'concluido', 466.54, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-92e09f973e');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4513', 'Ana Colaborador', 'pendente', 75.13, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-92e09f973e', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3797', 'Bruno Colaborador', 'pendente', 57.97, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-92e09f973e', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1517', 'Carla Colaborador', 'pendente', 415.17, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-92e09f973e', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6669', 'Diego Colaborador', 'pendente', 376.69, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-92e09f973e', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1072', 'Elena Colaborador', 'ativo', 10.72, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-92e09f973e', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5289', 'Fábio Colaborador', 'pendente', 192.89, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-92e09f973e', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8038', 'Gisele Colaborador', 'concluido', 450.38, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-92e09f973e', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7447', 'Hugo Colaborador', 'cancelado', 324.47, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-92e09f973e', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1036', 'Ana Valor', 'ativo', 320.36, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-92e09f973e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2064', 'Bruno Valor', 'ativo', 440.64, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-92e09f973e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2606', 'Carla Valor', 'concluido', 476.06, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-92e09f973e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5287', 'Diego Valor', 'cancelado', 482.87, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-92e09f973e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3281', 'Elena Valor', 'pendente', 302.81, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-92e09f973e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9630', 'Fábio Valor', 'concluido', 216.3, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-92e09f973e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3021', 'Gisele Valor', 'pendente', 20.21, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-92e09f973e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2218', 'Hugo Valor', 'concluido', 232.18, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-92e09f973e');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4380', 'Ana Centro', 'ativo', 423.8, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-92e09f973e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2594', 'Bruno Centro', 'concluido', 275.94, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-92e09f973e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8286', 'Carla Centro', 'concluido', 442.86, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-92e09f973e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5276', 'Diego Centro', 'ativo', 122.76, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-92e09f973e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9949', 'Elena Centro', 'pendente', 359.49, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-92e09f973e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2553', 'Fábio Centro', 'pendente', 255.53, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-92e09f973e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4757', 'Gisele Centro', 'pendente', 207.57, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-92e09f973e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3459', 'Hugo Centro', 'cancelado', 14.59, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-92e09f973e');
