-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-fc7cf60793
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7156', 'Ana Nota', 'ativo', 331.56, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-fc7cf60793');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4177', 'Bruno Nota', 'pendente', 481.77, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-fc7cf60793');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5076', 'Carla Nota', 'ativo', 210.76, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-fc7cf60793');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7346', 'Diego Nota', 'concluido', 83.46, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-fc7cf60793');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8793', 'Elena Nota', 'pendente', 357.93, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-fc7cf60793');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5279', 'Fábio Nota', 'cancelado', 192.79, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-fc7cf60793');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8837', 'Gisele Nota', 'pendente', 68.37, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-fc7cf60793');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7810', 'Hugo Nota', 'concluido', 478.1, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-fc7cf60793');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3253', 'Ana Colaborador', 'pendente', 32.53, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-fc7cf60793', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8696', 'Bruno Colaborador', 'ativo', 36.96, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-fc7cf60793', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1284', 'Carla Colaborador', 'ativo', 382.84, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-fc7cf60793', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7442', 'Diego Colaborador', 'concluido', 384.42, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-fc7cf60793', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1966', 'Elena Colaborador', 'concluido', 49.66, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-fc7cf60793', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1455', 'Fábio Colaborador', 'cancelado', 234.55, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-fc7cf60793', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6583', 'Gisele Colaborador', 'cancelado', 505.83, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-fc7cf60793', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2311', 'Hugo Colaborador', 'cancelado', 93.11, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-fc7cf60793', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2001', 'Ana Valor', 'pendente', 120.01, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-fc7cf60793');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5268', 'Bruno Valor', 'ativo', 52.68, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-fc7cf60793');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3580', 'Carla Valor', 'ativo', 185.8, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-fc7cf60793');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4432', 'Diego Valor', 'ativo', 364.32, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-fc7cf60793');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8030', 'Elena Valor', 'concluido', 290.3, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-fc7cf60793');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1896', 'Fábio Valor', 'ativo', 378.96, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-fc7cf60793');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6049', 'Gisele Valor', 'pendente', 490.49, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-fc7cf60793');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3022', 'Hugo Valor', 'concluido', 430.22, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-fc7cf60793');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5794', 'Ana Centro', 'concluido', 77.94, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-fc7cf60793');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5405', 'Bruno Centro', 'pendente', 454.05, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-fc7cf60793');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4637', 'Carla Centro', 'pendente', 476.37, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-fc7cf60793');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2456', 'Diego Centro', 'ativo', 424.56, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-fc7cf60793');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8531', 'Elena Centro', 'cancelado', 135.31, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-fc7cf60793');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4600', 'Fábio Centro', 'ativo', 496.0, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-fc7cf60793');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8232', 'Gisele Centro', 'ativo', 442.32, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-fc7cf60793');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5611', 'Hugo Centro', 'cancelado', 406.11, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-fc7cf60793');
