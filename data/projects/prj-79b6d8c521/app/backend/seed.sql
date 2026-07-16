-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-79b6d8c521
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2899', 'Ana Nota', 'cancelado', 398.99, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-79b6d8c521');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8689', 'Bruno Nota', 'pendente', 396.89, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-79b6d8c521');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7019', 'Carla Nota', 'cancelado', 420.19, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-79b6d8c521');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4450', 'Diego Nota', 'concluido', 304.5, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-79b6d8c521');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9277', 'Elena Nota', 'pendente', 332.77, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-79b6d8c521');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2349', 'Fábio Nota', 'pendente', 483.49, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-79b6d8c521');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5557', 'Gisele Nota', 'pendente', 285.57, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-79b6d8c521');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5728', 'Hugo Nota', 'ativo', 127.28, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-79b6d8c521');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9694', 'Ana Colaborador', 'concluido', 226.94, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-79b6d8c521', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7947', 'Bruno Colaborador', 'cancelado', 159.47, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-79b6d8c521', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3291', 'Carla Colaborador', 'cancelado', 142.91, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-79b6d8c521', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1098', 'Diego Colaborador', 'concluido', 90.98, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-79b6d8c521', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9687', 'Elena Colaborador', 'cancelado', 176.87, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-79b6d8c521', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2893', 'Fábio Colaborador', 'pendente', 438.93, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-79b6d8c521', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8468', 'Gisele Colaborador', 'ativo', 374.68, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-79b6d8c521', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9682', 'Hugo Colaborador', 'concluido', 486.82, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-79b6d8c521', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5876', 'Ana Valor', 'ativo', 88.76, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-79b6d8c521');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6371', 'Bruno Valor', 'cancelado', 183.71, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-79b6d8c521');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4740', 'Carla Valor', 'ativo', 447.4, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-79b6d8c521');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4687', 'Diego Valor', 'cancelado', 136.87, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-79b6d8c521');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5559', 'Elena Valor', 'cancelado', 235.59, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-79b6d8c521');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4126', 'Fábio Valor', 'concluido', 401.26, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-79b6d8c521');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9640', 'Gisele Valor', 'ativo', 316.4, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-79b6d8c521');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2606', 'Hugo Valor', 'concluido', 36.06, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-79b6d8c521');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5045', 'Ana Centro', 'pendente', 410.45, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-79b6d8c521');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2031', 'Bruno Centro', 'cancelado', 440.31, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-79b6d8c521');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3486', 'Carla Centro', 'concluido', 354.86, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-79b6d8c521');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9722', 'Diego Centro', 'concluido', 377.22, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-79b6d8c521');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5858', 'Elena Centro', 'concluido', 238.58, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-79b6d8c521');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7045', 'Fábio Centro', 'pendente', 450.45, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-79b6d8c521');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3380', 'Gisele Centro', 'ativo', 403.8, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-79b6d8c521');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7731', 'Hugo Centro', 'cancelado', 357.31, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-79b6d8c521');
