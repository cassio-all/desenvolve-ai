-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d580562209
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6973', 'Ana Nota', 'pendente', 109.73, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d580562209');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4453', 'Bruno Nota', 'pendente', 384.53, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d580562209');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8867', 'Carla Nota', 'cancelado', 508.67, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d580562209');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1528', 'Diego Nota', 'ativo', 325.28, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d580562209');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3765', 'Elena Nota', 'pendente', 147.65, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d580562209');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4183', 'Fábio Nota', 'cancelado', 351.83, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d580562209');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1582', 'Gisele Nota', 'concluido', 375.82, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d580562209');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8055', 'Hugo Nota', 'cancelado', 30.55, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d580562209');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1757', 'Ana Colaborador', 'pendente', 267.57, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d580562209', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8676', 'Bruno Colaborador', 'ativo', 226.76, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d580562209', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5617', 'Carla Colaborador', 'pendente', 76.17, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d580562209', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1066', 'Diego Colaborador', 'concluido', 180.66, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d580562209', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8618', 'Elena Colaborador', 'concluido', 46.18, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d580562209', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3486', 'Fábio Colaborador', 'concluido', 84.86, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d580562209', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3023', 'Gisele Colaborador', 'cancelado', 450.23, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d580562209', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3278', 'Hugo Colaborador', 'concluido', 422.78, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d580562209', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1349', 'Ana Valor', 'pendente', 193.49, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d580562209');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5659', 'Bruno Valor', 'cancelado', 186.59, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d580562209');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3900', 'Carla Valor', 'ativo', 229.0, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d580562209');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6452', 'Diego Valor', 'ativo', 54.52, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d580562209');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7534', 'Elena Valor', 'concluido', 325.34, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d580562209');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2101', 'Fábio Valor', 'pendente', 361.01, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d580562209');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2161', 'Gisele Valor', 'pendente', 351.61, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d580562209');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8863', 'Hugo Valor', 'cancelado', 398.63, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d580562209');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2406', 'Ana Centro', 'concluido', 254.06, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d580562209');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7185', 'Bruno Centro', 'pendente', 71.85, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d580562209');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2745', 'Carla Centro', 'pendente', 327.45, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d580562209');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9945', 'Diego Centro', 'pendente', 509.45, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d580562209');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1473', 'Elena Centro', 'pendente', 254.73, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d580562209');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4413', 'Fábio Centro', 'pendente', 504.13, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d580562209');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5957', 'Gisele Centro', 'pendente', 289.57, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d580562209');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3443', 'Hugo Centro', 'cancelado', 344.43, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d580562209');
