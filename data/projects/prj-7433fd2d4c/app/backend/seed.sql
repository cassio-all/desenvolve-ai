-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7433fd2d4c
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7254', 'Ana Nota', 'concluido', 42.54, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-7433fd2d4c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5908', 'Bruno Nota', 'ativo', 99.08, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-7433fd2d4c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9313', 'Carla Nota', 'pendente', 333.13, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-7433fd2d4c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4070', 'Diego Nota', 'concluido', 440.7, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-7433fd2d4c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5854', 'Elena Nota', 'concluido', 128.54, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-7433fd2d4c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1722', 'Fábio Nota', 'concluido', 387.22, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-7433fd2d4c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8223', 'Gisele Nota', 'cancelado', 392.23, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-7433fd2d4c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1762', 'Hugo Nota', 'concluido', 487.62, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-7433fd2d4c');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4437', 'Ana Colaborador', 'pendente', 274.37, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7433fd2d4c', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2327', 'Bruno Colaborador', 'cancelado', 433.27, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7433fd2d4c', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3252', 'Carla Colaborador', 'ativo', 302.52, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7433fd2d4c', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7663', 'Diego Colaborador', 'cancelado', 476.63, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7433fd2d4c', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9199', 'Elena Colaborador', 'cancelado', 501.99, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7433fd2d4c', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8166', 'Fábio Colaborador', 'concluido', 131.66, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7433fd2d4c', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2868', 'Gisele Colaborador', 'ativo', 38.68, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7433fd2d4c', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6952', 'Hugo Colaborador', 'ativo', 409.52, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7433fd2d4c', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1212', 'Ana Valor', 'ativo', 482.12, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-7433fd2d4c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4315', 'Bruno Valor', 'cancelado', 263.15, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-7433fd2d4c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1650', 'Carla Valor', 'concluido', 236.5, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-7433fd2d4c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4421', 'Diego Valor', 'pendente', 334.21, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-7433fd2d4c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3011', 'Elena Valor', 'cancelado', 130.11, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-7433fd2d4c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1397', 'Fábio Valor', 'pendente', 483.97, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-7433fd2d4c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2380', 'Gisele Valor', 'ativo', 43.8, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-7433fd2d4c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8193', 'Hugo Valor', 'pendente', 471.93, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-7433fd2d4c');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6725', 'Ana Centro', 'pendente', 167.25, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-7433fd2d4c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5970', 'Bruno Centro', 'concluido', 159.7, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-7433fd2d4c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5665', 'Carla Centro', 'pendente', 86.65, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-7433fd2d4c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5632', 'Diego Centro', 'ativo', 136.32, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-7433fd2d4c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4219', 'Elena Centro', 'cancelado', 252.19, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-7433fd2d4c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8518', 'Fábio Centro', 'concluido', 295.18, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-7433fd2d4c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4912', 'Gisele Centro', 'ativo', 69.12, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-7433fd2d4c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6091', 'Hugo Centro', 'cancelado', 180.91, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-7433fd2d4c');
