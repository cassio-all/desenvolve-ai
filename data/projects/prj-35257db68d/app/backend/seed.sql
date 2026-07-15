-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-35257db68d
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9657', 'Ana Nota', 'pendente', 356.57, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-35257db68d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6650', 'Bruno Nota', 'concluido', 306.5, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-35257db68d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2421', 'Carla Nota', 'pendente', 84.21, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-35257db68d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7920', 'Diego Nota', 'ativo', 509.2, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-35257db68d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7674', 'Elena Nota', 'concluido', 456.74, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-35257db68d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3444', 'Fábio Nota', 'ativo', 174.44, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-35257db68d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2862', 'Gisele Nota', 'concluido', 338.62, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-35257db68d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3634', 'Hugo Nota', 'concluido', 256.34, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-35257db68d');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9801', 'Ana Colaborador', 'pendente', 58.01, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-35257db68d', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7945', 'Bruno Colaborador', 'pendente', 489.45, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-35257db68d', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5964', 'Carla Colaborador', 'ativo', 229.64, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-35257db68d', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2041', 'Diego Colaborador', 'pendente', 30.41, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-35257db68d', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6498', 'Elena Colaborador', 'concluido', 134.98, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-35257db68d', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3475', 'Fábio Colaborador', 'cancelado', 284.75, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-35257db68d', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1740', 'Gisele Colaborador', 'ativo', 67.4, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-35257db68d', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8687', 'Hugo Colaborador', 'cancelado', 416.87, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-35257db68d', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7824', 'Ana Valor', 'ativo', 338.24, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-35257db68d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8972', 'Bruno Valor', 'ativo', 299.72, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-35257db68d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9865', 'Carla Valor', 'pendente', 298.65, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-35257db68d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8821', 'Diego Valor', 'pendente', 158.21, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-35257db68d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2891', 'Elena Valor', 'cancelado', 178.91, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-35257db68d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9202', 'Fábio Valor', 'concluido', 222.02, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-35257db68d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5947', 'Gisele Valor', 'cancelado', 229.47, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-35257db68d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9400', 'Hugo Valor', 'ativo', 444.0, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-35257db68d');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8344', 'Ana Centro', 'ativo', 103.44, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-35257db68d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5366', 'Bruno Centro', 'concluido', 333.66, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-35257db68d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3172', 'Carla Centro', 'ativo', 321.72, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-35257db68d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5669', 'Diego Centro', 'pendente', 306.69, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-35257db68d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3220', 'Elena Centro', 'ativo', 462.2, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-35257db68d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6855', 'Fábio Centro', 'cancelado', 348.55, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-35257db68d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2149', 'Gisele Centro', 'pendente', 361.49, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-35257db68d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4793', 'Hugo Centro', 'pendente', 397.93, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-35257db68d');
