-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-43b6a7ae6a
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4928', 'Ana Nota', 'ativo', 149.28, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4466', 'Bruno Nota', 'concluido', 54.66, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8549', 'Carla Nota', 'pendente', 215.49, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9548', 'Diego Nota', 'ativo', 45.48, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5458', 'Elena Nota', 'concluido', 194.58, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2931', 'Fábio Nota', 'cancelado', 139.31, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9801', 'Gisele Nota', 'pendente', 328.01, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4358', 'Hugo Nota', 'concluido', 163.58, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5308', 'Ana Colaborador', 'ativo', 13.08, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-43b6a7ae6a', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9564', 'Bruno Colaborador', 'ativo', 325.64, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-43b6a7ae6a', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7480', 'Carla Colaborador', 'ativo', 204.8, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-43b6a7ae6a', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9106', 'Diego Colaborador', 'concluido', 251.06, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-43b6a7ae6a', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5617', 'Elena Colaborador', 'pendente', 296.17, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-43b6a7ae6a', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2068', 'Fábio Colaborador', 'ativo', 240.68, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-43b6a7ae6a', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1384', 'Gisele Colaborador', 'ativo', 503.84, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-43b6a7ae6a', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1956', 'Hugo Colaborador', 'ativo', 489.56, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-43b6a7ae6a', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4884', 'Ana Valor', 'ativo', 448.84, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7456', 'Bruno Valor', 'ativo', 74.56, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7149', 'Carla Valor', 'pendente', 271.49, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1296', 'Diego Valor', 'ativo', 232.96, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7501', 'Elena Valor', 'pendente', 45.01, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4469', 'Fábio Valor', 'pendente', 474.69, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5194', 'Gisele Valor', 'concluido', 51.94, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3494', 'Hugo Valor', 'concluido', 94.94, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3640', 'Ana Centro', 'ativo', 426.4, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3439', 'Bruno Centro', 'cancelado', 194.39, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1059', 'Carla Centro', 'cancelado', 490.59, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7079', 'Diego Centro', 'cancelado', 120.79, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5536', 'Elena Centro', 'ativo', 295.36, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4021', 'Fábio Centro', 'pendente', 60.21, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7798', 'Gisele Centro', 'concluido', 117.98, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7337', 'Hugo Centro', 'pendente', 193.37, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-43b6a7ae6a');
