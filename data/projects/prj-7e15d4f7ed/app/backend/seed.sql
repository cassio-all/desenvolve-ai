-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7e15d4f7ed
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3219', 'Ana Nota', 'cancelado', 52.19, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1086', 'Bruno Nota', 'concluido', 470.86, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6119', 'Carla Nota', 'cancelado', 461.19, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3368', 'Diego Nota', 'ativo', 83.68, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2678', 'Elena Nota', 'concluido', 16.78, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6659', 'Fábio Nota', 'cancelado', 326.59, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3034', 'Gisele Nota', 'concluido', 190.34, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2712', 'Hugo Nota', 'ativo', 127.12, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9221', 'Ana Colaborador', 'pendente', 342.21, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7e15d4f7ed', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8830', 'Bruno Colaborador', 'concluido', 448.3, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7e15d4f7ed', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8733', 'Carla Colaborador', 'pendente', 237.33, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7e15d4f7ed', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5398', 'Diego Colaborador', 'concluido', 253.98, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7e15d4f7ed', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9604', 'Elena Colaborador', 'ativo', 206.04, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7e15d4f7ed', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2149', 'Fábio Colaborador', 'pendente', 331.49, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7e15d4f7ed', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6070', 'Gisele Colaborador', 'concluido', 300.7, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7e15d4f7ed', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5779', 'Hugo Colaborador', 'cancelado', 357.79, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7e15d4f7ed', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3383', 'Ana Valor', 'cancelado', 243.83, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5802', 'Bruno Valor', 'concluido', 258.02, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6473', 'Carla Valor', 'pendente', 114.73, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9920', 'Diego Valor', 'ativo', 349.2, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1053', 'Elena Valor', 'pendente', 80.53, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8548', 'Fábio Valor', 'ativo', 235.48, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7217', 'Gisele Valor', 'pendente', 492.17, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4181', 'Hugo Valor', 'pendente', 481.81, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6247', 'Ana Centro', 'cancelado', 202.47, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4013', 'Bruno Centro', 'pendente', 10.13, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5481', 'Carla Centro', 'pendente', 404.81, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3554', 'Diego Centro', 'concluido', 45.54, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5990', 'Elena Centro', 'concluido', 169.9, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1041', 'Fábio Centro', 'pendente', 290.41, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7466', 'Gisele Centro', 'concluido', 134.66, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5733', 'Hugo Centro', 'pendente', 437.33, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-7e15d4f7ed');
