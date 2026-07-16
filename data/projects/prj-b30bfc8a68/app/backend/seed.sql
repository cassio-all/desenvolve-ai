-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b30bfc8a68
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9961', 'Ana Nota', 'pendente', 229.61, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-b30bfc8a68');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4848', 'Bruno Nota', 'ativo', 78.48, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-b30bfc8a68');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9416', 'Carla Nota', 'ativo', 34.16, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-b30bfc8a68');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7795', 'Diego Nota', 'cancelado', 127.95, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-b30bfc8a68');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3451', 'Elena Nota', 'cancelado', 294.51, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-b30bfc8a68');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6487', 'Fábio Nota', 'cancelado', 334.87, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-b30bfc8a68');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1757', 'Gisele Nota', 'pendente', 27.57, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-b30bfc8a68');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7448', 'Hugo Nota', 'ativo', 204.48, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-b30bfc8a68');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8801', 'Ana Colaborador', 'pendente', 278.01, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b30bfc8a68', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7817', 'Bruno Colaborador', 'pendente', 168.17, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b30bfc8a68', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9272', 'Carla Colaborador', 'ativo', 442.72, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b30bfc8a68', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2535', 'Diego Colaborador', 'cancelado', 25.35, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b30bfc8a68', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3898', 'Elena Colaborador', 'concluido', 278.98, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b30bfc8a68', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5626', 'Fábio Colaborador', 'concluido', 36.26, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b30bfc8a68', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8545', 'Gisele Colaborador', 'pendente', 195.45, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b30bfc8a68', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7680', 'Hugo Colaborador', 'ativo', 76.8, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b30bfc8a68', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4634', 'Ana Valor', 'concluido', 286.34, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-b30bfc8a68');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4106', 'Bruno Valor', 'concluido', 361.06, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-b30bfc8a68');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1541', 'Carla Valor', 'pendente', 185.41, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-b30bfc8a68');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3465', 'Diego Valor', 'pendente', 304.65, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-b30bfc8a68');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3534', 'Elena Valor', 'concluido', 235.34, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-b30bfc8a68');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9111', 'Fábio Valor', 'cancelado', 181.11, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-b30bfc8a68');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8742', 'Gisele Valor', 'concluido', 407.42, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-b30bfc8a68');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5021', 'Hugo Valor', 'pendente', 350.21, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-b30bfc8a68');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2228', 'Ana Centro', 'ativo', 362.28, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-b30bfc8a68');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4006', 'Bruno Centro', 'concluido', 160.06, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-b30bfc8a68');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8873', 'Carla Centro', 'pendente', 68.73, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-b30bfc8a68');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1992', 'Diego Centro', 'ativo', 369.92, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-b30bfc8a68');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9274', 'Elena Centro', 'concluido', 292.74, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-b30bfc8a68');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2894', 'Fábio Centro', 'concluido', 168.94, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-b30bfc8a68');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3221', 'Gisele Centro', 'pendente', 462.21, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-b30bfc8a68');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9592', 'Hugo Centro', 'ativo', 455.92, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-b30bfc8a68');
