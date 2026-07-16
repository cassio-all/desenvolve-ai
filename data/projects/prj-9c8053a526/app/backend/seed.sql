-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9c8053a526
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8996', 'Ana Nota', 'ativo', 179.96, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-9c8053a526');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9707', 'Bruno Nota', 'cancelado', 347.07, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-9c8053a526');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7846', 'Carla Nota', 'concluido', 148.46, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-9c8053a526');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1208', 'Diego Nota', 'ativo', 302.08, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-9c8053a526');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5977', 'Elena Nota', 'pendente', 239.77, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-9c8053a526');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7787', 'Fábio Nota', 'cancelado', 357.87, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-9c8053a526');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8535', 'Gisele Nota', 'cancelado', 245.35, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-9c8053a526');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1974', 'Hugo Nota', 'concluido', 179.74, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-9c8053a526');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7466', 'Ana Colaborador', 'concluido', 384.66, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9c8053a526', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7006', 'Bruno Colaborador', 'concluido', 210.06, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9c8053a526', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5632', 'Carla Colaborador', 'ativo', 26.32, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9c8053a526', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5315', 'Diego Colaborador', 'cancelado', 103.15, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9c8053a526', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5492', 'Elena Colaborador', 'ativo', 44.92, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9c8053a526', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7191', 'Fábio Colaborador', 'cancelado', 211.91, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9c8053a526', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9380', 'Gisele Colaborador', 'ativo', 73.8, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9c8053a526', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9814', 'Hugo Colaborador', 'concluido', 388.14, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9c8053a526', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7087', 'Ana Valor', 'cancelado', 280.87, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-9c8053a526');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2102', 'Bruno Valor', 'concluido', 501.02, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-9c8053a526');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6447', 'Carla Valor', 'cancelado', 84.47, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-9c8053a526');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5948', 'Diego Valor', 'ativo', 249.48, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-9c8053a526');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6264', 'Elena Valor', 'ativo', 42.64, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-9c8053a526');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5654', 'Fábio Valor', 'concluido', 166.54, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-9c8053a526');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8581', 'Gisele Valor', 'pendente', 365.81, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-9c8053a526');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5457', 'Hugo Valor', 'pendente', 474.57, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-9c8053a526');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2627', 'Ana Centro', 'cancelado', 266.27, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-9c8053a526');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5137', 'Bruno Centro', 'pendente', 391.37, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-9c8053a526');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2554', 'Carla Centro', 'concluido', 55.54, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-9c8053a526');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5216', 'Diego Centro', 'ativo', 322.16, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-9c8053a526');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6131', 'Elena Centro', 'cancelado', 481.31, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-9c8053a526');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2794', 'Fábio Centro', 'concluido', 387.94, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-9c8053a526');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7115', 'Gisele Centro', 'cancelado', 51.15, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-9c8053a526');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6832', 'Hugo Centro', 'ativo', 98.32, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-9c8053a526');
