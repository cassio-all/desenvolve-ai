-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4662990bf8
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6793', 'Ana Nota', 'pendente', 197.93, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-4662990bf8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6469', 'Bruno Nota', 'pendente', 424.69, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-4662990bf8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6538', 'Carla Nota', 'concluido', 185.38, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-4662990bf8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7924', 'Diego Nota', 'ativo', 99.24, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-4662990bf8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8954', 'Elena Nota', 'concluido', 189.54, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-4662990bf8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6736', 'Fábio Nota', 'ativo', 157.36, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-4662990bf8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1372', 'Gisele Nota', 'ativo', 153.72, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-4662990bf8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1671', 'Hugo Nota', 'cancelado', 66.71, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-4662990bf8');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3801', 'Ana Colaborador', 'pendente', 138.01, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4662990bf8', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2750', 'Bruno Colaborador', 'concluido', 407.5, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4662990bf8', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4843', 'Carla Colaborador', 'cancelado', 478.43, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4662990bf8', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3913', 'Diego Colaborador', 'pendente', 39.13, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4662990bf8', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5632', 'Elena Colaborador', 'ativo', 466.32, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4662990bf8', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9663', 'Fábio Colaborador', 'cancelado', 46.63, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4662990bf8', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3173', 'Gisele Colaborador', 'pendente', 401.73, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4662990bf8', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6257', 'Hugo Colaborador', 'pendente', 162.57, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4662990bf8', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1183', 'Ana Valor', 'cancelado', 291.83, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-4662990bf8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2958', 'Bruno Valor', 'concluido', 409.58, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-4662990bf8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3053', 'Carla Valor', 'pendente', 410.53, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-4662990bf8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8834', 'Diego Valor', 'concluido', 298.34, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-4662990bf8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5509', 'Elena Valor', 'pendente', 495.09, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-4662990bf8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5713', 'Fábio Valor', 'pendente', 297.13, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-4662990bf8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4188', 'Gisele Valor', 'ativo', 261.88, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-4662990bf8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7561', 'Hugo Valor', 'pendente', 505.61, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-4662990bf8');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1180', 'Ana Centro', 'ativo', 111.8, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-4662990bf8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8286', 'Bruno Centro', 'concluido', 292.86, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-4662990bf8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3892', 'Carla Centro', 'ativo', 498.92, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-4662990bf8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5807', 'Diego Centro', 'cancelado', 218.07, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-4662990bf8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3157', 'Elena Centro', 'pendente', 91.57, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-4662990bf8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2103', 'Fábio Centro', 'cancelado', 471.03, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-4662990bf8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1584', 'Gisele Centro', 'ativo', 225.84, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-4662990bf8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9390', 'Hugo Centro', 'concluido', 93.9, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-4662990bf8');
