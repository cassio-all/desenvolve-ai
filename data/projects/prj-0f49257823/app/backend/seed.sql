-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0f49257823
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5505', 'Ana Nota', 'pendente', 95.05, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-0f49257823');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9548', 'Bruno Nota', 'ativo', 105.48, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-0f49257823');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3159', 'Carla Nota', 'cancelado', 221.59, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-0f49257823');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1201', 'Diego Nota', 'pendente', 342.01, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-0f49257823');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5110', 'Elena Nota', 'concluido', 401.1, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-0f49257823');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7646', 'Fábio Nota', 'concluido', 186.46, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-0f49257823');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4721', 'Gisele Nota', 'pendente', 397.21, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-0f49257823');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7202', 'Hugo Nota', 'concluido', 182.02, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-0f49257823');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6076', 'Ana Colaborador', 'ativo', 410.76, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0f49257823', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9346', 'Bruno Colaborador', 'concluido', 473.46, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0f49257823', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3945', 'Carla Colaborador', 'pendente', 379.45, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0f49257823', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6873', 'Diego Colaborador', 'pendente', 108.73, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0f49257823', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2484', 'Elena Colaborador', 'ativo', 214.84, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0f49257823', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4265', 'Fábio Colaborador', 'pendente', 32.65, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0f49257823', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2529', 'Gisele Colaborador', 'pendente', 95.29, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0f49257823', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6377', 'Hugo Colaborador', 'pendente', 293.77, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0f49257823', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3363', 'Ana Valor', 'cancelado', 373.63, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-0f49257823');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8091', 'Bruno Valor', 'cancelado', 80.91, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-0f49257823');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9358', 'Carla Valor', 'concluido', 53.58, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-0f49257823');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8840', 'Diego Valor', 'ativo', 448.4, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-0f49257823');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6020', 'Elena Valor', 'ativo', 290.2, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-0f49257823');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4130', 'Fábio Valor', 'concluido', 351.3, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-0f49257823');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9813', 'Gisele Valor', 'pendente', 238.13, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-0f49257823');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6846', 'Hugo Valor', 'concluido', 198.46, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-0f49257823');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4126', 'Ana Centro', 'concluido', 491.26, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-0f49257823');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8207', 'Bruno Centro', 'cancelado', 102.07, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-0f49257823');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4072', 'Carla Centro', 'ativo', 200.72, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-0f49257823');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5741', 'Diego Centro', 'pendente', 57.41, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-0f49257823');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6412', 'Elena Centro', 'ativo', 174.12, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-0f49257823');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9771', 'Fábio Centro', 'cancelado', 417.71, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-0f49257823');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4634', 'Gisele Centro', 'concluido', 356.34, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-0f49257823');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3205', 'Hugo Centro', 'pendente', 192.05, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-0f49257823');
