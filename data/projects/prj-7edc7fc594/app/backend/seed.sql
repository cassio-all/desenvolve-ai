-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7edc7fc594
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8446', 'Ana Nota', 'concluido', 194.46, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-7edc7fc594');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2234', 'Bruno Nota', 'concluido', 492.34, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-7edc7fc594');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3705', 'Carla Nota', 'pendente', 477.05, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-7edc7fc594');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5117', 'Diego Nota', 'pendente', 411.17, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-7edc7fc594');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2128', 'Elena Nota', 'ativo', 321.28, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-7edc7fc594');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3856', 'Fábio Nota', 'ativo', 288.56, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-7edc7fc594');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4455', 'Gisele Nota', 'cancelado', 334.55, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-7edc7fc594');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4077', 'Hugo Nota', 'pendente', 260.77, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-7edc7fc594');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9948', 'Ana Colaborador', 'ativo', 369.48, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7edc7fc594', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7158', 'Bruno Colaborador', 'concluido', 441.58, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7edc7fc594', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1621', 'Carla Colaborador', 'pendente', 236.21, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7edc7fc594', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6776', 'Diego Colaborador', 'ativo', 407.76, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7edc7fc594', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5347', 'Elena Colaborador', 'cancelado', 493.47, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7edc7fc594', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6977', 'Fábio Colaborador', 'pendente', 139.77, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7edc7fc594', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6144', 'Gisele Colaborador', 'ativo', 331.44, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7edc7fc594', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5277', 'Hugo Colaborador', 'pendente', 22.77, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7edc7fc594', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6315', 'Ana Valor', 'cancelado', 343.15, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-7edc7fc594');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7856', 'Bruno Valor', 'ativo', 448.56, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-7edc7fc594');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2964', 'Carla Valor', 'ativo', 69.64, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-7edc7fc594');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5102', 'Diego Valor', 'concluido', 431.02, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-7edc7fc594');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2792', 'Elena Valor', 'ativo', 297.92, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-7edc7fc594');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4674', 'Fábio Valor', 'concluido', 306.74, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-7edc7fc594');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6940', 'Gisele Valor', 'ativo', 49.4, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-7edc7fc594');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1711', 'Hugo Valor', 'cancelado', 207.11, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-7edc7fc594');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9820', 'Ana Centro', 'ativo', 128.2, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-7edc7fc594');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1397', 'Bruno Centro', 'pendente', 413.97, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-7edc7fc594');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2456', 'Carla Centro', 'ativo', 124.56, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-7edc7fc594');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4184', 'Diego Centro', 'ativo', 481.84, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-7edc7fc594');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7675', 'Elena Centro', 'cancelado', 56.75, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-7edc7fc594');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9133', 'Fábio Centro', 'pendente', 171.33, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-7edc7fc594');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8659', 'Gisele Centro', 'cancelado', 496.59, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-7edc7fc594');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8627', 'Hugo Centro', 'cancelado', 326.27, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-7edc7fc594');
