-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-5cfd3d5985
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9078', 'Ana Nota', 'concluido', 330.78, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-5cfd3d5985');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7842', 'Bruno Nota', 'concluido', 88.42, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-5cfd3d5985');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1512', 'Carla Nota', 'ativo', 485.12, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-5cfd3d5985');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5670', 'Diego Nota', 'concluido', 376.7, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-5cfd3d5985');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2463', 'Elena Nota', 'cancelado', 224.63, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-5cfd3d5985');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3715', 'Fábio Nota', 'cancelado', 317.15, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-5cfd3d5985');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4675', 'Gisele Nota', 'cancelado', 376.75, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-5cfd3d5985');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3458', 'Hugo Nota', 'concluido', 184.58, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-5cfd3d5985');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9399', 'Ana Colaborador', 'cancelado', 123.99, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-5cfd3d5985', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2117', 'Bruno Colaborador', 'pendente', 201.17, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-5cfd3d5985', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9811', 'Carla Colaborador', 'cancelado', 468.11, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-5cfd3d5985', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8928', 'Diego Colaborador', 'ativo', 219.28, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-5cfd3d5985', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9604', 'Elena Colaborador', 'ativo', 176.04, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-5cfd3d5985', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4157', 'Fábio Colaborador', 'pendente', 141.57, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-5cfd3d5985', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9242', 'Gisele Colaborador', 'concluido', 292.42, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-5cfd3d5985', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6141', 'Hugo Colaborador', 'pendente', 321.41, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-5cfd3d5985', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6708', 'Ana Valor', 'ativo', 117.08, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-5cfd3d5985');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8881', 'Bruno Valor', 'pendente', 118.81, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-5cfd3d5985');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2916', 'Carla Valor', 'ativo', 279.16, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-5cfd3d5985');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3318', 'Diego Valor', 'concluido', 193.18, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-5cfd3d5985');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6476', 'Elena Valor', 'ativo', 64.76, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-5cfd3d5985');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6477', 'Fábio Valor', 'pendente', 234.77, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-5cfd3d5985');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8382', 'Gisele Valor', 'concluido', 93.82, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-5cfd3d5985');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6313', 'Hugo Valor', 'pendente', 303.13, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-5cfd3d5985');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6849', 'Ana Centro', 'pendente', 58.49, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-5cfd3d5985');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1323', 'Bruno Centro', 'cancelado', 13.23, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-5cfd3d5985');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4238', 'Carla Centro', 'concluido', 432.38, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-5cfd3d5985');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5256', 'Diego Centro', 'ativo', 32.56, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-5cfd3d5985');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6581', 'Elena Centro', 'pendente', 45.81, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-5cfd3d5985');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9610', 'Fábio Centro', 'concluido', 376.1, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-5cfd3d5985');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4682', 'Gisele Centro', 'concluido', 96.82, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-5cfd3d5985');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9235', 'Hugo Centro', 'cancelado', 362.35, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-5cfd3d5985');
