-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-907d86501c
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4892', 'Ana Nota', 'ativo', 338.92, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-907d86501c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4781', 'Bruno Nota', 'pendente', 287.81, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-907d86501c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7905', 'Carla Nota', 'pendente', 129.05, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-907d86501c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4689', 'Diego Nota', 'pendente', 456.89, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-907d86501c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7767', 'Elena Nota', 'cancelado', 257.67, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-907d86501c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5660', 'Fábio Nota', 'ativo', 386.6, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-907d86501c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7105', 'Gisele Nota', 'pendente', 491.05, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-907d86501c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2818', 'Hugo Nota', 'concluido', 318.18, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-907d86501c');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3929', 'Ana Colaborador', 'pendente', 389.29, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-907d86501c', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3099', 'Bruno Colaborador', 'cancelado', 290.99, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-907d86501c', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1960', 'Carla Colaborador', 'ativo', 189.6, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-907d86501c', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6609', 'Diego Colaborador', 'pendente', 166.09, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-907d86501c', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6559', 'Elena Colaborador', 'cancelado', 295.59, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-907d86501c', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9633', 'Fábio Colaborador', 'pendente', 286.33, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-907d86501c', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3799', 'Gisele Colaborador', 'cancelado', 347.99, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-907d86501c', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1380', 'Hugo Colaborador', 'ativo', 183.8, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-907d86501c', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2506', 'Ana Valor', 'concluido', 35.06, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-907d86501c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3582', 'Bruno Valor', 'concluido', 105.82, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-907d86501c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6955', 'Carla Valor', 'cancelado', 199.55, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-907d86501c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3077', 'Diego Valor', 'pendente', 80.77, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-907d86501c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6729', 'Elena Valor', 'pendente', 237.29, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-907d86501c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2941', 'Fábio Valor', 'pendente', 279.41, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-907d86501c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5680', 'Gisele Valor', 'ativo', 66.8, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-907d86501c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6565', 'Hugo Valor', 'pendente', 75.65, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-907d86501c');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4056', 'Ana Centro', 'ativo', 10.56, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-907d86501c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3007', 'Bruno Centro', 'cancelado', 350.07, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-907d86501c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6773', 'Carla Centro', 'pendente', 287.73, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-907d86501c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4818', 'Diego Centro', 'concluido', 148.18, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-907d86501c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7511', 'Elena Centro', 'cancelado', 15.11, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-907d86501c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4049', 'Fábio Centro', 'pendente', 60.49, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-907d86501c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2046', 'Gisele Centro', 'concluido', 430.46, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-907d86501c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8687', 'Hugo Centro', 'cancelado', 186.87, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-907d86501c');
