-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c2cc5e7f65
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4316', 'Ana Nota', 'ativo', 383.16, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7747', 'Bruno Nota', 'cancelado', 327.47, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8557', 'Carla Nota', 'pendente', 445.57, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6821', 'Diego Nota', 'pendente', 248.21, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2662', 'Elena Nota', 'concluido', 276.62, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3209', 'Fábio Nota', 'pendente', 22.09, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1640', 'Gisele Nota', 'ativo', 356.4, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3946', 'Hugo Nota', 'concluido', 279.46, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7503', 'Ana Colaborador', 'cancelado', 455.03, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c2cc5e7f65', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4200', 'Bruno Colaborador', 'ativo', 192.0, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c2cc5e7f65', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3729', 'Carla Colaborador', 'pendente', 47.29, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c2cc5e7f65', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6227', 'Diego Colaborador', 'cancelado', 112.27, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c2cc5e7f65', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4183', 'Elena Colaborador', 'cancelado', 211.83, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c2cc5e7f65', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8631', 'Fábio Colaborador', 'cancelado', 376.31, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c2cc5e7f65', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3379', 'Gisele Colaborador', 'cancelado', 23.79, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c2cc5e7f65', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8571', 'Hugo Colaborador', 'cancelado', 135.71, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c2cc5e7f65', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6329', 'Ana Valor', 'pendente', 213.29, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4620', 'Bruno Valor', 'ativo', 176.2, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4450', 'Carla Valor', 'concluido', 294.5, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6476', 'Diego Valor', 'ativo', 134.76, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5229', 'Elena Valor', 'pendente', 452.29, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8117', 'Fábio Valor', 'pendente', 351.17, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8018', 'Gisele Valor', 'concluido', 430.18, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1104', 'Hugo Valor', 'ativo', 91.04, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2252', 'Ana Centro', 'ativo', 282.52, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8220', 'Bruno Centro', 'ativo', 202.2, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6902', 'Carla Centro', 'concluido', 119.02, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4523', 'Diego Centro', 'cancelado', 365.23, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6500', 'Elena Centro', 'ativo', 15.0, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2324', 'Fábio Centro', 'ativo', 113.24, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6214', 'Gisele Centro', 'concluido', 312.14, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6150', 'Hugo Centro', 'concluido', 131.5, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-c2cc5e7f65');
