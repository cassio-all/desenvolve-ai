-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-64fd2ea376
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5873', 'Ana Nota', 'pendente', 308.73, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-64fd2ea376');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9935', 'Bruno Nota', 'cancelado', 259.35, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-64fd2ea376');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4078', 'Carla Nota', 'concluido', 370.78, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-64fd2ea376');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6815', 'Diego Nota', 'cancelado', 168.15, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-64fd2ea376');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6437', 'Elena Nota', 'pendente', 204.37, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-64fd2ea376');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5442', 'Fábio Nota', 'concluido', 234.42, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-64fd2ea376');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4472', 'Gisele Nota', 'ativo', 214.72, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-64fd2ea376');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1098', 'Hugo Nota', 'concluido', 250.98, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-64fd2ea376');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4927', 'Ana Colaborador', 'cancelado', 169.27, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-64fd2ea376', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9573', 'Bruno Colaborador', 'pendente', 265.73, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-64fd2ea376', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2947', 'Carla Colaborador', 'cancelado', 429.47, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-64fd2ea376', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5149', 'Diego Colaborador', 'pendente', 351.49, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-64fd2ea376', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3607', 'Elena Colaborador', 'cancelado', 76.07, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-64fd2ea376', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3027', 'Fábio Colaborador', 'cancelado', 480.27, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-64fd2ea376', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4036', 'Gisele Colaborador', 'ativo', 410.36, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-64fd2ea376', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2254', 'Hugo Colaborador', 'concluido', 102.54, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-64fd2ea376', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9735', 'Ana Valor', 'cancelado', 497.35, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-64fd2ea376');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2054', 'Bruno Valor', 'concluido', 150.54, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-64fd2ea376');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3216', 'Carla Valor', 'ativo', 222.16, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-64fd2ea376');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7323', 'Diego Valor', 'cancelado', 383.23, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-64fd2ea376');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2028', 'Elena Valor', 'ativo', 220.28, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-64fd2ea376');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4771', 'Fábio Valor', 'cancelado', 117.71, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-64fd2ea376');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2238', 'Gisele Valor', 'concluido', 412.38, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-64fd2ea376');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9850', 'Hugo Valor', 'concluido', 228.5, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-64fd2ea376');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1141', 'Ana Centro', 'pendente', 371.41, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-64fd2ea376');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1916', 'Bruno Centro', 'ativo', 219.16, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-64fd2ea376');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5683', 'Carla Centro', 'cancelado', 56.83, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-64fd2ea376');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9405', 'Diego Centro', 'pendente', 174.05, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-64fd2ea376');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3610', 'Elena Centro', 'concluido', 286.1, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-64fd2ea376');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6176', 'Fábio Centro', 'ativo', 451.76, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-64fd2ea376');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7614', 'Gisele Centro', 'concluido', 356.14, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-64fd2ea376');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9096', 'Hugo Centro', 'ativo', 270.96, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-64fd2ea376');
