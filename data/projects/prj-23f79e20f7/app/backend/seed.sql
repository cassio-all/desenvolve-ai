-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-23f79e20f7
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7070', 'Ana Nota', 'concluido', 440.7, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-23f79e20f7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4654', 'Bruno Nota', 'concluido', 206.54, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-23f79e20f7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1146', 'Carla Nota', 'concluido', 161.46, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-23f79e20f7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5884', 'Diego Nota', 'ativo', 258.84, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-23f79e20f7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6303', 'Elena Nota', 'cancelado', 303.03, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-23f79e20f7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6521', 'Fábio Nota', 'pendente', 195.21, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-23f79e20f7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7954', 'Gisele Nota', 'concluido', 289.54, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-23f79e20f7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9045', 'Hugo Nota', 'pendente', 190.45, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-23f79e20f7');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4282', 'Ana Colaborador', 'concluido', 162.82, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-23f79e20f7', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1635', 'Bruno Colaborador', 'cancelado', 26.35, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-23f79e20f7', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4931', 'Carla Colaborador', 'cancelado', 159.31, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-23f79e20f7', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5002', 'Diego Colaborador', 'concluido', 10.02, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-23f79e20f7', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1666', 'Elena Colaborador', 'concluido', 416.66, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-23f79e20f7', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7091', 'Fábio Colaborador', 'cancelado', 320.91, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-23f79e20f7', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4495', 'Gisele Colaborador', 'cancelado', 374.95, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-23f79e20f7', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3179', 'Hugo Colaborador', 'cancelado', 461.79, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-23f79e20f7', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9908', 'Ana Valor', 'ativo', 209.08, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-23f79e20f7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2542', 'Bruno Valor', 'concluido', 165.42, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-23f79e20f7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5827', 'Carla Valor', 'cancelado', 98.27, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-23f79e20f7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4570', 'Diego Valor', 'concluido', 355.7, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-23f79e20f7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4160', 'Elena Valor', 'ativo', 281.6, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-23f79e20f7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6464', 'Fábio Valor', 'ativo', 404.64, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-23f79e20f7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3193', 'Gisele Valor', 'pendente', 201.93, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-23f79e20f7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7438', 'Hugo Valor', 'concluido', 394.38, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-23f79e20f7');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1722', 'Ana Centro', 'concluido', 257.22, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-23f79e20f7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5327', 'Bruno Centro', 'cancelado', 503.27, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-23f79e20f7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2687', 'Carla Centro', 'cancelado', 426.87, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-23f79e20f7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2215', 'Diego Centro', 'cancelado', 12.15, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-23f79e20f7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1048', 'Elena Centro', 'ativo', 100.48, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-23f79e20f7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2176', 'Fábio Centro', 'ativo', 301.76, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-23f79e20f7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9558', 'Gisele Centro', 'concluido', 445.58, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-23f79e20f7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5898', 'Hugo Centro', 'concluido', 158.98, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-23f79e20f7');
