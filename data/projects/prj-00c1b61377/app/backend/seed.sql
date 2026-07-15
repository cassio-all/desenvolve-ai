-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-00c1b61377
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4082', 'Ana Nota', 'concluido', 100.82, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-00c1b61377');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2047', 'Bruno Nota', 'cancelado', 90.47, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-00c1b61377');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8998', 'Carla Nota', 'concluido', 339.98, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-00c1b61377');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3560', 'Diego Nota', 'ativo', 185.6, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-00c1b61377');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8788', 'Elena Nota', 'ativo', 57.88, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-00c1b61377');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1919', 'Fábio Nota', 'cancelado', 29.19, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-00c1b61377');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9731', 'Gisele Nota', 'cancelado', 307.31, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-00c1b61377');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8111', 'Hugo Nota', 'cancelado', 421.11, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-00c1b61377');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7641', 'Ana Colaborador', 'pendente', 106.41, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-00c1b61377', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1700', 'Bruno Colaborador', 'ativo', 107.0, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-00c1b61377', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2546', 'Carla Colaborador', 'concluido', 45.46, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-00c1b61377', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6921', 'Diego Colaborador', 'pendente', 389.21, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-00c1b61377', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2014', 'Elena Colaborador', 'concluido', 400.14, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-00c1b61377', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8853', 'Fábio Colaborador', 'pendente', 268.53, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-00c1b61377', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2142', 'Gisele Colaborador', 'concluido', 451.42, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-00c1b61377', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1640', 'Hugo Colaborador', 'ativo', 236.4, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-00c1b61377', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9660', 'Ana Valor', 'ativo', 76.6, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-00c1b61377');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3027', 'Bruno Valor', 'cancelado', 230.27, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-00c1b61377');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4818', 'Carla Valor', 'concluido', 428.18, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-00c1b61377');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6235', 'Diego Valor', 'cancelado', 152.35, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-00c1b61377');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2233', 'Elena Valor', 'pendente', 32.33, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-00c1b61377');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4856', 'Fábio Valor', 'ativo', 118.56, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-00c1b61377');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1107', 'Gisele Valor', 'cancelado', 431.07, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-00c1b61377');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7116', 'Hugo Valor', 'ativo', 181.16, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-00c1b61377');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7040', 'Ana Centro', 'ativo', 90.4, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-00c1b61377');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9782', 'Bruno Centro', 'concluido', 477.82, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-00c1b61377');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3840', 'Carla Centro', 'ativo', 418.4, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-00c1b61377');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3292', 'Diego Centro', 'ativo', 112.92, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-00c1b61377');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6891', 'Elena Centro', 'cancelado', 298.91, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-00c1b61377');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7602', 'Fábio Centro', 'concluido', 256.02, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-00c1b61377');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4566', 'Gisele Centro', 'concluido', 345.66, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-00c1b61377');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9799', 'Hugo Centro', 'cancelado', 487.99, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-00c1b61377');
