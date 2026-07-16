-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ef416eafa3
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9254', 'Ana Nota', 'concluido', 322.54, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-ef416eafa3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4870', 'Bruno Nota', 'concluido', 478.7, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-ef416eafa3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4817', 'Carla Nota', 'pendente', 218.17, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-ef416eafa3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7128', 'Diego Nota', 'ativo', 431.28, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-ef416eafa3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2290', 'Elena Nota', 'concluido', 322.9, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-ef416eafa3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9644', 'Fábio Nota', 'ativo', 276.44, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-ef416eafa3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5768', 'Gisele Nota', 'ativo', 467.68, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-ef416eafa3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2306', 'Hugo Nota', 'concluido', 263.06, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-ef416eafa3');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6538', 'Ana Colaborador', 'concluido', 75.38, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ef416eafa3', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6681', 'Bruno Colaborador', 'pendente', 66.81, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ef416eafa3', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6487', 'Carla Colaborador', 'cancelado', 164.87, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ef416eafa3', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1039', 'Diego Colaborador', 'cancelado', 200.39, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ef416eafa3', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4899', 'Elena Colaborador', 'cancelado', 338.99, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ef416eafa3', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5506', 'Fábio Colaborador', 'concluido', 45.06, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ef416eafa3', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6595', 'Gisele Colaborador', 'cancelado', 365.95, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ef416eafa3', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7395', 'Hugo Colaborador', 'cancelado', 423.95, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ef416eafa3', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1842', 'Ana Valor', 'concluido', 298.42, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-ef416eafa3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7067', 'Bruno Valor', 'cancelado', 330.67, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-ef416eafa3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5324', 'Carla Valor', 'ativo', 413.24, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-ef416eafa3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3914', 'Diego Valor', 'concluido', 69.14, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-ef416eafa3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8745', 'Elena Valor', 'pendente', 37.45, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-ef416eafa3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5315', 'Fábio Valor', 'cancelado', 213.15, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-ef416eafa3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9105', 'Gisele Valor', 'pendente', 491.05, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-ef416eafa3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6050', 'Hugo Valor', 'concluido', 220.5, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-ef416eafa3');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8017', 'Ana Centro', 'pendente', 30.17, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-ef416eafa3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2546', 'Bruno Centro', 'concluido', 35.46, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-ef416eafa3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4939', 'Carla Centro', 'cancelado', 39.39, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-ef416eafa3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2355', 'Diego Centro', 'cancelado', 263.55, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-ef416eafa3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3730', 'Elena Centro', 'concluido', 317.3, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-ef416eafa3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9663', 'Fábio Centro', 'cancelado', 116.63, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-ef416eafa3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5788', 'Gisele Centro', 'ativo', 417.88, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-ef416eafa3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5525', 'Hugo Centro', 'pendente', 385.25, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-ef416eafa3');
