-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-401b9b5e88
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5193', 'Ana Nota', 'pendente', 361.93, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-401b9b5e88');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6650', 'Bruno Nota', 'concluido', 376.5, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-401b9b5e88');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4798', 'Carla Nota', 'concluido', 167.98, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-401b9b5e88');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8796', 'Diego Nota', 'ativo', 407.96, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-401b9b5e88');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9428', 'Elena Nota', 'ativo', 374.28, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-401b9b5e88');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4885', 'Fábio Nota', 'pendente', 338.85, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-401b9b5e88');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5986', 'Gisele Nota', 'concluido', 259.86, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-401b9b5e88');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7793', 'Hugo Nota', 'pendente', 267.93, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-401b9b5e88');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1501', 'Ana Colaborador', 'pendente', 255.01, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-401b9b5e88', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8196', 'Bruno Colaborador', 'ativo', 41.96, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-401b9b5e88', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9764', 'Carla Colaborador', 'ativo', 77.64, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-401b9b5e88', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1906', 'Diego Colaborador', 'concluido', 439.06, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-401b9b5e88', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9826', 'Elena Colaborador', 'concluido', 308.26, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-401b9b5e88', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7321', 'Fábio Colaborador', 'pendente', 503.21, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-401b9b5e88', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5159', 'Gisele Colaborador', 'cancelado', 471.59, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-401b9b5e88', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4087', 'Hugo Colaborador', 'cancelado', 130.87, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-401b9b5e88', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2501', 'Ana Valor', 'pendente', 175.01, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-401b9b5e88');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3583', 'Bruno Valor', 'cancelado', 235.83, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-401b9b5e88');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1429', 'Carla Valor', 'pendente', 154.29, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-401b9b5e88');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6350', 'Diego Valor', 'concluido', 313.5, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-401b9b5e88');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5431', 'Elena Valor', 'cancelado', 54.31, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-401b9b5e88');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9447', 'Fábio Valor', 'cancelado', 184.47, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-401b9b5e88');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3486', 'Gisele Valor', 'concluido', 124.86, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-401b9b5e88');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9538', 'Hugo Valor', 'concluido', 305.38, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-401b9b5e88');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2123', 'Ana Centro', 'cancelado', 211.23, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-401b9b5e88');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4379', 'Bruno Centro', 'cancelado', 133.79, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-401b9b5e88');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8791', 'Carla Centro', 'cancelado', 127.91, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-401b9b5e88');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1679', 'Diego Centro', 'cancelado', 156.79, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-401b9b5e88');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3699', 'Elena Centro', 'cancelado', 76.99, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-401b9b5e88');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8276', 'Fábio Centro', 'ativo', 472.76, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-401b9b5e88');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9673', 'Gisele Centro', 'pendente', 416.73, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-401b9b5e88');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3975', 'Hugo Centro', 'cancelado', 319.75, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-401b9b5e88');
