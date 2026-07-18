-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ae68012664
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6823', 'Ana Nota', 'cancelado', 348.23, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-ae68012664');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2126', 'Bruno Nota', 'concluido', 51.26, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-ae68012664');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3823', 'Carla Nota', 'cancelado', 98.23, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-ae68012664');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6849', 'Diego Nota', 'pendente', 48.49, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-ae68012664');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8404', 'Elena Nota', 'ativo', 304.04, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-ae68012664');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4906', 'Fábio Nota', 'concluido', 469.06, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-ae68012664');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9546', 'Gisele Nota', 'concluido', 465.46, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-ae68012664');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8913', 'Hugo Nota', 'pendente', 419.13, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-ae68012664');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6568', 'Ana Colaborador', 'ativo', 25.68, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ae68012664', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1040', 'Bruno Colaborador', 'ativo', 190.4, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ae68012664', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2162', 'Carla Colaborador', 'concluido', 41.62, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ae68012664', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8968', 'Diego Colaborador', 'ativo', 159.68, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ae68012664', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3622', 'Elena Colaborador', 'concluido', 36.22, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ae68012664', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8840', 'Fábio Colaborador', 'ativo', 418.4, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ae68012664', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5350', 'Gisele Colaborador', 'concluido', 23.5, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ae68012664', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7559', 'Hugo Colaborador', 'cancelado', 205.59, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ae68012664', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1219', 'Ana Valor', 'cancelado', 422.19, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-ae68012664');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3241', 'Bruno Valor', 'pendente', 162.41, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-ae68012664');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7085', 'Carla Valor', 'pendente', 500.85, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-ae68012664');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8146', 'Diego Valor', 'concluido', 361.46, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-ae68012664');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2555', 'Elena Valor', 'cancelado', 285.55, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-ae68012664');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9865', 'Fábio Valor', 'pendente', 468.65, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-ae68012664');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2773', 'Gisele Valor', 'pendente', 357.73, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-ae68012664');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6310', 'Hugo Valor', 'concluido', 393.1, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-ae68012664');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1473', 'Ana Centro', 'pendente', 324.73, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-ae68012664');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7602', 'Bruno Centro', 'concluido', 56.02, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-ae68012664');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3120', 'Carla Centro', 'ativo', 191.2, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-ae68012664');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9661', 'Diego Centro', 'pendente', 196.61, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-ae68012664');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4211', 'Elena Centro', 'cancelado', 442.11, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-ae68012664');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3061', 'Fábio Centro', 'pendente', 150.61, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-ae68012664');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2469', 'Gisele Centro', 'pendente', 264.69, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-ae68012664');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3621', 'Hugo Centro', 'pendente', 56.21, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-ae68012664');
