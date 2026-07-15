-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b3a5298a9c
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7062', 'Ana Nota', 'concluido', 390.62, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-b3a5298a9c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1836', 'Bruno Nota', 'ativo', 288.36, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-b3a5298a9c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8470', 'Carla Nota', 'concluido', 104.7, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-b3a5298a9c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1804', 'Diego Nota', 'ativo', 88.04, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-b3a5298a9c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9957', 'Elena Nota', 'pendente', 199.57, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-b3a5298a9c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7590', 'Fábio Nota', 'concluido', 115.9, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-b3a5298a9c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7359', 'Gisele Nota', 'cancelado', 203.59, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-b3a5298a9c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8887', 'Hugo Nota', 'cancelado', 368.87, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-b3a5298a9c');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2820', 'Ana Colaborador', 'ativo', 498.2, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b3a5298a9c', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4791', 'Bruno Colaborador', 'cancelado', 117.91, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b3a5298a9c', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4040', 'Carla Colaborador', 'ativo', 40.4, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b3a5298a9c', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1196', 'Diego Colaborador', 'ativo', 451.96, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b3a5298a9c', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2269', 'Elena Colaborador', 'pendente', 42.69, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b3a5298a9c', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2890', 'Fábio Colaborador', 'concluido', 268.9, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b3a5298a9c', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3679', 'Gisele Colaborador', 'cancelado', 196.79, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b3a5298a9c', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4197', 'Hugo Colaborador', 'pendente', 471.97, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b3a5298a9c', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5700', 'Ana Valor', 'ativo', 347.0, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-b3a5298a9c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6339', 'Bruno Valor', 'cancelado', 383.39, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-b3a5298a9c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1943', 'Carla Valor', 'cancelado', 139.43, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-b3a5298a9c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3269', 'Diego Valor', 'pendente', 392.69, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-b3a5298a9c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3691', 'Elena Valor', 'cancelado', 236.91, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-b3a5298a9c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3582', 'Fábio Valor', 'concluido', 15.82, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-b3a5298a9c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6063', 'Gisele Valor', 'cancelado', 110.63, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-b3a5298a9c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7481', 'Hugo Valor', 'pendente', 504.81, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-b3a5298a9c');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1957', 'Ana Centro', 'pendente', 479.57, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-b3a5298a9c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8758', 'Bruno Centro', 'concluido', 117.58, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-b3a5298a9c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4782', 'Carla Centro', 'concluido', 207.82, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-b3a5298a9c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2970', 'Diego Centro', 'concluido', 509.7, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-b3a5298a9c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7761', 'Elena Centro', 'pendente', 407.61, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-b3a5298a9c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8113', 'Fábio Centro', 'pendente', 201.13, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-b3a5298a9c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9295', 'Gisele Centro', 'cancelado', 42.95, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-b3a5298a9c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4577', 'Hugo Centro', 'pendente', 355.77, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-b3a5298a9c');
