-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9a547bb7ea
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1423', 'Ana Nota', 'cancelado', 74.23, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-9a547bb7ea');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6918', 'Bruno Nota', 'concluido', 129.18, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-9a547bb7ea');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7550', 'Carla Nota', 'concluido', 135.5, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-9a547bb7ea');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4383', 'Diego Nota', 'cancelado', 83.83, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-9a547bb7ea');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9596', 'Elena Nota', 'ativo', 155.96, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-9a547bb7ea');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1418', 'Fábio Nota', 'concluido', 194.18, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-9a547bb7ea');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7215', 'Gisele Nota', 'cancelado', 432.15, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-9a547bb7ea');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5894', 'Hugo Nota', 'concluido', 208.94, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-9a547bb7ea');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2191', 'Ana Colaborador', 'cancelado', 441.91, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9a547bb7ea', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8942', 'Bruno Colaborador', 'concluido', 349.42, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9a547bb7ea', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1749', 'Carla Colaborador', 'pendente', 277.49, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9a547bb7ea', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9040', 'Diego Colaborador', 'ativo', 10.4, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9a547bb7ea', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9497', 'Elena Colaborador', 'pendente', 394.97, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9a547bb7ea', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2762', 'Fábio Colaborador', 'concluido', 297.62, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9a547bb7ea', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7830', 'Gisele Colaborador', 'concluido', 68.3, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9a547bb7ea', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5923', 'Hugo Colaborador', 'cancelado', 469.23, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9a547bb7ea', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5465', 'Ana Valor', 'pendente', 474.65, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-9a547bb7ea');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6536', 'Bruno Valor', 'ativo', 415.36, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-9a547bb7ea');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6205', 'Carla Valor', 'pendente', 172.05, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-9a547bb7ea');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1993', 'Diego Valor', 'pendente', 99.93, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-9a547bb7ea');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5076', 'Elena Valor', 'ativo', 430.76, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-9a547bb7ea');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4575', 'Fábio Valor', 'cancelado', 125.75, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-9a547bb7ea');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6275', 'Gisele Valor', 'cancelado', 452.75, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-9a547bb7ea');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9642', 'Hugo Valor', 'concluido', 346.42, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-9a547bb7ea');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1462', 'Ana Centro', 'concluido', 224.62, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-9a547bb7ea');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5701', 'Bruno Centro', 'pendente', 97.01, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-9a547bb7ea');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1251', 'Carla Centro', 'cancelado', 452.51, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-9a547bb7ea');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5595', 'Diego Centro', 'cancelado', 155.95, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-9a547bb7ea');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1204', 'Elena Centro', 'ativo', 32.04, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-9a547bb7ea');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5484', 'Fábio Centro', 'ativo', 84.84, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-9a547bb7ea');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6653', 'Gisele Centro', 'pendente', 336.53, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-9a547bb7ea');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5234', 'Hugo Centro', 'concluido', 192.34, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-9a547bb7ea');
