-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-be8a295b85
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7196', 'Ana Nota', 'ativo', 271.96, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-be8a295b85');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6180', 'Bruno Nota', 'ativo', 441.8, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-be8a295b85');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4024', 'Carla Nota', 'ativo', 30.24, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-be8a295b85');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7094', 'Diego Nota', 'concluido', 430.94, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-be8a295b85');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6464', 'Elena Nota', 'ativo', 414.64, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-be8a295b85');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3488', 'Fábio Nota', 'ativo', 84.88, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-be8a295b85');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8761', 'Gisele Nota', 'pendente', 257.61, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-be8a295b85');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2158', 'Hugo Nota', 'concluido', 101.58, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-be8a295b85');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5604', 'Ana Colaborador', 'ativo', 196.04, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-be8a295b85', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8584', 'Bruno Colaborador', 'ativo', 435.84, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-be8a295b85', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4746', 'Carla Colaborador', 'concluido', 407.46, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-be8a295b85', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3219', 'Diego Colaborador', 'cancelado', 372.19, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-be8a295b85', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9996', 'Elena Colaborador', 'ativo', 329.96, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-be8a295b85', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5287', 'Fábio Colaborador', 'cancelado', 32.87, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-be8a295b85', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2560', 'Gisele Colaborador', 'ativo', 305.6, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-be8a295b85', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6006', 'Hugo Colaborador', 'concluido', 80.06, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-be8a295b85', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8232', 'Ana Valor', 'ativo', 372.32, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-be8a295b85');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8771', 'Bruno Valor', 'cancelado', 67.71, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-be8a295b85');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5675', 'Carla Valor', 'cancelado', 306.75, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-be8a295b85');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6670', 'Diego Valor', 'concluido', 256.7, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-be8a295b85');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7803', 'Elena Valor', 'cancelado', 488.03, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-be8a295b85');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3238', 'Fábio Valor', 'concluido', 192.38, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-be8a295b85');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8424', 'Gisele Valor', 'ativo', 224.24, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-be8a295b85');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5848', 'Hugo Valor', 'ativo', 208.48, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-be8a295b85');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7078', 'Ana Centro', 'concluido', 300.78, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-be8a295b85');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7525', 'Bruno Centro', 'pendente', 355.25, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-be8a295b85');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1124', 'Carla Centro', 'ativo', 191.24, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-be8a295b85');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4297', 'Diego Centro', 'pendente', 132.97, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-be8a295b85');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9080', 'Elena Centro', 'ativo', 230.8, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-be8a295b85');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3701', 'Fábio Centro', 'pendente', 17.01, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-be8a295b85');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6724', 'Gisele Centro', 'ativo', 387.24, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-be8a295b85');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2963', 'Hugo Centro', 'cancelado', 189.63, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-be8a295b85');
