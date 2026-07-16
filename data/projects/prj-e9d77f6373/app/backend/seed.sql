-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e9d77f6373
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6409', 'Ana Nota', 'pendente', 294.09, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-e9d77f6373');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5124', 'Bruno Nota', 'ativo', 231.24, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-e9d77f6373');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3509', 'Carla Nota', 'pendente', 445.09, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-e9d77f6373');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5184', 'Diego Nota', 'ativo', 371.84, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-e9d77f6373');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2079', 'Elena Nota', 'cancelado', 260.79, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-e9d77f6373');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8760', 'Fábio Nota', 'ativo', 437.6, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-e9d77f6373');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7519', 'Gisele Nota', 'cancelado', 375.19, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-e9d77f6373');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4326', 'Hugo Nota', 'concluido', 313.26, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-e9d77f6373');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3372', 'Ana Colaborador', 'ativo', 503.72, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e9d77f6373', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5317', 'Bruno Colaborador', 'pendente', 243.17, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e9d77f6373', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4616', 'Carla Colaborador', 'ativo', 496.16, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e9d77f6373', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9631', 'Diego Colaborador', 'cancelado', 366.31, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e9d77f6373', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4612', 'Elena Colaborador', 'ativo', 206.12, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e9d77f6373', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6101', 'Fábio Colaborador', 'pendente', 101.01, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e9d77f6373', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3022', 'Gisele Colaborador', 'concluido', 450.22, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e9d77f6373', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8425', 'Hugo Colaborador', 'pendente', 254.25, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e9d77f6373', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8928', 'Ana Valor', 'ativo', 109.28, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-e9d77f6373');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8837', 'Bruno Valor', 'pendente', 188.37, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-e9d77f6373');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6514', 'Carla Valor', 'concluido', 445.14, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-e9d77f6373');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2681', 'Diego Valor', 'pendente', 316.81, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-e9d77f6373');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8037', 'Elena Valor', 'pendente', 70.37, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-e9d77f6373');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5693', 'Fábio Valor', 'pendente', 86.93, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-e9d77f6373');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3685', 'Gisele Valor', 'pendente', 16.85, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-e9d77f6373');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9402', 'Hugo Valor', 'concluido', 234.02, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-e9d77f6373');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4171', 'Ana Centro', 'cancelado', 111.71, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-e9d77f6373');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5378', 'Bruno Centro', 'concluido', 413.78, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-e9d77f6373');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4795', 'Carla Centro', 'cancelado', 287.95, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-e9d77f6373');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8625', 'Diego Centro', 'pendente', 296.25, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-e9d77f6373');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4714', 'Elena Centro', 'concluido', 187.14, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-e9d77f6373');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5884', 'Fábio Centro', 'ativo', 478.84, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-e9d77f6373');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6065', 'Gisele Centro', 'pendente', 140.65, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-e9d77f6373');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1291', 'Hugo Centro', 'cancelado', 312.91, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-e9d77f6373');
