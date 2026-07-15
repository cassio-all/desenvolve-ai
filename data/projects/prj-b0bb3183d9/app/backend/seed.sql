-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b0bb3183d9
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3095', 'Ana Nota', 'cancelado', 360.95, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-b0bb3183d9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2757', 'Bruno Nota', 'pendente', 177.57, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-b0bb3183d9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8357', 'Carla Nota', 'pendente', 263.57, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-b0bb3183d9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3137', 'Diego Nota', 'pendente', 221.37, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-b0bb3183d9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3067', 'Elena Nota', 'cancelado', 470.67, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-b0bb3183d9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2104', 'Fábio Nota', 'ativo', 51.04, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-b0bb3183d9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1569', 'Gisele Nota', 'pendente', 225.69, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-b0bb3183d9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6154', 'Hugo Nota', 'concluido', 41.54, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-b0bb3183d9');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3175', 'Ana Colaborador', 'cancelado', 351.75, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b0bb3183d9', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1384', 'Bruno Colaborador', 'ativo', 313.84, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b0bb3183d9', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7085', 'Carla Colaborador', 'pendente', 190.85, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b0bb3183d9', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1241', 'Diego Colaborador', 'pendente', 372.41, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b0bb3183d9', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6597', 'Elena Colaborador', 'pendente', 465.97, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b0bb3183d9', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4294', 'Fábio Colaborador', 'concluido', 322.94, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b0bb3183d9', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6032', 'Gisele Colaborador', 'ativo', 340.32, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b0bb3183d9', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3364', 'Hugo Colaborador', 'ativo', 463.64, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b0bb3183d9', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3617', 'Ana Valor', 'pendente', 106.17, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-b0bb3183d9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1647', 'Bruno Valor', 'cancelado', 456.47, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-b0bb3183d9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4870', 'Carla Valor', 'concluido', 308.7, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-b0bb3183d9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7477', 'Diego Valor', 'pendente', 334.77, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-b0bb3183d9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2216', 'Elena Valor', 'ativo', 462.16, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-b0bb3183d9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2872', 'Fábio Valor', 'ativo', 238.72, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-b0bb3183d9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5586', 'Gisele Valor', 'concluido', 65.86, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-b0bb3183d9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8407', 'Hugo Valor', 'cancelado', 394.07, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-b0bb3183d9');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9692', 'Ana Centro', 'ativo', 366.92, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-b0bb3183d9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6197', 'Bruno Centro', 'pendente', 141.97, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-b0bb3183d9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7652', 'Carla Centro', 'ativo', 96.52, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-b0bb3183d9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4689', 'Diego Centro', 'pendente', 186.89, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-b0bb3183d9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8021', 'Elena Centro', 'pendente', 10.21, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-b0bb3183d9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9599', 'Fábio Centro', 'cancelado', 405.99, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-b0bb3183d9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1636', 'Gisele Centro', 'ativo', 436.36, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-b0bb3183d9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9060', 'Hugo Centro', 'ativo', 410.6, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-b0bb3183d9');
