-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7b41b2d353
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6447', 'Ana Nota', 'cancelado', 214.47, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-7b41b2d353');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7817', 'Bruno Nota', 'pendente', 68.17, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-7b41b2d353');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8706', 'Carla Nota', 'concluido', 377.06, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-7b41b2d353');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8555', 'Diego Nota', 'cancelado', 425.55, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-7b41b2d353');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8179', 'Elena Nota', 'cancelado', 181.79, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-7b41b2d353');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6570', 'Fábio Nota', 'concluido', 215.7, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-7b41b2d353');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2828', 'Gisele Nota', 'ativo', 128.28, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-7b41b2d353');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6839', 'Hugo Nota', 'cancelado', 508.39, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-7b41b2d353');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6389', 'Ana Colaborador', 'pendente', 73.89, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7b41b2d353', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6872', 'Bruno Colaborador', 'ativo', 338.72, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7b41b2d353', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1385', 'Carla Colaborador', 'pendente', 23.85, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7b41b2d353', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2195', 'Diego Colaborador', 'cancelado', 191.95, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7b41b2d353', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3543', 'Elena Colaborador', 'cancelado', 255.43, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7b41b2d353', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6456', 'Fábio Colaborador', 'ativo', 84.56, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7b41b2d353', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9324', 'Gisele Colaborador', 'ativo', 393.24, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7b41b2d353', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3422', 'Hugo Colaborador', 'concluido', 124.22, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7b41b2d353', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4729', 'Ana Valor', 'pendente', 127.29, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-7b41b2d353');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8727', 'Bruno Valor', 'cancelado', 487.27, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-7b41b2d353');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1051', 'Carla Valor', 'cancelado', 120.51, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-7b41b2d353');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4287', 'Diego Valor', 'cancelado', 302.87, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-7b41b2d353');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5156', 'Elena Valor', 'ativo', 341.56, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-7b41b2d353');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2596', 'Fábio Valor', 'ativo', 125.96, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-7b41b2d353');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3441', 'Gisele Valor', 'pendente', 304.41, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-7b41b2d353');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7298', 'Hugo Valor', 'concluido', 232.98, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-7b41b2d353');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8412', 'Ana Centro', 'ativo', 454.12, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-7b41b2d353');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7382', 'Bruno Centro', 'concluido', 303.82, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-7b41b2d353');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5048', 'Carla Centro', 'ativo', 260.48, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-7b41b2d353');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9564', 'Diego Centro', 'ativo', 345.64, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-7b41b2d353');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3403', 'Elena Centro', 'cancelado', 184.03, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-7b41b2d353');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3102', 'Fábio Centro', 'concluido', 251.02, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-7b41b2d353');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9499', 'Gisele Centro', 'cancelado', 314.99, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-7b41b2d353');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5106', 'Hugo Centro', 'concluido', 431.06, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-7b41b2d353');
