-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-bda02cfcb2
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5309', 'Ana Nota', 'pendente', 493.09, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-bda02cfcb2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6928', 'Bruno Nota', 'ativo', 59.28, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-bda02cfcb2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1659', 'Carla Nota', 'cancelado', 286.59, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-bda02cfcb2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3143', 'Diego Nota', 'cancelado', 81.43, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-bda02cfcb2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6478', 'Elena Nota', 'concluido', 384.78, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-bda02cfcb2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6091', 'Fábio Nota', 'cancelado', 100.91, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-bda02cfcb2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2787', 'Gisele Nota', 'cancelado', 127.87, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-bda02cfcb2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3690', 'Hugo Nota', 'concluido', 226.9, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-bda02cfcb2');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6421', 'Ana Colaborador', 'pendente', 364.21, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-bda02cfcb2', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8616', 'Bruno Colaborador', 'ativo', 346.16, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-bda02cfcb2', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1631', 'Carla Colaborador', 'cancelado', 86.31, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-bda02cfcb2', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9468', 'Diego Colaborador', 'ativo', 294.68, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-bda02cfcb2', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3696', 'Elena Colaborador', 'ativo', 406.96, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-bda02cfcb2', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5372', 'Fábio Colaborador', 'ativo', 33.72, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-bda02cfcb2', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3228', 'Gisele Colaborador', 'ativo', 282.28, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-bda02cfcb2', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6073', 'Hugo Colaborador', 'pendente', 350.73, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-bda02cfcb2', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6047', 'Ana Valor', 'cancelado', 250.47, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-bda02cfcb2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1958', 'Bruno Valor', 'concluido', 389.58, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-bda02cfcb2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2732', 'Carla Valor', 'ativo', 457.32, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-bda02cfcb2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3045', 'Diego Valor', 'pendente', 440.45, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-bda02cfcb2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9805', 'Elena Valor', 'pendente', 68.05, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-bda02cfcb2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1812', 'Fábio Valor', 'ativo', 18.12, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-bda02cfcb2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3549', 'Gisele Valor', 'pendente', 335.49, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-bda02cfcb2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8864', 'Hugo Valor', 'ativo', 388.64, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-bda02cfcb2');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9455', 'Ana Centro', 'cancelado', 484.55, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-bda02cfcb2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3274', 'Bruno Centro', 'concluido', 282.74, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-bda02cfcb2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7431', 'Carla Centro', 'cancelado', 204.31, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-bda02cfcb2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9779', 'Diego Centro', 'cancelado', 407.79, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-bda02cfcb2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9554', 'Elena Centro', 'concluido', 45.54, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-bda02cfcb2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4935', 'Fábio Centro', 'cancelado', 129.35, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-bda02cfcb2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8426', 'Gisele Centro', 'concluido', 134.26, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-bda02cfcb2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2454', 'Hugo Centro', 'concluido', 24.54, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-bda02cfcb2');
