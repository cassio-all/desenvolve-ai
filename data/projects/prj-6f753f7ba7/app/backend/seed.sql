-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-6f753f7ba7
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8363', 'Ana Nota', 'cancelado', 123.63, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-6f753f7ba7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2004', 'Bruno Nota', 'ativo', 380.04, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-6f753f7ba7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1379', 'Carla Nota', 'cancelado', 413.79, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-6f753f7ba7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9113', 'Diego Nota', 'pendente', 361.13, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-6f753f7ba7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7128', 'Elena Nota', 'ativo', 171.28, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-6f753f7ba7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9876', 'Fábio Nota', 'ativo', 438.76, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-6f753f7ba7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6772', 'Gisele Nota', 'ativo', 317.72, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-6f753f7ba7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6845', 'Hugo Nota', 'pendente', 488.45, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-6f753f7ba7');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7472', 'Ana Colaborador', 'ativo', 454.72, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-6f753f7ba7', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1186', 'Bruno Colaborador', 'concluido', 501.86, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-6f753f7ba7', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3927', 'Carla Colaborador', 'cancelado', 179.27, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-6f753f7ba7', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1891', 'Diego Colaborador', 'cancelado', 108.91, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-6f753f7ba7', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5582', 'Elena Colaborador', 'concluido', 55.82, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-6f753f7ba7', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9347', 'Fábio Colaborador', 'cancelado', 333.47, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-6f753f7ba7', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7726', 'Gisele Colaborador', 'concluido', 457.26, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-6f753f7ba7', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6981', 'Hugo Colaborador', 'pendente', 459.81, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-6f753f7ba7', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6496', 'Ana Valor', 'ativo', 204.96, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-6f753f7ba7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1911', 'Bruno Valor', 'cancelado', 429.11, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-6f753f7ba7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1298', 'Carla Valor', 'concluido', 112.98, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-6f753f7ba7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6319', 'Diego Valor', 'cancelado', 113.19, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-6f753f7ba7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3088', 'Elena Valor', 'ativo', 160.88, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-6f753f7ba7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8002', 'Fábio Valor', 'concluido', 80.02, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-6f753f7ba7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7815', 'Gisele Valor', 'cancelado', 338.15, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-6f753f7ba7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3419', 'Hugo Valor', 'cancelado', 44.19, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-6f753f7ba7');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6136', 'Ana Centro', 'ativo', 141.36, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-6f753f7ba7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4663', 'Bruno Centro', 'cancelado', 486.63, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-6f753f7ba7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7891', 'Carla Centro', 'cancelado', 378.91, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-6f753f7ba7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9525', 'Diego Centro', 'pendente', 225.25, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-6f753f7ba7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7882', 'Elena Centro', 'concluido', 458.82, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-6f753f7ba7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3915', 'Fábio Centro', 'cancelado', 469.15, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-6f753f7ba7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2133', 'Gisele Centro', 'pendente', 391.33, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-6f753f7ba7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9891', 'Hugo Centro', 'cancelado', 358.91, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-6f753f7ba7');
