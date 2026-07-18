-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2fe720a8cc
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7226', 'Ana Nota', 'concluido', 52.26, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-2fe720a8cc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2898', 'Bruno Nota', 'concluido', 218.98, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-2fe720a8cc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1376', 'Carla Nota', 'ativo', 323.76, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-2fe720a8cc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3840', 'Diego Nota', 'ativo', 358.4, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-2fe720a8cc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5688', 'Elena Nota', 'ativo', 106.88, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-2fe720a8cc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4662', 'Fábio Nota', 'concluido', 16.62, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-2fe720a8cc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3822', 'Gisele Nota', 'concluido', 358.22, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-2fe720a8cc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5259', 'Hugo Nota', 'cancelado', 22.59, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-2fe720a8cc');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6566', 'Ana Colaborador', 'concluido', 115.66, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-2fe720a8cc', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1258', 'Bruno Colaborador', 'concluido', 312.58, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-2fe720a8cc', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7769', 'Carla Colaborador', 'pendente', 197.69, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-2fe720a8cc', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4748', 'Diego Colaborador', 'ativo', 357.48, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-2fe720a8cc', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5136', 'Elena Colaborador', 'ativo', 421.36, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-2fe720a8cc', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7262', 'Fábio Colaborador', 'concluido', 372.62, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-2fe720a8cc', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1059', 'Gisele Colaborador', 'cancelado', 320.59, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-2fe720a8cc', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3506', 'Hugo Colaborador', 'concluido', 125.06, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-2fe720a8cc', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6340', 'Ana Valor', 'ativo', 23.4, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-2fe720a8cc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8626', 'Bruno Valor', 'concluido', 496.26, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-2fe720a8cc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2448', 'Carla Valor', 'ativo', 44.48, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-2fe720a8cc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2821', 'Diego Valor', 'pendente', 308.21, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-2fe720a8cc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6160', 'Elena Valor', 'ativo', 441.6, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-2fe720a8cc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2544', 'Fábio Valor', 'ativo', 85.44, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-2fe720a8cc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5522', 'Gisele Valor', 'concluido', 455.22, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-2fe720a8cc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1698', 'Hugo Valor', 'concluido', 366.98, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-2fe720a8cc');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7761', 'Ana Centro', 'pendente', 237.61, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-2fe720a8cc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1314', 'Bruno Centro', 'concluido', 473.14, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-2fe720a8cc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3110', 'Carla Centro', 'concluido', 71.1, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-2fe720a8cc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4856', 'Diego Centro', 'ativo', 68.56, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-2fe720a8cc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6246', 'Elena Centro', 'concluido', 122.46, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-2fe720a8cc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7820', 'Fábio Centro', 'ativo', 298.2, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-2fe720a8cc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2349', 'Gisele Centro', 'pendente', 33.49, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-2fe720a8cc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4189', 'Hugo Centro', 'pendente', 321.89, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-2fe720a8cc');
