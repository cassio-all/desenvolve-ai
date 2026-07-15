-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-043628d336
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3000', 'Ana Nota', 'ativo', 470.0, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-043628d336');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2316', 'Bruno Nota', 'ativo', 483.16, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-043628d336');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5921', 'Carla Nota', 'pendente', 149.21, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-043628d336');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2841', 'Diego Nota', 'pendente', 378.41, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-043628d336');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8726', 'Elena Nota', 'concluido', 277.26, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-043628d336');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5612', 'Fábio Nota', 'ativo', 226.12, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-043628d336');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9277', 'Gisele Nota', 'pendente', 472.77, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-043628d336');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3058', 'Hugo Nota', 'concluido', 250.58, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-043628d336');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4530', 'Ana Colaborador', 'concluido', 385.3, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-043628d336', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2753', 'Bruno Colaborador', 'pendente', 17.53, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-043628d336', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9027', 'Carla Colaborador', 'cancelado', 190.27, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-043628d336', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6457', 'Diego Colaborador', 'pendente', 434.57, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-043628d336', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8175', 'Elena Colaborador', 'cancelado', 71.75, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-043628d336', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6999', 'Fábio Colaborador', 'cancelado', 219.99, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-043628d336', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4736', 'Gisele Colaborador', 'ativo', 347.36, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-043628d336', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5490', 'Hugo Colaborador', 'concluido', 314.9, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-043628d336', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9293', 'Ana Valor', 'pendente', 272.93, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-043628d336');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3099', 'Bruno Valor', 'cancelado', 160.99, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-043628d336');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6007', 'Carla Valor', 'cancelado', 220.07, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-043628d336');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4925', 'Diego Valor', 'pendente', 469.25, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-043628d336');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1951', 'Elena Valor', 'cancelado', 69.51, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-043628d336');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4965', 'Fábio Valor', 'pendente', 479.65, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-043628d336');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8468', 'Gisele Valor', 'ativo', 64.68, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-043628d336');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7961', 'Hugo Valor', 'pendente', 189.61, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-043628d336');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1552', 'Ana Centro', 'ativo', 425.52, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-043628d336');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3745', 'Bruno Centro', 'pendente', 187.45, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-043628d336');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3339', 'Carla Centro', 'cancelado', 273.39, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-043628d336');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3861', 'Diego Centro', 'pendente', 128.61, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-043628d336');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3347', 'Elena Centro', 'cancelado', 503.47, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-043628d336');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4864', 'Fábio Centro', 'ativo', 128.64, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-043628d336');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8862', 'Gisele Centro', 'concluido', 248.62, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-043628d336');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4934', 'Hugo Centro', 'concluido', 409.34, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-043628d336');
