-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9d705ac3a7
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8068', 'Ana Nota', 'ativo', 180.68, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-9d705ac3a7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9478', 'Bruno Nota', 'concluido', 404.78, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-9d705ac3a7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6833', 'Carla Nota', 'pendente', 38.33, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-9d705ac3a7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3357', 'Diego Nota', 'pendente', 73.57, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-9d705ac3a7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3452', 'Elena Nota', 'ativo', 184.52, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-9d705ac3a7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4578', 'Fábio Nota', 'concluido', 65.78, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-9d705ac3a7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8379', 'Gisele Nota', 'cancelado', 283.79, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-9d705ac3a7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3428', 'Hugo Nota', 'ativo', 424.28, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-9d705ac3a7');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6212', 'Ana Colaborador', 'ativo', 252.12, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9d705ac3a7', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6064', 'Bruno Colaborador', 'ativo', 150.64, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9d705ac3a7', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4275', 'Carla Colaborador', 'cancelado', 432.75, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9d705ac3a7', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4008', 'Diego Colaborador', 'ativo', 270.08, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9d705ac3a7', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9236', 'Elena Colaborador', 'ativo', 262.36, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9d705ac3a7', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2883', 'Fábio Colaborador', 'cancelado', 268.83, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9d705ac3a7', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3787', 'Gisele Colaborador', 'cancelado', 37.87, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9d705ac3a7', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6629', 'Hugo Colaborador', 'pendente', 166.29, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9d705ac3a7', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2458', 'Ana Valor', 'concluido', 144.58, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-9d705ac3a7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5780', 'Bruno Valor', 'ativo', 127.8, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-9d705ac3a7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5488', 'Carla Valor', 'ativo', 234.88, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-9d705ac3a7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3169', 'Diego Valor', 'pendente', 311.69, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-9d705ac3a7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1315', 'Elena Valor', 'cancelado', 373.15, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-9d705ac3a7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7156', 'Fábio Valor', 'ativo', 381.56, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-9d705ac3a7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9819', 'Gisele Valor', 'cancelado', 148.19, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-9d705ac3a7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9886', 'Hugo Valor', 'concluido', 228.86, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-9d705ac3a7');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1179', 'Ana Centro', 'cancelado', 361.79, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-9d705ac3a7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9931', 'Bruno Centro', 'cancelado', 219.31, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-9d705ac3a7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5248', 'Carla Centro', 'ativo', 162.48, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-9d705ac3a7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9066', 'Diego Centro', 'concluido', 370.66, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-9d705ac3a7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2154', 'Elena Centro', 'concluido', 221.54, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-9d705ac3a7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4574', 'Fábio Centro', 'concluido', 145.74, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-9d705ac3a7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8606', 'Gisele Centro', 'concluido', 306.06, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-9d705ac3a7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9557', 'Hugo Centro', 'pendente', 335.57, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-9d705ac3a7');
