-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-1eb5270d6d
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6616', 'Ana Nota', 'ativo', 56.16, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-1eb5270d6d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3087', 'Bruno Nota', 'cancelado', 380.87, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-1eb5270d6d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1370', 'Carla Nota', 'concluido', 303.7, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-1eb5270d6d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5114', 'Diego Nota', 'concluido', 411.14, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-1eb5270d6d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2402', 'Elena Nota', 'concluido', 454.02, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-1eb5270d6d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6354', 'Fábio Nota', 'concluido', 223.54, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-1eb5270d6d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3179', 'Gisele Nota', 'cancelado', 81.79, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-1eb5270d6d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6487', 'Hugo Nota', 'cancelado', 254.87, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-1eb5270d6d');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9794', 'Ana Colaborador', 'concluido', 347.94, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-1eb5270d6d', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9974', 'Bruno Colaborador', 'concluido', 489.74, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-1eb5270d6d', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5644', 'Carla Colaborador', 'ativo', 26.44, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-1eb5270d6d', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5242', 'Diego Colaborador', 'concluido', 52.42, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-1eb5270d6d', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5669', 'Elena Colaborador', 'pendente', 196.69, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-1eb5270d6d', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4355', 'Fábio Colaborador', 'cancelado', 443.55, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-1eb5270d6d', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7426', 'Gisele Colaborador', 'concluido', 344.26, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-1eb5270d6d', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7460', 'Hugo Colaborador', 'ativo', 164.6, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-1eb5270d6d', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2701', 'Ana Valor', 'pendente', 247.01, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-1eb5270d6d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3326', 'Bruno Valor', 'concluido', 433.26, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-1eb5270d6d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8781', 'Carla Valor', 'pendente', 397.81, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-1eb5270d6d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9060', 'Diego Valor', 'ativo', 480.6, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-1eb5270d6d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5531', 'Elena Valor', 'cancelado', 155.31, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-1eb5270d6d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7395', 'Fábio Valor', 'cancelado', 353.95, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-1eb5270d6d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6862', 'Gisele Valor', 'concluido', 398.62, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-1eb5270d6d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7988', 'Hugo Valor', 'ativo', 329.88, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-1eb5270d6d');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2951', 'Ana Centro', 'cancelado', 159.51, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-1eb5270d6d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8899', 'Bruno Centro', 'cancelado', 478.99, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-1eb5270d6d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9075', 'Carla Centro', 'cancelado', 490.75, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-1eb5270d6d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6468', 'Diego Centro', 'ativo', 14.68, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-1eb5270d6d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3133', 'Elena Centro', 'pendente', 211.33, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-1eb5270d6d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5975', 'Fábio Centro', 'cancelado', 139.75, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-1eb5270d6d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3910', 'Gisele Centro', 'concluido', 29.1, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-1eb5270d6d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1750', 'Hugo Centro', 'concluido', 407.5, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-1eb5270d6d');
