-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7910413f94
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8711', 'Ana Nota', 'cancelado', 437.11, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-7910413f94');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6761', 'Bruno Nota', 'pendente', 237.61, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-7910413f94');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7957', 'Carla Nota', 'pendente', 99.57, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-7910413f94');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7323', 'Diego Nota', 'cancelado', 143.23, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-7910413f94');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3331', 'Elena Nota', 'cancelado', 493.31, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-7910413f94');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5611', 'Fábio Nota', 'cancelado', 446.11, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-7910413f94');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2273', 'Gisele Nota', 'pendente', 282.73, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-7910413f94');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7921', 'Hugo Nota', 'pendente', 69.21, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-7910413f94');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8655', 'Ana Colaborador', 'cancelado', 386.55, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7910413f94', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7137', 'Bruno Colaborador', 'pendente', 361.37, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7910413f94', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3877', 'Carla Colaborador', 'pendente', 68.77, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7910413f94', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4484', 'Diego Colaborador', 'ativo', 204.84, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7910413f94', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5481', 'Elena Colaborador', 'pendente', 474.81, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7910413f94', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5205', 'Fábio Colaborador', 'pendente', 232.05, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7910413f94', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4751', 'Gisele Colaborador', 'cancelado', 387.51, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7910413f94', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1865', 'Hugo Colaborador', 'pendente', 68.65, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7910413f94', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8538', 'Ana Valor', 'concluido', 45.38, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-7910413f94');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5573', 'Bruno Valor', 'pendente', 235.73, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-7910413f94');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9255', 'Carla Valor', 'cancelado', 62.55, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-7910413f94');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6939', 'Diego Valor', 'cancelado', 19.39, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-7910413f94');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9455', 'Elena Valor', 'cancelado', 294.55, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-7910413f94');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6732', 'Fábio Valor', 'ativo', 167.32, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-7910413f94');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8880', 'Gisele Valor', 'ativo', 358.8, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-7910413f94');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5621', 'Hugo Valor', 'pendente', 186.21, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-7910413f94');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9894', 'Ana Centro', 'concluido', 68.94, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-7910413f94');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5344', 'Bruno Centro', 'ativo', 393.44, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-7910413f94');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4301', 'Carla Centro', 'pendente', 313.01, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-7910413f94');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6756', 'Diego Centro', 'ativo', 477.56, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-7910413f94');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9668', 'Elena Centro', 'ativo', 436.68, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-7910413f94');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9274', 'Fábio Centro', 'concluido', 422.74, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-7910413f94');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3860', 'Gisele Centro', 'ativo', 218.6, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-7910413f94');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5633', 'Hugo Centro', 'pendente', 286.33, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-7910413f94');
