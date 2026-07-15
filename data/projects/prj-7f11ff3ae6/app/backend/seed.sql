-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7f11ff3ae6
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8671', 'Ana Nota', 'cancelado', 336.71, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4710', 'Bruno Nota', 'concluido', 17.1, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5569', 'Carla Nota', 'pendente', 35.69, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4236', 'Diego Nota', 'ativo', 442.36, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1501', 'Elena Nota', 'pendente', 275.01, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9301', 'Fábio Nota', 'pendente', 393.01, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4429', 'Gisele Nota', 'pendente', 214.29, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4369', 'Hugo Nota', 'pendente', 483.69, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2362', 'Ana Colaborador', 'concluido', 483.62, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7f11ff3ae6', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4921', 'Bruno Colaborador', 'pendente', 49.21, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7f11ff3ae6', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5860', 'Carla Colaborador', 'ativo', 188.6, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7f11ff3ae6', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4019', 'Diego Colaborador', 'cancelado', 410.19, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7f11ff3ae6', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6424', 'Elena Colaborador', 'ativo', 54.24, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7f11ff3ae6', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4924', 'Fábio Colaborador', 'ativo', 409.24, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7f11ff3ae6', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4820', 'Gisele Colaborador', 'ativo', 148.2, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7f11ff3ae6', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5382', 'Hugo Colaborador', 'concluido', 383.82, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7f11ff3ae6', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1389', 'Ana Valor', 'pendente', 133.89, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8357', 'Bruno Valor', 'pendente', 233.57, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1754', 'Carla Valor', 'concluido', 257.54, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4642', 'Diego Valor', 'concluido', 146.42, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5712', 'Elena Valor', 'ativo', 87.12, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6923', 'Fábio Valor', 'cancelado', 469.23, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4851', 'Gisele Valor', 'cancelado', 448.51, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2498', 'Hugo Valor', 'concluido', 424.98, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5768', 'Ana Centro', 'ativo', 237.68, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4686', 'Bruno Centro', 'concluido', 246.86, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3853', 'Carla Centro', 'pendente', 358.53, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3186', 'Diego Centro', 'concluido', 411.86, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9913', 'Elena Centro', 'pendente', 279.13, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7838', 'Fábio Centro', 'concluido', 288.38, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7220', 'Gisele Centro', 'ativo', 432.2, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1006', 'Hugo Centro', 'concluido', 300.06, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-7f11ff3ae6');
