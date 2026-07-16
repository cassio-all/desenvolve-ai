-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-f74c718e13
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8485', 'Ana Nota', 'pendente', 184.85, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-f74c718e13');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8550', 'Bruno Nota', 'concluido', 45.5, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-f74c718e13');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2184', 'Carla Nota', 'ativo', 321.84, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-f74c718e13');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4001', 'Diego Nota', 'pendente', 470.01, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-f74c718e13');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3176', 'Elena Nota', 'ativo', 81.76, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-f74c718e13');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1103', 'Fábio Nota', 'cancelado', 451.03, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-f74c718e13');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1328', 'Gisele Nota', 'ativo', 493.28, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-f74c718e13');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4517', 'Hugo Nota', 'pendente', 65.17, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-f74c718e13');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3276', 'Ana Colaborador', 'ativo', 132.76, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-f74c718e13', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1543', 'Bruno Colaborador', 'cancelado', 35.43, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-f74c718e13', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1491', 'Carla Colaborador', 'cancelado', 34.91, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-f74c718e13', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5979', 'Diego Colaborador', 'cancelado', 349.79, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-f74c718e13', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7332', 'Elena Colaborador', 'ativo', 293.32, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-f74c718e13', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7674', 'Fábio Colaborador', 'concluido', 316.74, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-f74c718e13', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3793', 'Gisele Colaborador', 'pendente', 347.93, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-f74c718e13', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9641', 'Hugo Colaborador', 'pendente', 86.41, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-f74c718e13', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5965', 'Ana Valor', 'pendente', 429.65, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-f74c718e13');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2167', 'Bruno Valor', 'cancelado', 221.67, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-f74c718e13');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4116', 'Carla Valor', 'ativo', 491.16, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-f74c718e13');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9406', 'Diego Valor', 'concluido', 304.06, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-f74c718e13');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5178', 'Elena Valor', 'concluido', 361.78, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-f74c718e13');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1478', 'Fábio Valor', 'concluido', 144.78, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-f74c718e13');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4032', 'Gisele Valor', 'ativo', 290.32, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-f74c718e13');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3158', 'Hugo Valor', 'concluido', 351.58, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-f74c718e13');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3014', 'Ana Centro', 'concluido', 130.14, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-f74c718e13');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9384', 'Bruno Centro', 'ativo', 93.84, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-f74c718e13');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4454', 'Carla Centro', 'concluido', 164.54, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-f74c718e13');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9907', 'Diego Centro', 'cancelado', 359.07, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-f74c718e13');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8694', 'Elena Centro', 'concluido', 156.94, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-f74c718e13');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3120', 'Fábio Centro', 'ativo', 501.2, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-f74c718e13');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1778', 'Gisele Centro', 'concluido', 377.78, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-f74c718e13');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7530', 'Hugo Centro', 'concluido', 35.3, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-f74c718e13');
