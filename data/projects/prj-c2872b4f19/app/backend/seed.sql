-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c2872b4f19
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7478', 'Ana Nota', 'concluido', 354.78, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-c2872b4f19');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9541', 'Bruno Nota', 'pendente', 155.41, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-c2872b4f19');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1085', 'Carla Nota', 'pendente', 220.85, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-c2872b4f19');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2723', 'Diego Nota', 'cancelado', 207.23, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-c2872b4f19');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3160', 'Elena Nota', 'ativo', 101.6, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-c2872b4f19');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3172', 'Fábio Nota', 'ativo', 501.72, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-c2872b4f19');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4931', 'Gisele Nota', 'cancelado', 479.31, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-c2872b4f19');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3055', 'Hugo Nota', 'cancelado', 270.55, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-c2872b4f19');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2303', 'Ana Colaborador', 'cancelado', 13.03, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c2872b4f19', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4245', 'Bruno Colaborador', 'pendente', 192.45, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c2872b4f19', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7790', 'Carla Colaborador', 'concluido', 377.9, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c2872b4f19', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2758', 'Diego Colaborador', 'concluido', 447.58, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c2872b4f19', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5640', 'Elena Colaborador', 'ativo', 186.4, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c2872b4f19', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3004', 'Fábio Colaborador', 'ativo', 40.04, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c2872b4f19', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6896', 'Gisele Colaborador', 'ativo', 168.96, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c2872b4f19', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9972', 'Hugo Colaborador', 'ativo', 139.72, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c2872b4f19', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5040', 'Ana Valor', 'ativo', 160.4, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-c2872b4f19');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8745', 'Bruno Valor', 'pendente', 287.45, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-c2872b4f19');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6118', 'Carla Valor', 'concluido', 431.18, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-c2872b4f19');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7223', 'Diego Valor', 'cancelado', 432.23, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-c2872b4f19');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9975', 'Elena Valor', 'cancelado', 119.75, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-c2872b4f19');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2359', 'Fábio Valor', 'cancelado', 313.59, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-c2872b4f19');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9140', 'Gisele Valor', 'ativo', 391.4, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-c2872b4f19');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8214', 'Hugo Valor', 'concluido', 482.14, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-c2872b4f19');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1220', 'Ana Centro', 'ativo', 132.2, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-c2872b4f19');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9806', 'Bruno Centro', 'concluido', 98.06, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-c2872b4f19');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8002', 'Carla Centro', 'concluido', 30.02, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-c2872b4f19');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7851', 'Diego Centro', 'cancelado', 18.51, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-c2872b4f19');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5142', 'Elena Centro', 'concluido', 71.42, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-c2872b4f19');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3269', 'Fábio Centro', 'pendente', 22.69, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-c2872b4f19');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1287', 'Gisele Centro', 'cancelado', 92.87, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-c2872b4f19');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7900', 'Hugo Centro', 'ativo', 169.0, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-c2872b4f19');
