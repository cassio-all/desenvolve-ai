-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9595f01e5b
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7626', 'Ana Nota', 'concluido', 86.26, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-9595f01e5b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7181', 'Bruno Nota', 'pendente', 201.81, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-9595f01e5b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2656', 'Carla Nota', 'ativo', 406.56, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-9595f01e5b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1179', 'Diego Nota', 'cancelado', 61.79, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-9595f01e5b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9131', 'Elena Nota', 'cancelado', 381.31, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-9595f01e5b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2368', 'Fábio Nota', 'ativo', 413.68, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-9595f01e5b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7111', 'Gisele Nota', 'cancelado', 251.11, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-9595f01e5b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2766', 'Hugo Nota', 'concluido', 457.66, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-9595f01e5b');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3187', 'Ana Colaborador', 'cancelado', 231.87, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9595f01e5b', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5204', 'Bruno Colaborador', 'ativo', 332.04, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9595f01e5b', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6779', 'Carla Colaborador', 'cancelado', 397.79, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9595f01e5b', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7259', 'Diego Colaborador', 'cancelado', 242.59, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9595f01e5b', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3131', 'Elena Colaborador', 'cancelado', 271.31, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9595f01e5b', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8446', 'Fábio Colaborador', 'concluido', 214.46, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9595f01e5b', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6903', 'Gisele Colaborador', 'cancelado', 309.03, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9595f01e5b', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8662', 'Hugo Colaborador', 'concluido', 506.62, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9595f01e5b', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7615', 'Ana Valor', 'cancelado', 216.15, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-9595f01e5b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1753', 'Bruno Valor', 'pendente', 237.53, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-9595f01e5b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2466', 'Carla Valor', 'concluido', 174.66, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-9595f01e5b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5317', 'Diego Valor', 'pendente', 423.17, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-9595f01e5b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1628', 'Elena Valor', 'ativo', 336.28, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-9595f01e5b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8253', 'Fábio Valor', 'pendente', 162.53, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-9595f01e5b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3842', 'Gisele Valor', 'concluido', 128.42, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-9595f01e5b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8466', 'Hugo Valor', 'concluido', 244.66, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-9595f01e5b');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6578', 'Ana Centro', 'concluido', 485.78, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-9595f01e5b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3612', 'Bruno Centro', 'ativo', 286.12, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-9595f01e5b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6910', 'Carla Centro', 'concluido', 139.1, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-9595f01e5b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6117', 'Diego Centro', 'pendente', 341.17, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-9595f01e5b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5620', 'Elena Centro', 'ativo', 366.2, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-9595f01e5b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9111', 'Fábio Centro', 'cancelado', 341.11, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-9595f01e5b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1780', 'Gisele Centro', 'ativo', 97.8, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-9595f01e5b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2102', 'Hugo Centro', 'concluido', 271.02, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-9595f01e5b');
