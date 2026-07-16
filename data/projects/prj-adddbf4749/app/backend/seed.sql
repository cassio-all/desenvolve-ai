-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-adddbf4749
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8992', 'Ana Nota', 'ativo', 169.92, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-adddbf4749');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6758', 'Bruno Nota', 'concluido', 157.58, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-adddbf4749');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9368', 'Carla Nota', 'ativo', 93.68, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-adddbf4749');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5846', 'Diego Nota', 'concluido', 258.46, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-adddbf4749');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6190', 'Elena Nota', 'concluido', 131.9, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-adddbf4749');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8944', 'Fábio Nota', 'ativo', 49.44, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-adddbf4749');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7629', 'Gisele Nota', 'pendente', 76.29, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-adddbf4749');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3029', 'Hugo Nota', 'pendente', 360.29, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-adddbf4749');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5381', 'Ana Colaborador', 'pendente', 463.81, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-adddbf4749', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6934', 'Bruno Colaborador', 'concluido', 79.34, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-adddbf4749', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8749', 'Carla Colaborador', 'pendente', 247.49, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-adddbf4749', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7437', 'Diego Colaborador', 'pendente', 464.37, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-adddbf4749', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9797', 'Elena Colaborador', 'pendente', 417.97, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-adddbf4749', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2666', 'Fábio Colaborador', 'concluido', 276.66, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-adddbf4749', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1283', 'Gisele Colaborador', 'cancelado', 292.83, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-adddbf4749', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8988', 'Hugo Colaborador', 'ativo', 139.88, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-adddbf4749', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3176', 'Ana Valor', 'ativo', 351.76, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-adddbf4749');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1403', 'Bruno Valor', 'cancelado', 314.03, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-adddbf4749');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2362', 'Carla Valor', 'concluido', 333.62, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-adddbf4749');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2659', 'Diego Valor', 'cancelado', 346.59, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-adddbf4749');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7891', 'Elena Valor', 'cancelado', 298.91, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-adddbf4749');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3743', 'Fábio Valor', 'cancelado', 147.43, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-adddbf4749');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5751', 'Gisele Valor', 'cancelado', 307.51, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-adddbf4749');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9064', 'Hugo Valor', 'ativo', 140.64, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-adddbf4749');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7910', 'Ana Centro', 'concluido', 149.1, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-adddbf4749');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2143', 'Bruno Centro', 'cancelado', 181.43, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-adddbf4749');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2398', 'Carla Centro', 'concluido', 13.98, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-adddbf4749');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4231', 'Diego Centro', 'cancelado', 362.31, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-adddbf4749');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6819', 'Elena Centro', 'cancelado', 238.19, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-adddbf4749');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4458', 'Fábio Centro', 'concluido', 454.58, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-adddbf4749');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7379', 'Gisele Centro', 'cancelado', 123.79, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-adddbf4749');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7699', 'Hugo Centro', 'cancelado', 16.99, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-adddbf4749');
