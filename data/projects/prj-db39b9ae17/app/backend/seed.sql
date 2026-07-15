-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-db39b9ae17
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7969', 'Ana Nota', 'pendente', 329.69, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-db39b9ae17');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3275', 'Bruno Nota', 'cancelado', 342.75, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-db39b9ae17');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7436', 'Carla Nota', 'ativo', 284.36, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-db39b9ae17');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7541', 'Diego Nota', 'pendente', 325.41, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-db39b9ae17');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2162', 'Elena Nota', 'concluido', 171.62, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-db39b9ae17');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5958', 'Fábio Nota', 'concluido', 69.58, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-db39b9ae17');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8404', 'Gisele Nota', 'ativo', 254.04, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-db39b9ae17');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2622', 'Hugo Nota', 'concluido', 106.22, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-db39b9ae17');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6050', 'Ana Colaborador', 'concluido', 460.5, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-db39b9ae17', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7692', 'Bruno Colaborador', 'ativo', 126.92, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-db39b9ae17', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3141', 'Carla Colaborador', 'pendente', 501.41, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-db39b9ae17', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6783', 'Diego Colaborador', 'cancelado', 417.83, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-db39b9ae17', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9620', 'Elena Colaborador', 'ativo', 36.2, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-db39b9ae17', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8178', 'Fábio Colaborador', 'concluido', 141.78, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-db39b9ae17', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6329', 'Gisele Colaborador', 'pendente', 83.29, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-db39b9ae17', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8316', 'Hugo Colaborador', 'ativo', 413.16, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-db39b9ae17', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6429', 'Ana Valor', 'pendente', 214.29, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-db39b9ae17');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3557', 'Bruno Valor', 'pendente', 135.57, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-db39b9ae17');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2839', 'Carla Valor', 'cancelado', 78.39, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-db39b9ae17');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1978', 'Diego Valor', 'concluido', 249.78, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-db39b9ae17');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3719', 'Elena Valor', 'cancelado', 237.19, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-db39b9ae17');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6258', 'Fábio Valor', 'concluido', 162.58, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-db39b9ae17');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7989', 'Gisele Valor', 'pendente', 159.89, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-db39b9ae17');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2213', 'Hugo Valor', 'pendente', 382.13, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-db39b9ae17');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7777', 'Ana Centro', 'pendente', 127.77, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-db39b9ae17');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3020', 'Bruno Centro', 'ativo', 50.2, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-db39b9ae17');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5340', 'Carla Centro', 'ativo', 213.4, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-db39b9ae17');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8812', 'Diego Centro', 'ativo', 128.12, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-db39b9ae17');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6888', 'Elena Centro', 'ativo', 128.88, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-db39b9ae17');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7196', 'Fábio Centro', 'ativo', 131.96, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-db39b9ae17');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6096', 'Gisele Centro', 'ativo', 440.96, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-db39b9ae17');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9654', 'Hugo Centro', 'concluido', 336.54, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-db39b9ae17');
